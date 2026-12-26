# Blood by Example

A [Go by Example](https://gobyexample.com)-style tour of Blood. Each example
is a small, runnable program whose comments become the page text.

## Layout

- `examples.txt`: the order of the site. One title per line; blank lines and
  `# ...` section headings are ignored by the generator.
- `examples/<slug>/<slug>.blood`: the program. The slug is the title,
  lowercased, with spaces and `/` turned into `-`.
- `examples/<slug>/<slug>.sh`: the shell session shown under the code: the
  `$ blood run ...` line and its exact output.
- `tools/generate` builds `public/`; `tools/lint` fails on code lines wider
  than 68 columns (`//` comment lines are exempt) and replays each `.sh`
  session to check that live output still matches (`#` comment lines are
  stripped before comparison).

## Order

Readers go top to bottom, so the order follows two rules:

1. **Building blocks first.** A page should only use what earlier pages
   introduced. If a forward reference can't be avoided, explain it in a short
   inline comment, or drop that part from the page.
2. **Common concepts before Blood-specific ones.** Start with what readers know
   from other languages; then cover what makes Blood different.

The two rules conflict where Blood-specific features are prerequisites
(`needs`/`provide`, ownership): concurrency, files, `Time`, and HTTP all
depend on them. So the sections are:

1. Common foundations: Basics, Collections and text, Types, Errors.
2. Blood core: Ownership, Views, Refinement Types, Effects, Provide.
3. Applied: Testing, Standard library, Programs and files, Concurrency,
   Networking and performance.

Within each section, common topics still come before Blood-specific ones,
and simpler topics before more complex ones. When adding an example, place it
after everything it uses, and keep its section in `examples.txt` up to date.

## Composition

- One concept per page. Show it a few ways, from simplest to most advanced;
  leave neighbouring concepts to their own pages.
- Start with a short intro comment, then `namespace <name>`, then the code.
  Put a comment before each step that's worth reading on its own.
- `main` is usually `needs { std.sys.Stdio } fails { std.sys.IoError }` and
  prints with `std.sys.Stdio.write_out(...)?`.
- Output must be deterministic. Provide `std.sys.MemFs`, `std.sys.Clock.Fixed`,
  or `std.tasks.Tasks.Deterministic` instead of touching the host. Live
  network or disk code may appear, but `main` should run offline.
- Keep the `.sh` output exactly what the recorded `$` commands print. After
  editing a page, run `tools/lint` and update the `.sh` if it reports a
  mismatch.
- Link related pages with `[text](slug)`; only link backwards unless the page
  is explicitly pointing ahead.

## CI

Everything lives in `.github/workflows/deploy.yml`. The site is a static
Cloudflare Worker (`wrangler.jsonc`) that serves `public/`.

- **Build (every run except a closed PR):** install Blood with
  `.github/actions/setup-blood` (pinned version), then run `tools/lint`
  and `tools/generate`. A too-wide code line, a missing example, or a
  `.sh` session that no longer matches live output fails the run.
- **Push to `main`, or a manual run on `main`:** `wrangler deploy` publishes
  the Worker to production. On those runs, the build job also uses the
  `production` GitHub environment. GitHub creates a deployment for each run
  (and the environment on first use) and links it to the Worker URL. Other
  runs set an empty environment name, so they don't use an environment.
- **PR opened, updated, or reopened:** `wrangler preview --name pr-<number>`
  uploads a preview Worker. wrangler-action also creates a GitHub
  Deployment with an environment named `pr-<number>`. The job then posts
  the preview URL as a PR comment (editing the previous comment instead of
  adding a new one). Finally it checks that `/` loads and that
  `/hello-world` is served as `text/html; charset=utf-8`. That check
  depends on `public/_headers`, because pages have no file extension.
- **PR closed or merged:** the `cleanup` job tears the preview down in three
  steps:
  1. `wrangler preview delete` removes the preview Worker.
  2. wrangler doesn't remove the GitHub Deployments it created. So the job
     marks each deployment for `pr-<number>` `inactive` and then deletes it,
     using `GITHUB_TOKEN`.
  3. It deletes the `pr-<number>` environment. `GITHUB_TOKEN` can't do
     that, so this step uses `GH_ADMIN_TOKEN`, a repo-scoped PAT. If that
     secret is unset, the step is skipped. A 404 counts as already deleted.

  Steps 2 and 3 run even if an earlier step fails.

Secrets: `CLOUDFLARE_API_TOKEN`, `CLOUDFLARE_ACCOUNT_ID`, and optionally
`GH_ADMIN_TOKEN`.

## Tone

- Plain, friendly, and brief, like Go by Example: "Here's how...", "You can...".
- Comments wrap at about 55 columns, a sentence or two each. Say what the line
  does or why it matters; don't narrate the obvious.
- Use backticks for code, types, and std paths. Italicize a term
  (`_closures_`) the first time a page defines it; link to Wikipedia for
  general concepts.
- When Blood differs from other languages, say so plainly: "Blood doesn't have
  `+` for strings."
