# SHIFT Ontology

Semantic Hierarchy for Intelligent Flexibility & Trading — the ontology, its
website, and the `https://w3id.org/shift` namespace redirects.

- `ontology/shift.ttl` — the published ontology: SHIFT core + rule vocabulary
  extension merged into one graph, and the target of the w3id
  content-negotiation redirect. **Generated** — it is built by
  `scripts/build_merged_ontology.py` in
  [oreganb/shift-kg](https://github.com/oreganb/shift-kg) and regenerated on each
  release, so edit the source modules there, not this file.
- `w3id/` — reference copy of the `w3id.org/shift` redirect configuration. The
  live copy lives in the [w3id.org registry](https://github.com/perma-id/w3id.org).
- `web/` — the PHP/JavaScript website that renders the ontology and the
  documentation vault. See [`web/README.md`](web/README.md).

**Knowledge graph and evaluation artefact:** the executable ABox, SPARQL rule
set, competency questions and evaluation harness live in
**[oreganb/shift-kg](https://github.com/oreganb/shift-kg)**.

## Licence

See [LICENSE](LICENSE).
