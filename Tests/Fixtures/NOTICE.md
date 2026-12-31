# The description

`openapi.json` is `vercel-spec.json` of https://github.com/vercel/sdk, unchanged. The weekly update (`.github/workflows/update.yml`) copies it again, from the address in `source.json`, so the history of the file says when its copy was made.

Apache License 2.0: `LICENSE` beside it is the vendor's, unchanged; the update stops when that text changes.

The generated code follows the file with the corrections of `profile.json`: the address of the API is named `origin`; path parameters that name one place in different ways have one name (`{idOrName}` for a project), so that one step of the chain reaches every call of that place; and reads of a collection are marked as lists.
