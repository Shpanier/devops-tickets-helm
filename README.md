# The box office: one package, two venues

A small web app in Node.js: a box office that sells tickets to one concert. In this exercise it becomes a Helm chart,
installed twice: in the main venue and in a small rehearsal venue.

The exercise runs in the REINS Edu chat. Its first message is the formula sheet (also here: `SHEET.md`) and your
personal values; then come the steps. Every command runs in the terminal, from this folder
(`cd "$CODESPACE_VSCODE_FOLDER"` brings you back here).

| Folder or file | What it is |
|---|---|
| `v1/`, `v2/` | The box office, versions 1.0.0 and 2.1.0 |
| `Dockerfile` | The app's image, ready |
| `k8s/` | `kind.yaml` for the cluster, `db.yaml` for the database of the main venue |
| `chart/tickets/` | The chart: `values.yaml` (the defaults), `values-main.yaml` and `values-rehearsal.yaml` (one per venue), `templates/` |
| `probe` | The measuring command: `./probe <name>` sends 10 buyers a second until Ctrl+C, and counts what happened to them |
| `SHEET.md` | The formula sheet: every command of the exercise, with its arguments |
