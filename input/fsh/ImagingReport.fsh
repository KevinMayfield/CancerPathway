Logical:        ImagingReport
Id:             ImagingReport
Title:          "Imaging Report"
Description:    """
**Proof of concept - not an authoritative source.**

The content of an imaging (radiology) report on a cancer pathway. It combines:

- the **Core - Imaging** section of the [COSD User Guide v10](https://digital.nhs.uk/ndrs/data/data-sets/cosd/cosd-user-guide-v10/core---imaging) -
  coded items labelled `CR`
- report sections from the Royal College of Radiologists (RCR)
  [reporting standards, third edition](https://www.rcr.ac.uk/media/wlsf4ufl/ppqi_reporting-standards-guidance.pdf) (October 2025)
- report fields from the RCR [Radiology reporting networks](https://www.rcr.ac.uk/media/wwtp2mif/rcr-publications_radiology-reporting-networks-understanding-the-technical-options_march-2022.pdf)
  guidance (March 2022) and the draft NHS England
  [Imaging Report profile](https://nhsdigital.github.io/national-imaging-repository-specification/StructureDefinition-ImagingReport.html)

COSD codes very little of the report and takes findings from the report text
(CR0160). This model structures findings for clinical use; the full text is still
needed alongside them. Elements with no `CR` code are not COSD items. COSD tumour site specific
imaging items are not included.
"""
Characteristics: #can-be-target

* ^experimental = true
* obeys img-exam-1 and img-stage-1

// General report information

* reportIdentifier 1..1 Identifier "Report Identifier" "Unique identifier of the imaging report"
* reportStatus 1..1 code "Report Status" "RCR statuses: Registered, Provisional, Final, Corrected, Appended, Deleted (entered-in-error)"
* authorisedDateTime 0..1 dateTime "Report Authorised" "When the report was finalised"
* reportText 0..1 string "Imaging Report Text" "Full text of the imaging report. The registry derives final stage and diagnosis date from it (CR0160)"
* imagingOutcome 0..1 CodeableConcept "Imaging Outcome" "01 Abnormal, 02 Normal, 03 Benign, 04 Non-Diagnostic, 05 Inadequate, 09 Not Known (CR6780)"
* failsafeAlert 0..1 boolean "Failsafe Alert" "The report needs the referrer's attention, e.g. an unexpected or time-critical finding"
* aiGeneratedContent 0..1 string "AI-generated Content" "Which content is AI-generated. A named author remains responsible for the report"

// Who requested and why

* request 0..1 BackboneElement "Request" "The imaging request being answered"
  * orderIdentifier 0..1 Identifier "Order Number" "Placer order number"
  * requester 0..1 Identifier "Requester professional registration" "e.g. GMC number"
  * organisation 0..1 Identifier "Requesting organisation" "ODS code"
  * clinicalDetails 0..1 string "Clinical Details" "Ideally the referrer's own text, including relevant past treatment"
  * clinicalQuestion 0..1 string "Clinical Question" "The question the conclusion should answer"

// Who reported

* reportedBy 1..1 BackboneElement "Reported by" "Authors of the report"
  * primaryReporter 0..1 BackboneElement "Primary Reporter" "Named author. Expected on authorised reports; absent for registered or auto-reported examinations"
    * identifier 1..1 Identifier "Professional registration" "Registration body and number, e.g. GMC or HCPC"
    * name 1..1 string "Name" "Name of the reporter"
    * role 0..1 string "Job title" "Job title or professional status"
  * secondaryReporter 0..* BackboneElement "Secondary Reporter" "Supervising or contributing reporters"
    * identifier 1..1 Identifier "Professional registration" "Registration body and number"
    * name 0..1 string "Name" "Name of the reporter"
    * role 0..1 string "Job title" "Job title or professional status"
  * organisation 0..1 Identifier "Reporting organisation" "ODS code. May differ from the imaging site"

// What imaging was done

