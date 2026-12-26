<div class="alert alert-danger" role="alert">
<b>Proof of concept.</b> This implementation guide is a demonstration only. It is
<b>not</b> an authoritative source, is not endorsed by NHS England, the National
Disease Registration Service or HL7, and must not be used for implementation or
clinical purposes. The authoritative sources are the standards each page references -
for example the <a href="https://nhsd-proxy.openprescribing.net/ndrs/data/data-sets/cosd/cosd-pathology-user-guide-v5.0/core---pathology">COSD Pathology User Guide</a>
or <a href="https://standards.nhs.uk/published-standards/palliative-care-coordination-core-content">SCCI1580</a>.
</div>

A logical model of an imaging report on a cancer pathway. It is not a FHIR profile
and is not exchanged as is. Coded items come from
[COSD v10 Core - Imaging](https://digital.nhs.uk/ndrs/data/data-sets/cosd/cosd-user-guide-v10/core---imaging)
and are labelled with their `CR` codes. Report sections follow Royal College of
Radiologists guidance. The **Mappings** tab gives COSD, HL7 v2 and HL7 Europe
Imaging mappings; the last two are indicative.

### Entity relationship diagram

```mermaid
erDiagram
    IMAGING_REPORT ||--o| REQUEST : "answers"
    IMAGING_REPORT ||--|| REPORTED_BY : "reported by"
    IMAGING_REPORT ||--|{ EXAMINATION : "reports on"
    IMAGING_REPORT ||--o{ COMPARISON : "compares with"
    IMAGING_REPORT ||--o{ FINDING : "describes"
    IMAGING_REPORT ||--o| CLINICAL_STAGE : "stages"
    FINDING ||--o{ MEASUREMENT : "measured by"
    FINDING ||--o{ CHARACTERISTIC : "appears as"
    FINDING ||--o{ SUSPICION_SCORE : "scored by"

    IMAGING_REPORT {
        Identifier reportIdentifier
        code reportStatus
        dateTime authorisedDateTime
        string reportText "CR0160"
        code imagingOutcome "CR6780"
        boolean failsafeAlert
        string aiGeneratedContent
        string conclusion
        string recommendation
    }
    REQUEST {
        Identifier orderIdentifier
        Identifier requester
        Identifier organisation
        string clinicalDetails
        string clinicalQuestion
    }
    REPORTED_BY {
        Reporter primaryReporter
        Reporter secondaryReporter
        Identifier organisation
    }
    EXAMINATION {
        Identifier accessionNumber
        Identifier studyInstanceUid
        Identifier imagingSite "CR0310"
        dateTime imagingDate "CR0320"
        code code "CR1610 / CR3110"
        code modality "CR0330"
        code anatomicalSite "CR0340"
        code anatomicalSide "CR3000"
        string technique
        string limitations
    }
    COMPARISON {
        Identifier study
        date date
        string description
    }
    FINDING {
        Identifier identifier
        Identifier accessionNumber
        code code "SNOMED CT preferred"
        code presence
        string description
        code bodySite
        code laterality
        code change
        boolean incidental
    }
    CLINICAL_STAGE {
        code codingEdition "CR6980"
        string version "CR2070"
        code t
        code n
        code m
        code stageGrouping
        code neoadjuvantTherapy
    }
    MEASUREMENT {
        code type
        Quantity value
    }
    CHARACTERISTIC {
        code type
        code value
    }
    SUSPICION_SCORE {
        code scoringSystem
        code score
    }
```

### Clinical stage

`clinicalStage` is the stage suggested by this imaging (cTNM). The MDT agrees the
final pretreatment stage from all the evidence, and that is what COSD records in
[Core - Staging](https://digital.nhs.uk/ndrs/data/data-sets/cosd/cosd-user-guide-v10/core---staging)
(CR0520, CR0540, CR0560, CR0580). The two can differ, so do not copy the imaging
stage into the COSD items without MDT agreement.

### Open

- **Patient** is not in the model, as in the Pathology Report model.
- **TNM categories** have no value sets, as in the Pathology Report model.
- **Measurement types, characteristics and suspicion scores** have no value sets yet.
- **Presence and change** use local placeholder codes.
- **Finding codes** use the broad SNOMED CT clinical findings value set. The RCR 2025 standards do not name a terminology.
- **COSD version** - a COSD approval is listed for May 2025. Confirm v10 is still current.
