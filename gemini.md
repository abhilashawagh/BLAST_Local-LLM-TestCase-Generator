# Project Constitution (gemini.md)

## Data Schemas

### 1. User Input (UI -> Backend)
```json
{
  "user_input": "string (e.g., 'Login page with valid credentials')"
}
```

### 2. Ollama API Payload (Backend -> Ollama)
```json
{
  "model": "llama3.2",
  "prompt": "string (System Template + User Input)",
  "stream": false,
  "format": "json" // Enforce structured output from Ollama
}
```

### 3. Testcase Output (Ollama -> Backend -> UI)
```json
{
  "testcases": [
    {
      "id": "string (e.g., TC001)",
      "title": "string",
      "description": "string",
      "preconditions": ["string"],
      "steps": ["string"],
      "expected_result": "string"
    }
  ]
}
```

## Behavioral Rules
- **Model Restraint**: Exclusively use local Ollama inference targeting the `llama3.2` model.
- **Workflow**: User enters a prompt in the chat UI -> The application injects the prompt into a predefined Testcase Template -> Ollama returns structured test case data -> The UI renders the parsed test cases.
- **Format Integrity**: The system must enforce JSON output from Ollama to ensure the UI can deterministically render the test cases without manual parsing errors.

## Architectural Invariants
- **UI Layer**: A chat-based user interface (Frontend).
- **Service Layer**: A backend bridging the UI and the local Ollama instance (`http://127.0.0.1:11434`).
- **Data-First**: Coding only begins once the payload shapes above are fully confirmed.