* examination 1..* BackboneElement "Examination" "Each imaging event covered by the report. Give a NICIP or SNOMED CT code, or else the modality"
  * accessionNumber 0..1 Identifier "Accession Number" "Radiology accession number"
  * studyInstanceUid 0..* Identifier "Study Instance UID" "DICOM study, links the report to its images"
  * imagingSite 1..1 Identifier "Organisation Site Identifier (of Imaging)" "ODS site code (CR0310)"
  * imagingDate 1..1 dateTime "Procedure Date (Cancer Imaging)" "When the imaging was carried out. COSD needs the date only (CR0320)"
  * code 0..1 CodeableConcept "Imaging Code" "NICIP (CR1610) and/or SNOMED CT (CR3110) code, as separate codings"
  * modality 0..1 CodeableConcept "Cancer Imaging Modality" "Needed by COSD only if there is no imaging code (CR0330)"
  * anatomicalSite 0..1 CodeableConcept "Imaging Anatomical Site" "OPCS-4 Z code (CR0340)"
  * anatomicalSide 0..1 CodeableConcept "Anatomical Side (Imaging)" "L Left, R Right, M Midline, B Bilateral, 8 Not applicable, 9 Not Known (CR3000)"
  * technique 0..1 string "Technique" "Protocol, contrast and other technical detail where it aids understanding"
  * limitations 0..1 string "Limitations" "Image quality or other limits on diagnostic accuracy"

// Earlier imaging

* comparison 0..* BackboneElement "Comparison" "Earlier imaging compared with this examination"
  * study 0..1 Identifier "Earlier study" "Accession number or Study Instance UID"
  * date 0..1 date "Date of earlier study" "When it was carried out"
  * description 1..1 string "Description" "Earlier study, or a statement that relevant earlier imaging was unavailable"

// Findings

* finding 0..* BackboneElement "Finding" "One lesion or observation, including a relevant negative. Repeats"
  * identifier 0..1 Identifier "Finding identifier" "Identifies the same lesion in later reports, e.g. for follow-up"
  * accessionNumber 0..1 Identifier "Examination" "Accession number of the examination it was seen on, if the report covers more than one"
  * code 1..1 CodeableConcept "What was found" "SNOMED CT clinical finding preferred. Text alone is allowed if there is no suitable code"
  * presence 1..1 CodeableConcept "Presence" "Present, absent (a relevant negative) or indeterminate"
  * description 0..1 string "Description" "The finding in the reporter's words"
  * bodySite 0..1 CodeableConcept "Body site" "Where the finding is"
  * laterality 0..1 CodeableConcept "Laterality" "Side of the body"
  * measurement 0..* BackboneElement "Measurement" "Repeats, e.g. long axis and short axis"
    * type 1..1 CodeableConcept "Measurement type" "e.g. longest diameter, short axis, volume, SUVmax"
    * value 1..1 Quantity "Value" "UCUM units, e.g. mm"
  * characteristic 0..* BackboneElement "Characteristic" "Appearance of the finding. Repeats"
    * type 1..1 CodeableConcept "Characteristic type" "e.g. shape, contour, density, enhancement pattern, signal intensity, echogenicity"
    * value 1..1 CodeableConcept "Value" "e.g. spiculated, enhancing"
  * suspicionScore 0..* BackboneElement "Radiological suspicion score" "Repeats, as each modality may be scored"
    * scoringSystem 1..1 CodeableConcept "Scoring system" "e.g. breast R (mammography), U (ultrasound) or M (MRI)"
    * score 1..1 CodeableConcept "Score" "e.g. 4"
  * change 0..1 CodeableConcept "Change since earlier imaging" "New, increased, stable, decreased or resolved"
  * incidental 0..1 boolean "Incidental finding" "True if unrelated to the clinical question"

// Clinical TNM stage

