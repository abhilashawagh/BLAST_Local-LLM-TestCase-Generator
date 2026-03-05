# B.L.A.S.T. Local TestCase Generator 🪲

A beautifully designed, zero-dependency local web application that converts your software requirements into structured Test Cases using local LLM inference via **Ollama**.

## 🌟 Features
* **100% Local & Private:** Your test scenarios never leave your machine; all inference is done by `llama3.2` locally.
* **Zero Dependencies:** No Node.js, Python, or heavy frameworks required. It runs natively using a lightweight PowerShell server and vanilla HTML/JS/CSS.
* **Structured UI:** Bypasses CORS browser restrictions gracefully utilizing a native proxy. 
* **Beautiful Design:** Features modern glassmorphism UI, smooth animations, and dynamic markdown generation.

---

## 🏗️ How it Works (Architecture)

The architecture is split into a simple 3-tier local system allowing your browser to securely communicate with the Ollama background service.

```mermaid
sequenceDiagram
    actor User
    participant Browser as Front-End UI
    participant Proxy as Server (run_app.bat)
    participant Ollama as Local LLM API
    
    User->>Browser: Types requirement & Hits Send
    Browser->>Proxy: POST /api/generate
    Note over Proxy: Powershell Proxy running<br/>on localhost:8080
    Proxy->>Ollama: POST http://127.0.0.1:11434<br/>(Forces strict JSON format)
    Note over Ollama: llama3.2 processes prompt
    Ollama-->>Proxy: Returns JSON Test Cases
    Proxy-->>Browser: Forwards JSON response
    Browser-->>User: Renders beautiful Test Case Cards
```

---

## 🚀 Quickstart Guide

### Prerequisites
1. **Windows OS** (required for the PowerShell proxy to run seamlessly).
2. **Ollama Installed** locally and running. 
3. The **`llama3.2`** model must be pulled. If you haven't done this, open Terminal/CMD and run:
   ```bash
   ollama pull llama3.2
   ```

### Running the App
1. Go to your project folder.
2. Double-click the **`run_app.bat`** file.
3. A terminal window will open to start the local proxy server (binding to port `8080`).
4. Your default web browser will automatically open and navigate to **`http://localhost:8080/`**.
5. Type your requirement into the chat interface (e.g., *"A forgotten password reset page with email validation"*) and explore your generated test cases!

---

## 📂 Project Structure
- **/ui/** - Contains the Frontend (`index.html`, `style.css`, `script.js`).
- `start_server.ps1` - The native script that powers the web server and avoids CORS issues.
- `run_app.bat` - The 1-click startup button.
- `BLAST.md` / `gemini.md` / `task_plan.md` - Agentic framework architecture outlines used to initially bootstrap this project. 
