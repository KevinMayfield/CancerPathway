<div class="alert alert-danger" role="alert">
<b>Proof of concept.</b> This implementation guide is a demonstration only. It is
<b>not</b> an authoritative source, is not endorsed by NHS England, the National
Disease Registration Service or HL7, and must not be used for implementation or
clinical purposes. The authoritative sources are the standards each page references -
for example the <a href="https://nhsd-proxy.openprescribing.net/ndrs/data/data-sets/cosd/cosd-pathology-user-guide-v5.0/core---pathology">COSD Pathology User Guide</a>
or <a href="https://standards.nhs.uk/published-standards/palliative-care-coordination-core-content">SCCI1580</a>.
</div>

This page describes the common requirement for a **Cancer Imaging Report**: a
radiology report on a cancer pathway, such as a staging CT. It is the imaging
counterpart of the [Cancer Pathology Report](StructureDefinition-CancerPathologyComposition.html).
The content is defined by the [Imaging Report logical model](StructureDefinition-ImagingReport.html).

Unlike pathology, COSD codes very little of an imaging report. The registry takes
findings from the report text (CR0160). The structured findings here are for clinical
use, and most are not COSD items.

### References

- [COSD User Guide v10 - Core Imaging](https://digital.nhs.uk/ndrs/data/data-sets/cosd/cosd-user-guide-v10/core---imaging) - National Disease Registration Service
- [COSD User Guide v10 - Core Staging](https://digital.nhs.uk/ndrs/data/data-sets/cosd/cosd-user-guide-v10/core---staging) - National Disease Registration Service
- [Standards for interpretation and reporting of imaging investigations](https://www.rcr.ac.uk/media/wlsf4ufl/ppqi_reporting-standards-guidance.pdf), third edition - Royal College of Radiologists (RCR)
- [Radiology reporting networks: understanding the technical options](https://www.rcr.ac.uk/media/wwtp2mif/rcr-publications_radiology-reporting-networks-understanding-the-technical-options_march-2022.pdf) - RCR, source of most HL7 v2 mappings
- [HL7 Europe Imaging Report](https://hl7.eu/fhir/imaging/en/) (1.0.0-ballot) - section codes

### Domain Archetype

A **level 2** (field-level) view of the report, showing the FHIR resources it uses.

```mermaid
erDiagram
    Patient ||--|{ DiagnosticReport : subject
    ServiceRequest |o--o{ DiagnosticReport : "basedOn (optional)"
    ServiceRequest }o--o| Practitioner : requester
    DiagnosticReport }o--o{ Practitioner : resultsInterpreter
    DiagnosticReport }o--|{ Organization : performer
    DiagnosticReport ||--o{ ImagingStudy : imagingStudy
    DiagnosticReport ||--o{ ImagingFinding : result
    DiagnosticReport ||--o{ ClinicalTNMObservation : result
    ImagingFinding }o--o{ ImagingStudy : derivedFrom

    Patient {
        Identifier nhsNumber
    }
    ServiceRequest {
        Identifier orderIdentifier
        CodeableConcept reasonCode
    }
    Practitioner {
        Identifier registration
    }
    Organization {
        Identifier odsSiteCode "CR0310"
    }
    DiagnosticReport {
        Identifier identifier
        code status
        CodeableConcept category "CR0330"
        CodeableConcept code "CR1610, CR3110"
        dateTime effective "CR0320"
        instant issued
        CodeableConcept conclusionCode "CR6780"
        Attachment presentedForm "CR0160"
    }
    ImagingStudy {
        Identifier studyInstanceUid
        Identifier accessionNumber
    }
    ImagingFinding {
        CodeableConcept code
        CodeableConcept value "present, absent, indeterminate"
        CodeableConcept bodySite
        BackboneElement component "measurements"
    }
    ClinicalTNMObservation {
        CodeableConcept code "T, N, M or stage group"
        CodeableConcept value
        CodeableConcept method "CR6980, CR2070"
    }
```

### Detailed Model

Cardinalities are from the [logical model](StructureDefinition-ImagingReport.html).
HL7 v2 mappings are **indicative**. Those marked * are proposed by this guide.

#### Report

<div class="alert alert-info" role="alert">
<b>HL7 FHIR Profile:</b> <a href="StructureDefinition-CancerImagingDiagnosticReport.html">Cancer Imaging Diagnostic Report</a>
</div>

| Name | COSD | Value Set / Data Type | Cardinality | HL7 v2 ORU_R01 | HL7 FHIR |
|---|---|---|---|---|---|
| Report Identifier | - | Identifier | 1..1 | OBR-3 | DiagnosticReport.identifier |
| Report Status | - | FHIR diagnostic report status | 1..1 | OBR-25 | DiagnosticReport.status |
| Report Authorised | - | dateTime | 0..1 | OBR-22 | DiagnosticReport.issued |
| Imaging Report Text | CR0160 | string / Attachment | 0..1 | OBX-5 | DiagnosticReport.presentedForm |
| Imaging Outcome | CR6780 | [COSD Imaging Outcome](ValueSet-cosd-imaging-outcome.html) | 0..1 | OBX * | DiagnosticReport.conclusionCode |
| Organisation Site Identifier (of Imaging) | CR0310 | Identifier (ODS site code) | 1..1 | PV1-3.4 | DiagnosticReport.performer (Organization) |
| Procedure Date (Cancer Imaging) | CR0320 | dateTime | 1..1 | OBR-7 | DiagnosticReport.effectiveDateTime |
| Imaging Code | CR1610 / CR3110 | NICIP or SNOMED CT | 0..1 | OBR-4 | DiagnosticReport.code |
| Cancer Imaging Modality | CR0330 | [COSD Cancer Imaging Modality](ValueSet-cosd-cancer-imaging-modality.html) | 0..1 | OBR-24 | DiagnosticReport.category |
| Primary Reporter | - | Identifier (e.g. GMC, HCPC) | 0..1 | OBR-32 | DiagnosticReport.resultsInterpreter |
| Accession Number | - | Identifier | 0..1 | ORC-3 | ImagingStudy.identifier |
| Study Instance UID | - | Identifier | 0..* | OBX * | ImagingStudy.identifier |
{:.grid}

COSD needs an imaging code or a modality, not both.

#### Findings

<div class="alert alert-info" role="alert">
<b>HL7 FHIR Profile:</b> <a href="StructureDefinition-ImagingFinding.html">Imaging Finding</a>
</div>

| Name | COSD | Value Set / Data Type | Cardinality | HL7 v2 ORU_R01 | HL7 FHIR |
|---|---|---|---|---|---|
| What was found | - | SNOMED CT clinical finding (preferred) | 1..1 | OBX * | Observation.code |
| Presence | - | [Imaging Finding Presence](ValueSet-imaging-finding-presence.html) | 1..1 | OBX * | Observation.valueCodeableConcept |
| Description | - | string | 0..1 | OBX * | Observation.note |
| Body site and laterality | - | [Cancer Topography](ValueSet-cancer-topography.html) | 0..1 | OBX * | Observation.bodySite |
| Measurement | - (CR0350 retired in v10) | Quantity | 0..* | OBX * | Observation.component |
| Characteristic, suspicion score, change | - | CodeableConcept | 0..* | OBX * | Observation.component |
{:.grid}

<div class="alert alert-warning" role="alert">
<b>Read the value first.</b> <code>Observation.code</code> says what was looked for.
"Liver metastases" with the value <i>absent</i> means none were seen. A system that
reads only the code would record the opposite of the report.
</div>

#### Clinical TNM Stage

<div class="alert alert-info" role="alert">
<b>HL7 FHIR Profile:</b> <a href="StructureDefinition-ClinicalTNMObservation.html">Clinical TNM Observation</a>
</div>

| Name | Informs COSD | Code | Cardinality | HL7 FHIR |
|---|---|---|---|---|
| T Category (Clinical) | CR0520 | LOINC `21905-5` | 0..1 | Observation.valueCodeableConcept |
| N Category (Clinical) | CR0540 | LOINC `21906-3` | 0..1 | Observation.valueCodeableConcept |
| M Category (Clinical) | CR0560 | LOINC `21907-1` | 0..1 | Observation.valueCodeableConcept |
| TNM Stage Grouping (Clinical) | CR0580 | LOINC `21908-9` | 0..1 | Observation.valueCodeableConcept |
| TNM Coding Edition and Version | CR6980, CR2070 | - | 1..1 | Observation.method |
{:.grid}

This is the stage **suggested by the imaging**. COSD records the final pretreatment
stage agreed by the MDT, which can differ. Do not copy one into the other.

### FHIR Document

For **document sharing** the report is sent as a FHIR Document: a `Bundle` of type
`document` with a `Composition` as its first entry.

<div class="alert alert-warning" role="alert">
<b>Proposal.</b> This layout is a proposal for this proof of concept. The sections and
their codes are from HL7 Europe Imaging Report (1.0.0-ballot), apart from the imaging
stage section, which is added here.
</div>

| Section | Code | Cardinality | Entries | RCR report content |
|---|---|---|---|---|
| Order | LOINC `55115-0` | 1..1 | ServiceRequest | Clinical details and question |
| History | LOINC `11329-0` | 1..1 | Any | Relevant past treatment |
| Procedure | LOINC `55111-9` | 1..1 | Any | Protocol, technique and limitations |
| Imaging study | LOINC `18726-0` | 1..1 | ImagingStudy | - |
| Comparison | LOINC `18834-2` | 0..1 | Any | Prior imaging |
| Findings | LOINC `59776-5` | 0..1 | [Imaging Finding](StructureDefinition-ImagingFinding.html) | Observations |
| Imaging stage | LOINC `75620-5` | 0..1 | [Clinical TNM Observation](StructureDefinition-ClinicalTNMObservation.html) | - |
| Impression | LOINC `19005-8` | 0..1 | Imaging Finding, Condition | Conclusion |
| Recommendation | LOINC `18783-1` | 0..1 | ServiceRequest, CarePlan | Recommended tests or actions |
{:.grid}

#### What the reader sees

A viewer shows each section's narrative in order, like a printed report. The coded
entries sit behind it for computers to use.

The mock below is the fictitious [ImgDocument](#examples) example: Ned LIVERPOOL's
staging CT, two days after the [caecal biopsy](StructureDefinition-CancerPathologyComposition.html#what-the-reader-sees)
and before its histology was reported. The small grey labels show the Composition
element, LOINC code and entries. A real viewer would not show them.

<div style="border:1px solid #bbb; box-shadow:0 2px 8px rgba(0,0,0,0.15); background:#fff; color:#222; max-width:820px; margin:16px auto; padding:28px 36px; font-family:Georgia,'Times New Roman',serif; font-size:15px; line-height:1.5;">

<div style="font-family:Arial,sans-serif; font-size:11px; color:#888; text-align:right;">Composition.title &middot; type LOINC 18748-4 &middot; identifier R23-88214 &middot; custodian R0A02</div>
<div style="display:flex; justify-content:space-between; align-items:flex-start; border-bottom:2px solid #333; padding-bottom:8px; margin-bottom:12px;">
  <div>
    <div style="font-size:22px; font-weight:bold;">CT Report</div>
    <div>Manchester Royal Infirmary (R0A02)</div>
  </div>
  <div style="font-family:Arial,sans-serif; font-size:12px; color:#c00; font-weight:bold; border:1px solid #c00; padding:2px 6px;">FICTITIOUS EXAMPLE</div>
</div>

<div style="font-family:Arial,sans-serif; font-size:11px; color:#888;">Composition.subject (Patient) &middot; identifier &middot; date &middot; status &middot; section[order] entry (ServiceRequest)</div>
<table style="width:100%; font-size:14px; margin-bottom:14px; border:none;">
<tr><td style="border:none; padding:2px 8px 2px 0;"><b>Patient</b></td><td style="border:none;">LIVERPOOL, Ned (M)</td><td style="border:none;"><b>NHS Number</b></td><td style="border:none;">973 738 3206</td></tr>
<tr><td style="border:none; padding:2px 8px 2px 0;"><b>Date of birth</b></td><td style="border:none;">18-Jun-1942</td><td style="border:none;"><b>Report number</b></td><td style="border:none;">R23-88214</td></tr>
<tr><td style="border:none; padding:2px 8px 2px 0;"><b>Order number</b></td><td style="border:none;">1583402 (R0A)</td><td style="border:none;"><b>Report status</b></td><td style="border:none;">Final</td></tr>
<tr><td style="border:none; padding:2px 8px 2px 0;"><b>Requested by</b></td><td style="border:none;">Dr Samuel Darwin (GMC C3456789)</td><td style="border:none;"><b>Accession number</b></td><td style="border:none;">CT230816-0417</td></tr>
<tr><td style="border:none; padding:2px 8px 2px 0;"><b>Imaged</b></td><td style="border:none;">16-Aug-2023 11:20</td><td style="border:none;"><b>Authorised</b></td><td style="border:none;">17-Aug-2023 14:30</td></tr>
</table>

<div style="font-family:Arial,sans-serif; font-size:11px; color:#888;">section[order] &middot; LOINC 55115-0 &middot; section.text &middot; entries: ServiceRequest</div>
<p style="margin:2px 0 6px;"><b>Clinical details.</b> Change in bowel habit. Ulcerated caecal mass at colonoscopy 14-Aug-2023, biopsies taken. Stage of disease? Metastases?</p>

<div style="font-family:Arial,sans-serif; font-size:11px; color:#888;">section[history] &middot; LOINC 11329-0 &middot; section.text</div>
<p style="margin:2px 0 6px;"><b>Relevant history.</b> No previous cancer or abdominal surgery recorded on the request.</p>

<div style="font-family:Arial,sans-serif; font-size:11px; color:#888;">section[procedure] &middot; LOINC 55111-9 &middot; section.text</div>
<p style="margin:2px 0 6px;"><b>Examination.</b> CT thorax, abdomen and pelvis with intravenous contrast, 16-Aug-2023. Diagnostic quality. No limitations.</p>

<div style="font-family:Arial,sans-serif; font-size:11px; color:#888;">section[imagingStudy] &middot; LOINC 18726-0 &middot; section.text &middot; entries: ImagingStudy</div>
<p style="margin:2px 0 6px;"><b>Images.</b> CT thorax abdomen pelvis, 16-Aug-2023, accession number CT230816-0417.</p>

<div style="font-family:Arial,sans-serif; font-size:11px; color:#888;">section[comparison] &middot; LOINC 18834-2 &middot; section.text</div>
<p style="margin:2px 0 6px;"><b>Comparison.</b> No earlier cross-sectional imaging available.</p>

<div style="font-family:Arial,sans-serif; font-size:11px; color:#888;">section[findings] &middot; LOINC 59776-5 &middot; section.text &middot; entries: 4 &times; Imaging Finding</div>
<p style="margin:2px 0 6px;"><b>Findings.</b> Primary: circumferential enhancing mass in the caecum, 48 mm in longest diameter, extending into the adjacent fat. No bowel obstruction.</p>
<p style="margin:2px 0 6px;">Lymph nodes: two enlarged ileocolic lymph nodes, the larger 12 mm in short axis.</p>
<p style="margin:2px 0 6px;">Liver: no focal liver lesion.</p>
<p style="margin:2px 0 6px;">Lungs: no pulmonary nodule or pleural effusion.</p>

<div style="font-family:Arial,sans-serif; font-size:11px; color:#888;">section[clinicalStage] &middot; LOINC 75620-5 &middot; section.text &middot; entries: 4 &times; Clinical TNM Observation</div>
<p style="margin:2px 0 4px;"><b>Imaging stage.</b></p>
<table style="width:100%; font-size:14px; margin-bottom:4px;"><tr><td>T category</td><td>T3</td></tr><tr><td>N category</td><td>N1</td></tr><tr><td>M category</td><td>M0</td></tr><tr><td>Stage group</td><td>Stage IIIB</td></tr><tr><td>TNM edition and version</td><td>UICC 8</td></tr></table>
<p style="margin:2px 0 10px; font-size:14px;">Suggested by this imaging. The final pretreatment stage is agreed by the MDT.</p>

<div style="font-family:Arial,sans-serif; font-size:11px; color:#888;">section[impression] &middot; LOINC 19005-8 &middot; section.text &middot; entries: Imaging Finding</div>
<div style="border:1px solid #999; padding:8px 12px; margin:4px 0 12px;"><b>Conclusion.</b> Caecal mass with the appearance of a primary tumour. Suspicious regional lymph nodes. No distant metastases seen. Imaging stage T3 N1 M0 (UICC TNM 8). Histology awaited.</div>

<div style="font-family:Arial,sans-serif; font-size:11px; color:#888;">section[recommendation] &middot; LOINC 18783-1 &middot; section.text</div>
<p style="margin:2px 0 6px;"><b>Recommendation.</b> Discuss at the colorectal MDT with the biopsy result.</p>

<div style="font-family:Arial,sans-serif; font-size:11px; color:#888;">Composition.author, attester (legal) &middot; custodian</div>
<p style="font-size:14px; border-top:1px solid #333; padding-top:4px; margin:4px 0;">Reported and authorised by: Dr Rhys FICTITIOUS (GMC C1357924), Consultant Radiologist &middot; 17-Aug-2023 14:30 &middot; Manchester Royal Infirmary</p>
</div>

**Reading the example**

- The **conclusion** answers the question on the request - stage and metastases.
- **Relevant negatives** (liver and lungs) are structured findings with the value
  *absent*, because the request asked about metastases.
- The **imaging stage** is T3 N1 M0. The MDT agrees the final pretreatment stage with
  the biopsy result.
- The **lymph node** finding has text but no code, to show that a finding can be sent
  before a code is agreed.

**Points to note**

- The profiles are based on core FHIR R4. **To confirm:** whether to move to the HL7
  Europe Imaging Report profiles once they are past ballot.
- HL7 Europe also requires a document category of *Medical-Imaging*, which is not
  included here.
- The NICIP code uses the code system identifier registered in DICOM. **To confirm:**
  the NHS England FHIR URL.

**Open**

- No value sets yet for TNM categories, or for measurement, characteristic and
  suspicion score types.
- Finding presence uses local placeholder codes.

### Examples

- [ImgDocument](Bundle-ImgDocument.html) - the staging CT report as a FHIR Document: the
  [Cancer Imaging Composition](Composition-ImgComposition.html) and
  [Cancer Imaging Diagnostic Report](DiagnosticReport-ImgDiagnosticReport.html), with the
  [request](ServiceRequest-ImgOrder.html), [imaging study](ImagingStudy-ImgStudy.html),
  [caecal mass](Observation-ImgFindingPrimary.html),
  [absent liver metastases](Observation-ImgFindingLiver.html) and
  [stage group](Observation-ImgStageGroup.html). The patient is the same person as the
  [Cancer Pathology Report](StructureDefinition-CancerPathologyComposition.html#examples) example.
