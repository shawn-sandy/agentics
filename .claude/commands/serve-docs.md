---
allowed-tools:
  - Bash
  - Read
---

Start a local HTTP server to browse the Plans gallery and Media library HTML files.

## Steps

1. Find a free port using Python:
   ```bash
   python3 -c "import socket; s=socket.socket(); s.bind(('',0)); print(s.getsockname()[1]); s.close()"
   ```

2. Resolve the repo root with `git rev-parse --show-toplevel`, then start the server with the Bash tool's `run_in_background` flag:
   ```bash
   python3 -m http.server <PORT> --bind 127.0.0.1 --directory "<REPO_ROOT>/docs"
   ```

3. Print the URLs for the user:
   - Plans gallery: `http://localhost:<PORT>/plans/`
   - Media library: `http://localhost:<PORT>/media/social/`

4. Open the Plans gallery in the default browser:
   ```bash
   open "http://localhost:<PORT>/plans/" 2>/dev/null || xdg-open "http://localhost:<PORT>/plans/" 2>/dev/null || true
   ```

5. Tell the user the server is running and that it stops when its background task is stopped.
