# Demo walkthrough

Hands-on companion to my [BLOG](https://dev.to/pavelmyslik/turbo-advance-vs-replace-the-one-question-that-decides-everything-2f01-temp-slug-4054062?preview=31b8d12196b7426de94e8dbc7f4b9250f6dfee0083e766f9e779816f5e5fb7fba0e65527c5b0f11d33f8314f27c2a7fd5483c4aa1a9ef8027e0ed581) about using `data-turbo-action` inside Turbo frames. Two small experiments you can run in the browser to see `data-turbo-action="advance"` and `data-turbo-action="replace"` behave differently.

Start the app with `bin/setup` (or `bin/dev` if already installed) and open <http://localhost:3000>. Open your browser's **DevTools console** — you'll use it to inspect `history`.

---

## Experiment 1 — `advance` (pagination on `/articles`)

The article list is wrapped in a frame with `data-turbo-action="advance"`. Each pagination click promotes the frame navigation to a real visit, so a new history entry is pushed.

1. On `/articles`, open the console and check the current history length:

   ```js
   history.length
   ```

2. Click through a few pagination links (`?page=2`, `?page=3`, …). After each click:
   - the URL in the address bar changes
   - `history.length` grows by one
   - the rest of the page does **not** re-render — only the frame content swaps

3. Use the browser's **Back** and **Forward** buttons. You step through the paginated states one by one, exactly as if each page had been a full page load.

4. To confirm that only the frame is updating (not the whole page), type something into the **search input** above the list — it's there purely as a marker. Paginate again: the input keeps its value and focus state, because the surrounding DOM is untouched.

5. For a deeper look, try manually pushing an entry and watch the counter move:

   ```js
   history.pushState({}, "", "/articles?page=10")
   history.length
   ```

**Takeaway:** `advance` = each state is a real destination. Back goes step by step.

---

## Experiment 2 — `replace` (tabs on an article detail page)

Open any article (e.g. click the first one in the list). The tab bar (`Overview` / `Metadata`) lives in a frame with `data-turbo-action="replace"`. Switching tabs rewrites the current history entry instead of pushing a new one.

1. On the article detail page, note the current value of `history.length`.

2. Click back and forth between **Overview** and **Metadata** several times.
   - the URL updates (`?tab=overview` / `?tab=metadata`) so the tab is shareable
   - `history.length` stays the same — no new entries are added
   - this is equivalent to calling `history.replaceState(...)` manually

3. Click the browser's **Back** button. You land on `/articles` (the previous real page), **not** on the previously active tab. Every tab switch in between was collapsed into the same history entry.

4. To confirm that only the frame is swapping (not the whole page), **highlight the article title with your mouse** before clicking a tab. The selection stays in place while the tab content updates — the `<h1>` is outside the frame and never gets re-rendered.

**Takeaway:** `replace` = URL reflects state, but Back skips intermediate states.

---

## Cheat sheet

| What you do                | `advance` (list)                        | `replace` (tabs)                         |
| -------------------------- | --------------------------------------- | ---------------------------------------- |
| URL changes                | yes                                     | yes                                      |
| `history.length` grows     | yes, once per click                     | no                                       |
| Back button                | walks through each state                | skips straight to the previous real page |
| Equivalent `history` call  | `pushState`                             | `replaceState`                           |
