$ErrorActionPreference = "Stop"

$port = 8080
$uiPath = Join-Path $PSScriptRoot "ui"

$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:$port/")
$listener.Prefixes.Add("http://127.0.0.1:$port/")

try {
    $listener.Start()
    Write-Host "==================================================" -ForegroundColor Cyan
    Write-Host " B.L.A.S.T. App Server is Running!" -ForegroundColor Green
    Write-Host " GUI Address : http://localhost:$port/" -ForegroundColor Yellow
    Write-Host " Proxy API   : http://localhost:$port/api/generate" -ForegroundColor Yellow
    Write-Host " Press CTRL+C to stop the server." -ForegroundColor Cyan
    Write-Host "==================================================" -ForegroundColor Cyan

    # Auto-open browser
    Start-Process "http://localhost:$port/"

    while ($listener.IsListening) {
        $context = $listener.GetContext()
        $request = $context.Request
        $response = $context.Response

        # CORS Headers (just in case)
        $response.Headers.Add("Access-Control-Allow-Origin", "*")
        $response.Headers.Add("Access-Control-Allow-Methods", "POST, GET, OPTIONS")
        $response.Headers.Add("Access-Control-Allow-Headers", "Content-Type")

        if ($request.HttpMethod -eq "OPTIONS") {
            $response.StatusCode = 200
            $response.Close()
            continue
        }

        if ($request.Url.AbsolutePath -eq "/api/generate" -and $request.HttpMethod -eq "POST") {
            try {
                $reader = New-Object IO.StreamReader($request.InputStream, $request.ContentEncoding)
                $body = $reader.ReadToEnd()
                
                # Proxy to Local Ollama
                $ollamaUrl = "http://127.0.0.1:11434/api/generate"
                $ollamaResponse = Invoke-WebRequest -Uri $ollamaUrl -Method Post -Body $body -ContentType "application/json" -UseBasicParsing -ErrorAction Stop
                
                $response.ContentType = "application/json"
                $response.StatusCode = 200
                $buffer = [Text.Encoding]::UTF8.GetBytes($ollamaResponse.Content)
                $response.ContentLength64 = $buffer.Length
                $response.OutputStream.Write($buffer, 0, $buffer.Length)
            }
            catch {
                Write-Host "Ollama Proxy Error: $($_.Exception.Message)" -ForegroundColor Red
                $response.StatusCode = 500
                $errorJson = '{"error": "Failed to proxy to Ollama. Ensure Ollama is running."}'
                $buffer = [Text.Encoding]::UTF8.GetBytes($errorJson)
                $response.ContentLength64 = $buffer.Length
                $response.OutputStream.Write($buffer, 0, $buffer.Length)
            }
        }
        else {
            # Static file serving
            $fileName = $request.Url.AbsolutePath
            if ($fileName -eq "/") { $fileName = "/index.html" }
            
            $filePath = Join-Path $uiPath $fileName.TrimStart('/')
            
            if (Test-Path $filePath -PathType Leaf) {
                $ext = [IO.Path]::GetExtension($filePath)
                switch ($ext) {
                    ".html" { $response.ContentType = "text/html" }
                    ".css" { $response.ContentType = "text/css" }
                    ".js" { $response.ContentType = "application/javascript" }
                    default { $response.ContentType = "application/octet-stream" }
                }
                $buffer = [IO.File]::ReadAllBytes($filePath)
                $response.ContentLength64 = $buffer.Length
                $response.OutputStream.Write($buffer, 0, $buffer.Length)
            }
            else {
                $response.StatusCode = 404
            }
        }
        $response.Close()
    }
}
catch {
    Write-Host "Server failed to start. Port $port may be in use, or you need to run as Administrator." -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red
}
finally {
    if ($listener.IsListening) {
        $listener.Stop()
    }
}
