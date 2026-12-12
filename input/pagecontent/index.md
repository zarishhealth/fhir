# ZarishHealth FHIR Implementation Guide

This Implementation Guide defines the FHIR R5 contracts for the approved synthetic patient workflow. It contains profiles for `Patient`, `Encounter`, and `ServiceRequest`, four local identifier `NamingSystem` instances, and synthetic examples.

The canonical base is <https://zarishhealth.github.io/fhir> and is permanent. All examples are synthetic. No real patient data, geography, terminology dataset, or deployment identity is included.

## Profiles

- `ZarishPatient` requires at least one local identifier and keeps the technical UUIDv7 resource ID separate from local identifiers.
- `ZarishEncounter` references `ZarishPatient` and represents the first workflow's encounter record.
- `ZarishServiceRequest` references `ZarishPatient` and represents a referral or service request without introducing the obsolete `ReferralRequest` resource.

## Identifier systems

The guide defines synthetic-only URI systems for FCN, MRN, ProGress ID, and Shelter Number. These URI systems are schema-defined contract identifiers. They are not populated geography or identity datasets.

## Examples

The examples use unmistakable `SYNTHETIC` values and UUIDv7-shaped technical IDs. They are fixtures for validation and conformance work, not production records.