* clinicalStage 0..1 BackboneElement "Clinical TNM stage (imaging)" "Stage suggested by this imaging. It informs, but is not, the final pretreatment stage agreed at the MDT"
  * codingEdition 1..1 CodeableConcept "TNM Coding Edition" "1 UICC, 2 AJCC, 3 ENETS (CR6980)"
  * version 1..1 string "TNM Version Number" "Version used for staging, e.g. 8 (CR2070)"
  * t 0..1 CodeableConcept "T Category (Clinical)" "Primary tumour"
  * n 0..1 CodeableConcept "N Category (Clinical)" "Regional lymph nodes"
  * m 0..1 CodeableConcept "M Category (Clinical)" "Distant metastases"
  * stageGrouping 0..1 CodeableConcept "TNM Stage Grouping (Clinical)" "Overall stage, if the reporter gives one"
  * neoadjuvantTherapy 0..1 CodeableConcept "Neoadjuvant Therapy Indicator" "Y if staged after treatment given before surgery (ycTNM). Not a COSD imaging item"

// Conclusion and advice

* conclusion 0..1 string "Conclusion" "Short, actionable answer to the clinical question. May be omitted from short reports"
* recommendation 0..* string "Recommendation" "Specific advice on further tests or actions"

// Terminology bindings

* reportStatus from http://hl7.org/fhir/ValueSet/diagnostic-report-status (required)
* imagingOutcome from COSDImagingOutcome (required)
* examination.modality from COSDCancerImagingModality (required)
* examination.anatomicalSide from COSDImagingAnatomicalSide (required)
* finding.code from http://hl7.org/fhir/ValueSet/clinical-findings (preferred)
* finding.presence from ImagingFindingPresence (required)
* finding.change from ImagingFindingChange (required)
* finding.bodySite from CancerTopography (extensible)
* finding.laterality from COSDImagingAnatomicalSide (required)
* clinicalStage.codingEdition from COSDTNMCodingEdition (required)
* clinicalStage.neoadjuvantTherapy from COSDNeoadjuvantTherapyIndicator (required)

Invariant:      img-exam-1
Description:    "Each examination has an imaging code (NICIP or SNOMED CT) or a modality"
Severity:       #error
Expression:     "examination.all(code.exists() or modality.exists())"

Invariant:      img-stage-1
Description:    "A clinical stage has at least one of T, N, M or stage grouping"
Severity:       #error
Expression:     "clinicalStage.all(t.exists() or n.exists() or m.exists() or stageGrouping.exists())"

Mapping:        ImagingReport-COSD
Source:         ImagingReport
Target:         "https://digital.nhs.uk/ndrs/data/data-sets/cosd"
Id:             cosd
Title:          "COSD v10 Core - Imaging"
* reportText -> "CR0160 Imaging Report Text"
* imagingOutcome -> "CR6780 Imaging Outcome"
* examination.imagingSite -> "CR0310 Organisation Site Identifier (of Imaging)"
* examination.imagingDate -> "CR0320 Procedure Date (Cancer Imaging)"
* examination.code -> "CR1610 Imaging Code (NICIP) / CR3110 Imaging Code (SNOMED CT)"
* examination.modality -> "CR0330 Cancer Imaging Modality"
* examination.anatomicalSite -> "CR0340 Imaging Anatomical Site"
* examination.anatomicalSide -> "CR3000 Anatomical Side (Imaging)"
* finding.measurement -> "CR0350 Lesion Size (Radiological) - retired in v10"
* clinicalStage -> "Core - Staging. T, N, M and grouping inform the MDT-agreed final pretreatment stage and are not equivalent to it"
* clinicalStage.codingEdition -> "CR6980 TNM Coding Edition"
* clinicalStage.version -> "CR2070 TNM Version Number (Staging)"
* clinicalStage.t -> "Informs CR0520 T Category (Final Pretreatment)"
* clinicalStage.n -> "Informs CR0540 N Category (Final Pretreatment)"
* clinicalStage.m -> "Informs CR0560 M Category (Final Pretreatment)"
* clinicalStage.stageGrouping -> "Informs CR0580 TNM Stage Grouping (Final Pretreatment)"

