# ZarishHealth FHIR Implementation Guide

This Implementation Guide holds the FHIR R5 profiles, code systems, value sets and
identifier systems that the ZarishHealth platform uses: registering a patient,
delivering a service, referring on, and recording where the work happened.

The canonical base is <https://zarishhealth.github.io/fhir> and it is permanent.

Everything in this repository is synthetic. No real patient data is stored here.

## Contents

The artefacts are written in FHIR Shorthand under `input/fsh/`:

| Folder | What it holds |
| --- | --- |
| `profiles/` | `zarish-patient`, `zarish-encounter`, `zarish-service-request-referral`, `zarish-location-camp` |
| `code-systems/` | `service`, `origin-category`, `registration-category`, `administrative-division`, `camp-block` |
| `value-sets/` | Relationship types, gender and languages |
| `naming-systems/` | The four platform identifier systems |
| `extensions/` | Platform extensions |
