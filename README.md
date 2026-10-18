# fhir

The FHIR R5 Implementation Guide: the profiles, code systems, value sets and
identifier systems for the platform. Canonical base and package:

- Canonical: <https://zarishhealth.github.io/fhir> (permanent)
- Package id: `zarishhealth.fhir`
- FHIR version: R5 (5.0.0)

`CATALOGUE.md` §3.7 lists the layout; `BLUEPRINT.md` §7 fixes the canonical bases
and the identifier-system URIs.

## Build

```sh
scripts/check.sh      # config, sushi, naming, reuse, gitleaks
scripts/build-ig.sh   # SUSHI, then the IG Publisher -> output/ (gitignored)
```

SUSHI is a Node tool. The HL7 IG Publisher is Java and runs **only** as a build step,
under the build-time-only exception in `GOVERNANCE.md` (rule 14): it never ships, and
`input-cache/`, `output/`, `temp/`, `template/` and `fsh-generated/` stay out of the
repository. Both tools are optional on a developer machine; the build needs Node and
a JDK.

No workflow is committed. Validation runs on the machine that made the change, and a
missing tool is reported as **skipped**, never as passing.

## Contributing

- Change FSH under `input/fsh/`; never edit a generated file.
- The canonical base and the four `NamingSystem` URIs are permanent.
- Synthetic examples only — no real patient data, ever.
- Licence: the guide text is CC-BY-4.0; see `REUSE.toml`.
