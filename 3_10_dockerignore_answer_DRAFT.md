# 3.10 .dockerignore (DRAFT answer for the course page, Fariborz: check it against the image and rewrite in your words)

Run first: `docker pull devopsdockeruh/dockerignore_exercise`, start it, `docker exec -it <name> bash`,
and look at what is inside (especially the .git folder and any data or config files).

At least these should go into .dockerignore:
- `.git` and `.gitignore`: the full history, author names and email addresses.
- `.env`, `*.env` and any secret or key files (e.g. `*.pem`, `*.key`, credentials files).
- local data and database dumps, logs (`*.log`), test data.
- `node_modules` (or other dependency folders): they are installed inside the image anyway.
- documentation and other files the app does not need to run (`docs/`, `*.md`), to keep the image small.
- editor and OS files (`.vscode`, `.idea`, `.DS_Store`).
- `Dockerfile` and `.dockerignore` themselves, and CI files (`.github`).

By default I would add at least `.git`, `.env*`, `node_modules` and log files to every project.
