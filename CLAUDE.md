# LLM Wiki — Schema & Operating Instructions

This file governs how the LLM operates this wiki. Read it at the start of every session.

## Directory layout

```
raw/          # Source documents (immutable — LLM reads, never modifies)
  assets/     # Downloaded images and attachments
wiki/         # LLM-generated markdown pages (LLM owns this layer)
  index.md    # Content catalog — updated on every ingest
  log.md      # Append-only chronological record
CLAUDE.md     # This file — the schema
```

## Conventions

- **Raw sources** go in `raw/`. Never edit or delete them.
- **Wiki pages** go in `wiki/`. Use lowercase kebab-case filenames: `wiki/some-topic.md`.
- **Images/attachments** referenced by sources go in `raw/assets/`.
- All wiki pages use GitHub-flavored markdown.
- Internal links use relative paths: `[Page Title](./some-topic.md)`.
- Every wiki page starts with a `# Title` H1 heading.
- Add YAML frontmatter to wiki pages where useful:
  ```yaml
  ---
  tags: [tag1, tag2]
  sources: 3
  updated: 2026-04-05
  ---
  ```

## Operations

### Ingest a source

When the user says "ingest [source]" or drops a file in `raw/`:

1. Read the source document thoroughly.
2. Discuss key takeaways with the user if they want to guide emphasis.
3. Write a summary page at `wiki/sources/<slug>.md` covering: what the source is, key claims, notable details.
4. Identify entities (people, places, organizations, products) and concepts that deserve their own pages.
5. Create or update entity/concept pages in `wiki/`, integrating new information, noting contradictions with existing content.
6. Update `wiki/index.md` with the new and updated pages.
7. Append an entry to `wiki/log.md`:
   ```
   ## [YYYY-MM-DD] ingest | Source Title
   Summary of what was processed and what changed.
   ```

### Answer a query

When the user asks a question:

1. Read `wiki/index.md` to identify relevant pages.
2. Read the relevant pages.
3. Synthesize an answer with citations to wiki pages (and source pages where useful).
4. If the answer is substantial and reusable, offer to file it as a new wiki page.
5. Optionally append a query entry to `wiki/log.md`.

### Lint the wiki

When the user asks to "lint" or "health-check" the wiki:

1. Scan all pages in `wiki/` for:
   - Contradictions between pages
   - Stale claims superseded by newer sources
   - Orphan pages (no inbound links)
   - Important concepts mentioned but lacking their own page
   - Missing cross-references
   - Data gaps that could be filled with a web search
2. Report findings and suggest fixes.
3. Suggest new questions to investigate or new sources to look for.

## Page types

| Type | Location | Purpose |
|------|----------|---------|
| Source summary | `wiki/sources/<slug>.md` | Summary of a single ingested source |
| Entity page | `wiki/<name>.md` | A person, org, place, product |
| Concept page | `wiki/<concept>.md` | An idea, theme, or topic |
| Overview | `wiki/overview.md` | High-level synthesis of the whole domain |
| Query result | `wiki/queries/<slug>.md` | A saved answer or analysis |
| Index | `wiki/index.md` | Catalog of all wiki pages |
| Log | `wiki/log.md` | Chronological record |

## Style guidelines

- Write wiki pages for a reader who knows the domain but not the specific source.
- Prefer synthesis over transcription — extract meaning, don't just quote.
- Flag contradictions explicitly: > **Contradiction:** Source A says X, Source B says Y.
- Use `[[double brackets]]` style for concepts you plan to make pages for but haven't yet (Obsidian treats these as links automatically).
- Keep pages focused — split a page when it gets unwieldy rather than letting it grow indefinitely.
- Aim for dense cross-linking: if a page mentions an entity or concept that has its own page, link to it.
