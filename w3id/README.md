# w3id.org/shift redirect configuration

`.htaccess` here is a **reference copy** of the configuration deployed at
`https://w3id.org/shift/`. The live copy is not served from this repository — it
lives in the [w3id.org registry](https://github.com/perma-id/w3id.org) under
`shift/.htaccess`, and changes only take effect when merged there.

It is kept here so the redirect behaviour is reviewable alongside the ontology it
points at. If you change one, change the other.

## What it does

| Request to `w3id.org/shift/…` | Goes to |
|---|---|
| `core` with `Accept: text/turtle`, `application/rdf+xml` or `application/ld+json` | `raw.githubusercontent.com/oreganb/shift/main/ontology/shift.ttl` |
| `core` from a browser | this repository |
| anything else | this repository, path preserved |

## History

This file previously sat at `ontology/shift.ttl` — the very path the first rule
redirects to. Resolving `https://w3id.org/shift/core` with `Accept: text/turtle`
therefore returned HTTP 200 serving these `RewriteRule` lines as `text/plain`
instead of an ontology. `ontology/shift.ttl` now holds the real merged
serialisation, generated from the
[oreganb/shift-kg](https://github.com/oreganb/shift-kg) release.
