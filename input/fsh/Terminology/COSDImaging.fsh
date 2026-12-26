// COSD (v10) Core - Imaging national codes.
// Codes and descriptions from the COSD User Guide v10 (National Disease Registration Service).

RuleSet: COSDImagingCodeSystem(item)
* ^status = #draft
* ^experimental = true
* ^caseSensitive = true
* ^content = #complete
* ^copyright = "Codes from the Cancer Outcomes and Services Data Set (COSD), National Disease Registration Service, NHS England. COSD data item {item}."

// Imaging Outcome (CR6780)

CodeSystem:     COSDImagingOutcomeCS
Id:             cosd-imaging-outcome
Title:          "COSD Imaging Outcome Code System"
Description:    "Proof of concept - not an authoritative source. COSD Imaging Outcome (CR6780)."
* insert COSDImagingCodeSystem(CR6780)
* #01 "Abnormal"
* #02 "Normal"
* #03 "Benign"
* #04 "Non-Diagnostic"
* #05 "Inadequate"
* #09 "Not Known"

ValueSet:       COSDImagingOutcome
Id:             cosd-imaging-outcome
Title:          "COSD Imaging Outcome"
Description:    "Proof of concept - not an authoritative source. COSD Imaging Outcome (CR6780)."
* insert COSDValueSet
* include codes from system COSDImagingOutcomeCS

// Cancer Imaging Modality (CR0330)

CodeSystem:     COSDCancerImagingModalityCS
Id:             cosd-cancer-imaging-modality
Title:          "COSD Cancer Imaging Modality Code System"
Description:    "Proof of concept - not an authoritative source. COSD Cancer Imaging Modality (CR0330)."
* insert COSDImagingCodeSystem(CR0330)
* #C01X "Standard radiography"
* #C01M "Mammogram"
* #C02X "CT Scan"
* #C02C "Virtual colonoscopy"
* #C03X "MRI Scan"
* #C04X "PET Scan"
* #C05X "Ultrasound Scan"
* #C06X "Nuclear Medicine imaging"
* #C08A "Angiography"
* #C08B "Barium"
* #C08U "Urography (IV and retrograde)"
* #C09X "Intervention radiography"
* #CXXX "Other"

ValueSet:       COSDCancerImagingModality
Id:             cosd-cancer-imaging-modality
Title:          "COSD Cancer Imaging Modality"
Description:    "Proof of concept - not an authoritative source. COSD Cancer Imaging Modality (CR0330)."
* insert COSDValueSet
* include codes from system COSDCancerImagingModalityCS

// Anatomical Side (Imaging) (CR3000)

CodeSystem:     COSDImagingAnatomicalSideCS
Id:             cosd-imaging-anatomical-side
Title:          "COSD Anatomical Side (Imaging) Code System"
Description:    "Proof of concept - not an authoritative source. COSD Anatomical Side (Imaging) (CR3000)."
* insert COSDImagingCodeSystem(CR3000)
* #L "Left"
* #R "Right"
* #M "Midline"
* #B "Bilateral"
* #8 "Not applicable"
* #9 "Not Known"

ValueSet:       COSDImagingAnatomicalSide
Id:             cosd-imaging-anatomical-side
Title:          "COSD Anatomical Side (Imaging)"
Description:    "Proof of concept - not an authoritative source. COSD Anatomical Side (Imaging) (CR3000)."
* insert COSDValueSet
* include codes from system COSDImagingAnatomicalSideCS
