---
name: verify
description: Use after changing pokedex code, before saying it is done or committing. Runs the React app and the local API server and checks the change for real.
---

# Verify a change in pokedex

## Start

```bash
npm install                     # only if node_modules is missing
npm run start:server            # API on http://localhost:3001, in the background (AI coach stays off without GROQ_API_KEY; that is fine)
BROWSER=none REACT_APP_API_URL=http://localhost:3001 npm start   # http://localhost:3000/pokedex/, in the background
```

Pokemon data comes from the public PokeAPI, so no keys are needed.

## Check the change

1. For a server change, call the changed route: `curl -s -i http://localhost:3001/<route>`. Check the status and the JSON.
2. For a frontend change, open `http://localhost:3000/pokedex/` and the screen you changed, and take a screenshot if a browser tool is available. Check both a normal Pokemon and an edge case (for example one with two types or no evolutions).
3. Try one thing that should fail: an unknown Pokemon name or ID, or a server route with bad input. It must show or return a clear error, not a blank screen or a crash.

## Rules

- Test data only. Never use real keys, real accounts or a production database, and never read `.env` files (a deny rule blocks it): override settings inline as shown above.
- Start every server in the background and stop it when you are done, by the process ID you started. Leave nothing running.
- `bash scripts/check.sh` proves the code builds and the tests pass. This skill proves the change works when the app really runs, so do both.
- Report what you ran and what came back: the request and response, log lines, or a screenshot. "It should work" is not evidence.
- If a step here is wrong or out of date, fix this file in the same change.