Mapping:        ImagingReport-HL7v2
Source:         ImagingReport
Target:         "http://hl7.org/v2"
Id:             hl7v2
Title:          "HL7 v2 ORU_R01 (indicative)"
Description:    "Indicative. From the draft NHS England Imaging Report profile and RCR Radiology reporting networks, except where marked proposed."
* reportIdentifier -> "OBR-3"
* reportStatus -> "OBR-25 (RCR: R, P, F, C, B appended, D deleted)"
* authorisedDateTime -> "OBR-22"
* reportText -> "OBX-5"
* imagingOutcome -> "OBX, coded value - proposed"
* failsafeAlert -> "OBX-8 = A"
* request.orderIdentifier -> "ORC-2 / OBR-2 - proposed"
* request.requester -> "OBR-16 - proposed"
* request.clinicalDetails -> "OBR-13 - proposed"
* reportedBy.primaryReporter -> "OBR-32"
* reportedBy.secondaryReporter -> "OBR-33"
* examination.accessionNumber -> "ORC-3"
* examination.studyInstanceUid -> "OBX - proposed"
* examination.imagingSite -> "PV1-3.4"
* examination.imagingDate -> "OBR-7"
* examination.code -> "OBR-4"
* examination.modality -> "OBR-24 (HL7 table 0074 or DICOM code, needs translating to COSD) - to confirm"
* finding -> "OBX group, one OBX-4 value per finding - proposed"
* finding.code -> "OBX (CWE) - proposed"
* finding.presence -> "OBX (CWE) - proposed"
* finding.description -> "OBX (TX) - proposed"
* finding.bodySite -> "OBX-20 (v2.7 onwards), or OBX (CWE) in earlier versions - proposed"
* finding.measurement -> "OBX (NM), type in OBX-3, units in OBX-6 - proposed"
* finding.characteristic -> "OBX (CWE), type in OBX-3 - proposed"
* finding.suspicionScore -> "OBX (CWE), scoring system in OBX-3 - proposed"
* finding.change -> "OBX (CWE) - proposed"
* clinicalStage -> "OBX (CWE), one per category - proposed"
* conclusion -> "OBX-5 - proposed"

Mapping:        ImagingReport-FHIR-IG
Source:         ImagingReport
Target:         "https://fhir.acme.example.org/CancerPathologyReport"
Id:             fhir
Title:          "FHIR (this IG)"
* -> "CancerImagingDiagnosticReport"
* reportIdentifier -> "CancerImagingDiagnosticReport.identifier"
* reportStatus -> "CancerImagingDiagnosticReport.status"
* authorisedDateTime -> "CancerImagingDiagnosticReport.issued"
* reportText -> "CancerImagingDiagnosticReport.presentedForm"
* imagingOutcome -> "CancerImagingDiagnosticReport.conclusionCode"
* request -> "ServiceRequest"
* reportedBy.primaryReporter -> "CancerImagingDiagnosticReport.resultsInterpreter"
* examination.accessionNumber -> "ImagingStudy.identifier"
* examination.studyInstanceUid -> "ImagingStudy.identifier"
* examination.imagingSite -> "CancerImagingDiagnosticReport.performer (Organization)"
* examination.imagingDate -> "CancerImagingDiagnosticReport.effectiveDateTime"
* examination.code -> "CancerImagingDiagnosticReport.code"
* examination.modality -> "CancerImagingDiagnosticReport.category"
* examination.technique -> "CancerImagingComposition.section[procedure].text"
* examination.limitations -> "CancerImagingComposition.section[procedure].text"
* comparison -> "CancerImagingComposition.section[comparison].text"
* finding -> "ImagingFinding"
* finding.code -> "ImagingFinding.code"
* finding.presence -> "ImagingFinding.valueCodeableConcept"
* finding.description -> "ImagingFinding.note"
* finding.bodySite -> "ImagingFinding.bodySite"
* finding.measurement -> "ImagingFinding.component"
* finding.characteristic -> "ImagingFinding.component"
* finding.suspicionScore -> "ImagingFinding.component"
* finding.change -> "ImagingFinding.component"
* clinicalStage -> "ClinicalTNMObservation"
* clinicalStage.codingEdition -> "ClinicalTNMObservation.method"
* clinicalStage.version -> "ClinicalTNMObservation.method.text"
* clinicalStage.t -> "ClinicalTNMObservation (LOINC 21905-5)"
* clinicalStage.n -> "ClinicalTNMObservation (LOINC 21906-3)"
* clinicalStage.m -> "ClinicalTNMObservation (LOINC 21907-1)"
* clinicalStage.stageGrouping -> "ClinicalTNMObservation (LOINC 21908-9)"
* conclusion -> "CancerImagingDiagnosticReport.conclusion"
* recommendation -> "CancerImagingComposition.section[recommendation].text"

