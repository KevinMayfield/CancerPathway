// Imaging report profiles. Based on core FHIR R4 with the section codes of HL7 Europe
// Imaging Report (1.0.0-ballot), which is not yet a dependency of this guide.

Profile:        CancerImagingComposition
Parent:         Composition
Id:             CancerImagingComposition
Title:          "Cancer Imaging Composition"
Description:    """
**Proof of concept - not an authoritative source.**

The Composition of a cancer imaging (radiology) report sent as a FHIR Document, for
document sharing. The imaging counterpart of the
[Cancer Pathology Composition](StructureDefinition-CancerPathologyComposition.html).

Uses the section codes and required sections of the HL7 Europe
[Composition: Imaging Report](https://hl7.eu/fhir/imaging/en/StructureDefinition-CompositionEuImaging.html)
(1.0.0-ballot), plus a clinical stage section. It is based on core `Composition`, not
on the HL7 Europe profile, and does not claim conformance to it.
"""
* ^experimental = true
* identifier 1..1 MS
* identifier ^short = "Report identifier, the same as the Diagnostic Report"
* status MS
* type = $loinc#18748-4 "Diagnostic imaging study"
* category MS
* category ^short = "HL7 Europe Imaging uses LOINC 85430-7 for an imaging report"
* subject 1..1 MS
* subject only Reference($EuPatient)
* author MS
* author ^short = "Reporting radiologist or radiographer"
* attester MS
* attester ^short = "Authorising reporter; attester.time is when the report was authorised"
* custodian MS
* custodian ^short = "Organisation responsible for the report"
* relatesTo MS
* relatesTo ^short = "Corrected or appended report - relatesTo code replaces or appends"

* section ^slicing.discriminator.type = #pattern
* section ^slicing.discriminator.path = "code"
* section ^slicing.rules = #open
* section contains
    order 1..1 MS and
    history 1..1 MS and
    procedure 1..1 MS and
    imagingStudy 1..1 MS and
    comparison 0..1 MS and
    findings 0..1 MS and
    clinicalStage 0..1 MS and
    impression 0..1 MS and
    recommendation 0..1 MS

* section[order] ^short = "Request - clinical details and the clinical question"
* section[order].code = $loinc#55115-0 "Requested imaging studies information Document"
* section[order].text 1..1
* section[order].entry only Reference(ServiceRequest)

* section[history] ^short = "Relevant history, including past treatment that affects interpretation"
* section[history].code = $loinc#11329-0 "History general Narrative - Reported"
* section[history].text 1..1

* section[procedure] ^short = "What imaging was done, the technique and any limitations"
* section[procedure].code = $loinc#55111-9 "Current imaging procedure descriptions Document"
* section[procedure].text 1..1

* section[imagingStudy] ^short = "The DICOM study reported on"
* section[imagingStudy].code = $loinc#18726-0 "Radiology studies (set)"
* section[imagingStudy].text 1..1
* section[imagingStudy].entry 1..*
* section[imagingStudy].entry only Reference(ImagingStudy)

* section[comparison] ^short = "Earlier imaging compared, or a statement that none was available"
* section[comparison].code = $loinc#18834-2 "Radiology Comparison study (narrative)"
* section[comparison].text 1..1

* section[findings] ^short = "Findings - narrative, with structured findings as entries"
* section[findings].code = $loinc#59776-5 "Procedure findings Narrative"
* section[findings].text 1..1
* section[findings].entry only Reference(ImagingFinding)

* section[clinicalStage] ^short = "Clinical TNM stage suggested by this imaging - not the MDT-agreed stage"
* section[clinicalStage].code = $loinc#75620-5 "TNM clinical staging before treatment panel Cancer"
* section[clinicalStage].text 1..1
* section[clinicalStage].entry only Reference(ClinicalTNMObservation)
* section[clinicalStage] ^comment = "Not a section of the HL7 Europe Imaging Report."

* section[impression] ^short = "Conclusion - a short answer to the clinical question"
* section[impression].code = $loinc#19005-8 "Radiology Imaging study [Impression] (narrative)"
* section[impression].text 1..1
* section[impression].entry only Reference(ImagingFinding or Condition)

* section[recommendation] ^short = "Specific advice on further tests or actions"
* section[recommendation].code = $loinc#18783-1 "Radiology Study recommendation (narrative)"
* section[recommendation].text 1..1
* section[recommendation].entry only Reference(ServiceRequest or CarePlan)

