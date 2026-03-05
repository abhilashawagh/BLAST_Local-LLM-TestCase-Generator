# Findings

## Research
- Currently initiating research for Ollama API integration and Chat UI frameworks.

## Discoveries
- **North Star**: Local LLM Testcase generator based on User input with a predefined template, utilizing Ollama (`llama3.2`).
- **Integrations**: Ollama (Local API).
- **Source of Truth**: No external source of truth; driven by user input in real-time.
- **Delivery Payload**: Rendered within a Chat UI.
- **Behavioral Rules**: The system acts as a responsive chat tool, taking input and querying the local LLM to generate testcases.

## Constraints
- Must use Ollama for local LLM inference.
- The model to be used is `llama3.2`.
- Must include a UI Chat interface.
