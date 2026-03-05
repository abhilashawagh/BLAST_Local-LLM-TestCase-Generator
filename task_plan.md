# Task Plan (Blueprint)

## Overview
We are building a Local LLM Testcase Generator. The user interacts through a Chat UI, submits a requirement or user story, and the system uses the local `llama3.2` model via the Ollama API to generate structured test cases in JSON format. 

## Proposed Tech Stack Architecture
- **Frontend**: Vite + React or pure Vanilla JS/CSS for a sleek, modern UI with a dynamic Chat interface.
- **Backend**: Pre-integrated API route (if Next.js/React is used) or a lightweight Python FastAPI server to communicate with the local Ollama instance (`http://localhost:11434/api/generate`). 
- **LLM Engine**: Ollama running locally with `llama3.2` model.

## Phases & Checklists

### Phase 1: B - Blueprint (Vision & Logic)
- [x] Discovery Questions Answered
- [x] Data Schema Defined (`gemini.md`)
- [x] Initial Research on Ollama API and Schema output (Using Ollama's `format: "json"` payload parameter)
- [ ] **Approval**: User must approve this Blueprint to proceed.

### Phase 2: L - Link (Infrastructure & Environment)
- [ ] Verify local Ollama is running (`curl http://localhost:11434/api/tags`).
- [ ] Initialize application framework (e.g., frontend code structure).

### Phase 3: A - Architect (Logic & Backend)
- [ ] Write integration code connecting to Ollama's POST `/api/generate` endpoint.
- [ ] Implement the Testcase Prompt Template injected with User Input.
- [ ] Ensure the JSON schema enforcement via API parameter.

### Phase 4: S - Stylize (UI / User Experience)
- [ ] Implement Chat UI with user prompt area.
- [ ] Implement loading states and dynamic micro-animations.
- [ ] Render the JSON test cases beautifully into cards or a structured table in the UI.

### Phase 5: T - Trigger (Testing & Finalization)
- [ ] Manually test UI input to ensure Ollama processes and returns the correct struct.
- [ ] Validate edge cases (e.g., Ollama is down, malformed JSON).
