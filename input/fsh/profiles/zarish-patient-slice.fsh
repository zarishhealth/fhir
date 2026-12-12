Profile: ZarishPatient
Parent: Patient
Id: zarish-patient
Title: "ZarishHealth Patient"
Description: "FHIR R5 Patient profile for the synthetic registration workflow."
* identifier 1..*
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains
    fcn 0..1 MS and
    mrn 0..1 MS and
    progressId 0..1 MS and
    shelterNumber 0..1 MS
* identifier[fcn].system = "https://zarishhealth.github.io/fhir/sid/synthetic-fcn" (exactly)
* identifier[fcn].value 1..1
* identifier[mrn].system = "https://zarishhealth.github.io/fhir/sid/synthetic-mrn" (exactly)
* identifier[mrn].value 1..1
* identifier[progressId].system = "https://zarishhealth.github.io/fhir/sid/synthetic-progress-id" (exactly)
* identifier[progressId].value 1..1
* identifier[shelterNumber].system = "https://zarishhealth.github.io/fhir/sid/synthetic-shelter-number" (exactly)
* identifier[shelterNumber].value 1..1
* name 1..1 MS
* name.family 1..1 MS
* name.given 1..* MS
* birthDate 0..1 MS
* gender 0..1 MS

Profile: ZarishEncounter
Parent: Encounter
Id: zarish-encounter
Title: "ZarishHealth Encounter"
Description: "FHIR R5 Encounter profile for a synthetic patient workflow."
* status 1..1 MS
* class 1..1 MS
* subject 1..1 MS
* subject only Reference(ZarishPatient)
* actualPeriod 1..1 MS

Profile: ZarishServiceRequest
Parent: ServiceRequest
Id: zarish-service-request
Title: "ZarishHealth ServiceRequest"
Description: "FHIR R5 referral/request profile for a synthetic patient workflow."
* status 1..1 MS
* intent 1..1 MS
* subject 1..1 MS
* subject only Reference(ZarishPatient)
* code 1..1 MS
* authoredOn 1..1 MS