Mapping:        ImagingReport-FHIR
Source:         ImagingReport
Target:         "https://hl7.eu/fhir/imaging"
Id:             fhir-eu-imaging
Title:          "HL7 Europe Imaging Report (indicative)"
Description:    "Indicative, against a ballot version. To confirm."
* -> "DiagnosticReport: Imaging Report"
* reportIdentifier -> "DiagnosticReport.identifier"
* reportStatus -> "DiagnosticReport.status"
* authorisedDateTime -> "DiagnosticReport.issued"
* reportText -> "DiagnosticReport.presentedForm"
* request -> "ServiceRequest: Imaging Order"
* request.orderIdentifier -> "ServiceRequest.identifier"
* request.requester -> "ServiceRequest.requester"
* request.clinicalDetails -> "ServiceRequest.reasonCode"
* reportedBy -> "DiagnosticReport.resultsInterpreter"
* reportedBy.organisation -> "DiagnosticReport.performer"
* examination -> "Procedure: Imaging Acquisition; ImagingStudy"
* examination.accessionNumber -> "ServiceRequest.identifier (accession number)"
* examination.studyInstanceUid -> "ImagingStudy.identifier"
* examination.imagingDate -> "DiagnosticReport.effective[x]"
* examination.code -> "DiagnosticReport.code; Procedure.code"
* examination.modality -> "ImagingStudy.modality"
* examination.anatomicalSite -> "Procedure.bodySite"
* comparison -> "DiagnosticReport comparison study extension"
* finding -> "Observation: Imaging Finding"
* finding.identifier -> "Observation.identifier"
* finding.code -> "Observation.valueCodeableConcept, or Observation.code - to confirm"
* finding.presence -> "Observation.value[x] or Observation.interpretation - to confirm"
* finding.description -> "Observation.note"
* finding.bodySite -> "Observation.bodySite"
* finding.laterality -> "Observation.bodySite (laterality qualifier)"
* finding.measurement -> "Observation.component (valueQuantity)"
* finding.characteristic -> "Observation.component (valueCodeableConcept)"
* finding.suspicionScore -> "Observation.component (valueCodeableConcept)"
* finding.change -> "Observation.component (valueCodeableConcept)"
* clinicalStage -> "Observation (TNM stage group), with T, N and M Observations as members"
* clinicalStage.codingEdition -> "Observation.method"
* clinicalStage.version -> "Observation.method"
* clinicalStage.t -> "TNMPrimaryTumorCategory"
* clinicalStage.n -> "TNMRegionalNodesCategory"
* clinicalStage.m -> "TNMDistantMetastasesCategory"
* clinicalStage.stageGrouping -> "TNMStageGroup"
* conclusion -> "DiagnosticReport.conclusion; impression extension"
* recommendation -> "DiagnosticReport recommendation extension"
