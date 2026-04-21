# Turbo: Advance vs Replace

Demo repo for a blog post about **Turbo Drive `advance` vs `replace`**. A minimal Rails 8 blog showing both patterns in practice.

## Stack

- **Ruby** 3.4.6
- **Rails** 8.0.5
- **Database** SQLite
- **Front end** Hotwire (Turbo + Stimulus), Propshaft + importmap-rails, Pico.css via CDN

### Notable gems

- `pagy` — pagination
- `faker` — seed data (dev/test only)

## Getting started

```bash
git clone <this-repo> turbo-advance-vs-replace
cd turbo-advance-vs-replace
bin/setup
```

`bin/setup` installs gems, prepares the database, seeds 100 articles, and starts the dev server. Then open <http://localhost:3000>.

## Try it out

See [`DEMO.md`](./DEMO.md) for a step-by-step walkthrough of both patterns — what to click, what to watch in the browser console, and what it proves.
