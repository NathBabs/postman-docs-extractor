# postman-extract

Extract any section from a Postman-hosted API docs page and save it as clean Markdown.

It extracts:

- Endpoint method + URL
- Headers, including auth, content type, and custom headers
- Request body
- Path variables
- Query parameters
- cURL example
- HTML description converted to Markdown
- All sample responses
- Optional local web UI

No Python packages. No pip. No npm. Just a single Python 3 script.

---

## Install

After this repo is published on GitHub, install with:

```bash
curl -fsSL https://raw.githubusercontent.com/YOUR_GITHUB_USERNAME/postman-docs-extractor/main/install.sh | sh
```

Then run:

```bash
postman-extract docs
```

> Replace `YOUR_GITHUB_USERNAME` with the real GitHub username/org after creating the repo.

---

## Usage

### Extract a docs section

```bash
postman-extract --url "https://docs.korapay.com/#8a602daa-6e83-4118-9ff3-ba8c09ab6f48"
```

This auto-saves to a file named from the section title, for example:

```text
query-charge.md
```

### Extract to a specific file

```bash
postman-extract --url "https://docs.korapay.com/#8a602daa-6e83-4118-9ff3-ba8c09ab6f48" -o query-charge.md
```

### Start the web UI

```bash
postman-extract --serve --port 3000
```

Then open:

```text
http://localhost:3000
```

### Show built-in docs

```bash
postman-extract docs
```

### Version

```bash
postman-extract --version
```

---

## Local development

Run without installing:

```bash
./postman-extract docs
./postman-extract --url "https://docs.korapay.com/#f192d2e8-aab2-4f5a-98ef-fa0ed7e2d853" -o initialize-charge.md
./postman-extract --serve --port 3000
```

---

## Uninstall

```bash
curl -fsSL https://raw.githubusercontent.com/YOUR_GITHUB_USERNAME/postman-docs-extractor/main/uninstall.sh | sh
```

Or manually:

```bash
rm "$HOME/.local/bin/postman-extract"
```

---

## How it works

1. Reads `ownerId` and `publishedId` from the Postman docs page `<meta>` tags.
2. Fetches the full Postman collection JSON from the docs API.
3. Finds the docs section by the URL anchor ID.
4. Converts the section description from HTML to Markdown.
5. Renders request metadata, headers, body, cURL example, and responses.
6. Writes the Markdown file.

---

## Requirements

- Python 3
- curl, only for installation

No third-party Python dependencies are required.
