# AGENTS.md — fhir

**Scope:** this repository. The workspace rules are in
`/home/healthbgd/zarishhealth/GOVERNANCE.md`; where the two disagree, the stricter
rule wins. `CATALOGUE.md` §3.7 has the layout, `BLUEPRINT.md` §7 the canonical bases.

## Verify

```sh
scripts/check.sh      # config, sushi, naming, reuse, gitleaks
scripts/build-ig.sh   # SUSHI (Node), then the IG Publisher (Java, rule 14 exception)
```

No workflow is committed. SUSHI is a Node tool and is not installed on every
machine; when it is missing — or when `input/fsh/` is still empty (tasks F-01 to
F-05) — the check is reported as **skipped**, never as passing.

`scripts/build-ig.sh` runs the IG Publisher. It is the one Java tool this repository
is allowed to run, only as a build step, only with the maintainer's approval, and it
never ships. Every tree it generates is gitignored.

## Cautions

- **Rule 14:** the IG Publisher is Java. It may run in CI or on the maintainer's
  machine only, under approval; it never ships and never enters a container image.
  `input-cache/`, `output/`, `temp/`, `template/` and `fsh-generated/` stay gitignored.
- Never hand-edit generated JSON under `input/`.
- FHIR is **R5**. Referrals use `ServiceRequest` — never `ReferralRequest`.
- The canonical base and the `NamingSystem` URIs are permanent.
- Synthetic examples only, and mark them as synthetic.
