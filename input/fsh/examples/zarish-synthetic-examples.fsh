Instance: synthetic-patient-example
InstanceOf: ZarishPatient
Usage: #example
* id = "0192f4a8-7b3c-7d1e-9a2b-3c4d5e6f7a8b"
* identifier[mrn].system = "https://zarishhealth.github.io/fhir/sid/synthetic-mrn"
* identifier[mrn].value = "SYN-MRN-0001"
* name.family = "SYNTHETIC"
* name.given[0] = "PATIENT-0001"
* gender = #unknown
* birthDate = "2000-01-01"

Instance: synthetic-encounter-example
InstanceOf: ZarishEncounter
Usage: #example
* id = "0192f4a8-7b3c-7d1e-9a2b-3c4d5e6f7a8c"
* status = #finished
* class = http://terminology.hl7.org/CodeSystem/v3-ActCode#AMB "ambulatory"
* subject = Reference(synthetic-patient-example)
* actualPeriod.start = "2026-01-01T00:00:00Z"
* actualPeriod.end = "2026-01-01T00:30:00Z"

Instance: synthetic-service-request-example
InstanceOf: ZarishServiceRequest
Usage: #example
* id = "0192f4a8-7b3c-7d1e-9a2b-3c4d5e6f7a8d"
* status = #active
* intent = #order
* subject = Reference(synthetic-patient-example)
* code.concept.text = "SYNTHETIC SERVICE REQUEST"
* authoredOn = "2026-01-01T00:00:00Z"
