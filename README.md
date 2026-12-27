# Blood by Example

Source and build tools for **[Blood by Example](https://bloodbyexample.com)**, a
site that teaches [Blood](https://blood-lang.org)
([anomalyco/blood](https://github.com/anomalyco/blood)) through annotated
example programs, in the style of [Go by Example](https://gobyexample.com).

## Layout

- `examples/`: one directory per example (`.blood` source and `.sh` output).
- `examples.txt`: the order of examples on the site.
- `templates/`: HTML templates, CSS, JS, and images.
- `tools/`: the build tools, written in Blood:
  - `generate` renders the examples into `public/`.
  - `lint` checks that code lines fit the page and that each example's
    `.sh` session still matches live output (comments stripped).
  - `serve` serves `public/` locally.

`public/` is generated and not committed.

## Building

Requires `blood` on your `PATH` ([install](https://blood-lang.org));
tested with v0.0.25.

```console
$ tools/lint
$ tools/generate
$ tools/serve        # http://127.0.0.1:8000, set PORT to change
```

## Deploy

GitHub Actions builds the site and deploys `public/` to Cloudflare Workers:
production on `main`, a `pr-<number>` preview for each pull request. Closing
the pull request removes the preview. See [`AGENTS.md`](AGENTS.md#ci) for
details.

Required GitHub Actions secrets:

- `CLOUDFLARE_API_TOKEN`: created from
  [Account API tokens](https://dash.cloudflare.com/?to=/:account/api-tokens)
  with the **Edit Cloudflare Workers** template, scoped to the account.
- `CLOUDFLARE_ACCOUNT_ID`: the account that owns the Worker.
- `GH_ADMIN_TOKEN`: a fine-grained PAT for this repo with
  **Administration: Read and write**, used to delete preview environments.
  `GITHUB_TOKEN` can't do this.

Blood doesn't run on Cloudflare Workers Builds.

## License

[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Adapted from
[Go by Example](https://gobyexample.com) by Mark McGranaghan, licensed under
[CC BY 3.0](https://creativecommons.org/licenses/by/3.0/).