Profile:        CancerImagingDiagnosticReport
Parent:         DiagnosticReport
Id:             CancerImagingDiagnosticReport
Title:          "Cancer Imaging Diagnostic Report"
Description:    """
**Proof of concept - not an authoritative source.**

An imaging report on a cancer pathway, carrying the content of the
[Imaging Report logical model](StructureDefinition-ImagingReport.html). The coded
findings are in `result` and the full report text in `presentedForm`. COSD v10 Core -
Imaging items are labelled with their `CR` codes.
"""
* ^experimental = true
* identifier 1..* MS
* basedOn MS
* basedOn only Reference(ServiceRequest)
* status MS
* status ^comment = "RCR statuses: Registered = registered, Provisional = preliminary, Final = final, Corrected = corrected, Appended = appended, Deleted = entered-in-error."
* category MS
* category ^short = "Cancer Imaging Modality (CR0330)"
* category from COSDCancerImagingModality (preferred)
* code MS
* code ^short = "Imaging Code (NICIP) (CR1610) and/or Imaging Code (SNOMED CT) (CR3110)"
* subject 1..1 MS
* subject only Reference($EuPatient)
* effective[x] 1..1 MS
* effective[x] ^short = "Procedure Date (Cancer Imaging) (CR0320)"
* issued MS
* issued ^short = "When the report was authorised"
* performer 1..* MS
* performer ^short = "Organisation Site Identifier (of Imaging) (CR0310)"
* resultsInterpreter MS
* resultsInterpreter ^short = "Reporting radiologist or radiographer"
* result MS
* result only Reference(ImagingFinding or ClinicalTNMObservation)
* imagingStudy MS
* conclusion MS
* conclusionCode MS
* conclusionCode ^short = "Imaging Outcome (CR6780)"
* conclusionCode from COSDImagingOutcome (preferred)
* presentedForm MS
* presentedForm ^short = "Imaging Report Text (CR0160)"

Profile:        ImagingFinding
Parent:         Observation
Id:             ImagingFinding
Title:          "Imaging Finding"
Description:    """
**Proof of concept - not an authoritative source.**

One lesion or observation on imaging, including a relevant negative. `code` is what
was looked for and `value` is whether it was present, absent or indeterminate, so
**a receiver must read the value before using the code**. Measurements and
characteristics are components.
"""
* ^experimental = true
* status MS
* category 1..* MS
* category = $obscat#imaging
* code MS
* code ^short = "What was found or looked for, SNOMED CT preferred"
* code from http://hl7.org/fhir/ValueSet/clinical-findings (preferred)
* subject 1..1 MS
* subject only Reference($EuPatient)
* effective[x] MS
* value[x] 1..1 MS
* value[x] only CodeableConcept
* value[x] from ImagingFindingPresence (required)
* value[x] ^short = "Present, absent or indeterminate"
* note MS
* note ^short = "The finding in the reporter's words"
* bodySite MS
* bodySite from CancerTopography (preferred)
* derivedFrom MS
* derivedFrom ^short = "The imaging study it was seen on"
* component MS
* component ^short = "Measurements, characteristics, suspicion scores and change since earlier imaging"

Profile:        ClinicalTNMObservation
Parent:         Observation
Id:             ClinicalTNMObservation
Title:          "Clinical TNM Observation"
Description:    """
**Proof of concept - not an authoritative source.**

A clinical T, N or M category, or stage group, suggested by imaging. It informs, but
is not, the final pretreatment stage agreed by the MDT (COSD CR0520, CR0540, CR0560
and CR0580). The pathological equivalents are
[TNM Stage Group](StructureDefinition-TNMStageGroup.html) and its categories.
"""
* ^experimental = true
* status MS
* code MS
* code from ClinicalTNMCode (required)
* subject 1..1 MS
* subject only Reference($EuPatient)
* effective[x] MS
* value[x] 1..1 MS
* value[x] only CodeableConcept
* method 1..1 MS
* method ^short = "TNM Coding Edition (CR6980) and TNM Version Number (CR2070)"
* method from COSDTNMCodingEdition (extensible)
* hasMember MS
* hasMember only Reference(ClinicalTNMObservation)
* hasMember ^short = "On the stage group: its T, N and M categories"

ValueSet:       ClinicalTNMCode
Id:             clinical-tnm-code
Title:          "Clinical TNM Code"
Description:    "Proof of concept - not an authoritative source. LOINC codes for the clinical T, N and M categories and stage group."
* ^experimental = true
* $loinc#21905-5 "Primary tumor.clinical [Class] Cancer"
* $loinc#21906-3 "Regional lymph nodes.clinical [Class] Cancer"
* $loinc#21907-1 "Distant metastases.clinical [Class] Cancer"
* $loinc#21908-9 "Stage group.clinical Cancer"
