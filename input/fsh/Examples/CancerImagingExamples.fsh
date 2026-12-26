// Fictitious example: Ned LIVERPOOL's staging CT (R23-88214), after the caecal biopsy in
// CancerPathologyExamples.fsh and before its histology was reported, as a Cancer Imaging
// Report FHIR Document. The patient is the Palliative Care Record example patient (EolPatient).

RuleSet: ImagingResult
* status = #final
* subject = Reference(EolPatient)
* effectiveDateTime = "2023-08-16T11:20:00+00:00"
* issued = "2023-08-17T14:30:00+00:00"
* performer = Reference(ImgRadiologist)
* derivedFrom = Reference(ImgStudy)

RuleSet: ClinicalTNM
* method = COSDTNMCodingEditionCS#1 "UICC (Union for International Cancer Control)"
* method.text = "UICC TNM version 8"

Instance:   ImgSite
InstanceOf: Organization
Title:      "Manchester Royal Infirmary"
Description: "Example imaging site (CR0310)."
Usage:      #example
* identifier.system = "https://fhir.nhs.uk/Id/ods-organization-code"
* identifier.value = "R0A02"
* name = "MANCHESTER ROYAL INFIRMARY"

Instance:   ImgRadiologist
InstanceOf: Practitioner
Title:      "Dr Rhys FICTITIOUS - Consultant Radiologist"
Description: "Fictitious reporting radiologist."
Usage:      #example
* identifier.system = "https://fhir.hl7.org.uk/Id/gmc-number"
* identifier.value = "C1357924"
* name.family = "FICTITIOUS"
* name.given = "Rhys"
* name.prefix = "Dr"

Instance:   ImgRequester
InstanceOf: Practitioner
Title:      "Dr Samuel DARWIN - requesting consultant"
Description: "Fictitious requester, the same as on the histopathology order."
Usage:      #example
* identifier.system = "https://fhir.hl7.org.uk/Id/gmc-number"
* identifier.value = "C3456789"
* name.family = "DARWIN"
* name.given = "Samuel"
* name.prefix = "Dr"

Instance:   ImgOrder
InstanceOf: ServiceRequest
Title:      "Staging CT request"
Description: "Fictitious example imaging request."
Usage:      #example
* identifier.system = "https://fhir.nhs.uk/Id/R0A/order"
* identifier.value = "1583402"
* status = #completed
* intent = #order
* priority = #urgent
* code.text = "CT thorax abdomen pelvis with contrast"
* subject = Reference(EolPatient)
* authoredOn = "2023-08-14T11:30:00+00:00"
* requester = Reference(ImgRequester)
* reasonCode.text = "Change in bowel habit. Ulcerated caecal mass at colonoscopy 14-Aug-2023, biopsies taken. Stage of disease? Metastases?"

Instance:   ImgStudy
InstanceOf: ImagingStudy
Title:      "CT thorax abdomen pelvis"
Description: "Fictitious example DICOM study."
Usage:      #example
* identifier[+].system = "urn:dicom:uid"
* identifier[=].value = "urn:oid:2.25.147607489642833010445290640289437288875"
* identifier[+].type = http://terminology.hl7.org/CodeSystem/v2-0203#ACSN
* identifier[=].system = "https://fhir.nhs.uk/Id/R0A/accession"
* identifier[=].value = "CT230816-0417"
* status = #available
* modality = http://dicom.nema.org/resources/ontology/DCM#CT
* subject = Reference(EolPatient)
* started = "2023-08-16T11:20:00+00:00"
* basedOn = Reference(ImgOrder)
* description = "CT thorax abdomen pelvis with contrast"

Instance:   ImgFindingPrimary
InstanceOf: ImagingFinding
Title:      "Caecal mass - present"
Description: "Fictitious example finding with a measurement."
Usage:      #example
* insert ImagingResult
* code = http://snomed.info/sct#363350007 "Malignant neoplasm of caecum"
* code.text = "Caecal mass, appearance of a primary tumour"
* valueCodeableConcept = ImagingFindingPresenceCS#present "Present"
* bodySite = http://snomed.info/sct#32713005 "Caecum structure"
* note.text = "Circumferential enhancing mass in the caecum, 48 mm in longest diameter, extending into the adjacent fat."
* component.code = http://loinc.org#33728-7 "Size.maximum dimension in Tumor"
* component.valueQuantity = 48 'mm' "mm"

Instance:   ImgFindingNodes
InstanceOf: ImagingFinding
Title:      "Regional lymph nodes - present"
Description: "Fictitious example finding, text only as no code has been agreed."
Usage:      #example
* insert ImagingResult
* code.text = "Enlarged ileocolic lymph nodes, suspicious for regional nodal disease"
* valueCodeableConcept = ImagingFindingPresenceCS#present "Present"
* note.text = "Two enlarged ileocolic lymph nodes, the larger 12 mm in short axis."
* component.code.text = "Short axis of the largest node"
* component.valueQuantity = 12 'mm' "mm"

Instance:   ImgFindingLiver
InstanceOf: ImagingFinding
Title:      "Liver metastases - absent"
Description: "Fictitious example of a relevant negative."
Usage:      #example
* insert ImagingResult
* code = http://snomed.info/sct#94381002 "Metastatic malignant neoplasm to liver"
* code.text = "Liver metastases"
* valueCodeableConcept = ImagingFindingPresenceCS#absent "Absent"
* note.text = "No focal liver lesion."

Instance:   ImgFindingLung
InstanceOf: ImagingFinding
Title:      "Lung metastases - absent"
Description: "Fictitious example of a relevant negative."
Usage:      #example
* insert ImagingResult
* code = http://snomed.info/sct#94391008
* code.text = "Lung metastases"
* valueCodeableConcept = ImagingFindingPresenceCS#absent "Absent"
* note.text = "No pulmonary nodule or pleural effusion."

Instance:   ImgStageT
InstanceOf: ClinicalTNMObservation
Title:      "Clinical stage - T3"
Description: "Fictitious example clinical TNM result."
Usage:      #example
* insert ImagingResult
* insert ClinicalTNM
* code = http://loinc.org#21905-5 "Primary tumor.clinical [Class] Cancer"
* valueCodeableConcept.text = "T3"

Instance:   ImgStageN
InstanceOf: ClinicalTNMObservation
Title:      "Clinical stage - N1"
Description: "Fictitious example clinical TNM result."
Usage:      #example
* insert ImagingResult
* insert ClinicalTNM
* code = http://loinc.org#21906-3 "Regional lymph nodes.clinical [Class] Cancer"
* valueCodeableConcept.text = "N1"

Instance:   ImgStageM
InstanceOf: ClinicalTNMObservation
Title:      "Clinical stage - M0"
Description: "Fictitious example clinical TNM result."
Usage:      #example
* insert ImagingResult
* insert ClinicalTNM
* code = http://loinc.org#21907-1 "Distant metastases.clinical [Class] Cancer"
* valueCodeableConcept.text = "M0"

Instance:   ImgStageGroup
InstanceOf: ClinicalTNMObservation
Title:      "Clinical stage - Stage IIIB"
Description: "Fictitious example clinical TNM result."
Usage:      #example
* insert ImagingResult
* insert ClinicalTNM
* code = http://loinc.org#21908-9 "Stage group.clinical Cancer"
* valueCodeableConcept.text = "Stage IIIB"
* hasMember[+] = Reference(ImgStageT)
* hasMember[+] = Reference(ImgStageN)
* hasMember[+] = Reference(ImgStageM)

Instance:   ImgDiagnosticReport
InstanceOf: CancerImagingDiagnosticReport
Title:      "CT report R23-88214"
Description: "Fictitious example Cancer Imaging Diagnostic Report - the workflow view of the same report as the Composition."
Usage:      #example
* extension.url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-DiagnosticReport.composition"
* extension.valueReference = Reference(ImgComposition)
* identifier.system = "https://fhir.nhs.uk/Id/R0A/report"
* identifier.value = "R23-88214"
* basedOn = Reference(ImgOrder)
* status = #final
* category = COSDCancerImagingModalityCS#C02X "CT Scan"
* code.coding.system = "urn:oid:2.16.840.1.113883.2.1.3.2.4.21"
* code.coding.code = #CCHAPC
* code.text = "CT thorax abdomen pelvis with contrast"
* subject = Reference(EolPatient)
* effectiveDateTime = "2023-08-16T11:20:00+00:00"
* issued = "2023-08-17T14:30:00+00:00"
* performer = Reference(ImgSite)
* resultsInterpreter = Reference(ImgRadiologist)
* result[+] = Reference(ImgFindingPrimary)
* result[+] = Reference(ImgFindingNodes)
* result[+] = Reference(ImgFindingLiver)
* result[+] = Reference(ImgFindingLung)
* result[+] = Reference(ImgStageGroup)
* result[+] = Reference(ImgStageT)
* result[+] = Reference(ImgStageN)
* result[+] = Reference(ImgStageM)
* imagingStudy = Reference(ImgStudy)
* conclusion = "Caecal mass with the appearance of a primary tumour. Suspicious regional lymph nodes. No distant metastases seen. Imaging stage T3 N1 M0 (UICC TNM 8). Histology awaited."
* conclusionCode = COSDImagingOutcomeCS#01 "Abnormal"

Instance:   ImgComposition
InstanceOf: CancerImagingComposition
Title:      "CT report R23-88214 - Composition"
Description: "Fictitious example Cancer Imaging Composition."
Usage:      #example
* identifier.system = "https://fhir.nhs.uk/Id/R0A/report"
* identifier.value = "R23-88214"
* status = #final
* type = http://loinc.org#18748-4 "Diagnostic imaging study"
* category = http://loinc.org#85430-7
* subject = Reference(EolPatient)
* date = "2023-08-17T14:30:00+00:00"
* author = Reference(ImgRadiologist)
* title = "CT Report"
* attester.mode = #legal
* attester.time = "2023-08-17T14:30:00+00:00"
* attester.party = Reference(ImgRadiologist)
* custodian = Reference(ImgSite)
* section[order].title = "Clinical details"
* section[order].code = http://loinc.org#55115-0 "Requested imaging studies information Document"
* section[order].text.status = #generated
* section[order].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Change in bowel habit. Ulcerated caecal mass at colonoscopy 14-Aug-2023, biopsies taken. Stage of disease? Metastases?</p></div>"
* section[order].entry[+] = Reference(ImgOrder)
* section[history].title = "Relevant history"
* section[history].code = http://loinc.org#11329-0 "History general Narrative - Reported"
* section[history].text.status = #generated
* section[history].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>No previous cancer or abdominal surgery recorded on the request.</p></div>"
* section[procedure].title = "Examination"
* section[procedure].code = http://loinc.org#55111-9 "Current imaging procedure descriptions Document"
* section[procedure].text.status = #generated
* section[procedure].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>CT thorax, abdomen and pelvis with intravenous contrast, 16-Aug-2023. Diagnostic quality. No limitations.</p></div>"
* section[imagingStudy].title = "Images"
* section[imagingStudy].code = http://loinc.org#18726-0 "Radiology studies (set)"
* section[imagingStudy].text.status = #generated
* section[imagingStudy].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>CT thorax abdomen pelvis, 16-Aug-2023, accession number CT230816-0417.</p></div>"
* section[imagingStudy].entry[+] = Reference(ImgStudy)
* section[comparison].title = "Comparison"
* section[comparison].code = http://loinc.org#18834-2 "Radiology Comparison study (narrative)"
* section[comparison].text.status = #generated
* section[comparison].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>No earlier cross-sectional imaging available.</p></div>"
* section[findings].title = "Findings"
* section[findings].code = http://loinc.org#59776-5 "Procedure findings Narrative"
* section[findings].text.status = #generated
* section[findings].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Primary: circumferential enhancing mass in the caecum, 48 mm in longest diameter, extending into the adjacent fat. No bowel obstruction.</p><p>Lymph nodes: two enlarged ileocolic lymph nodes, the larger 12 mm in short axis.</p><p>Liver: no focal liver lesion.</p><p>Lungs: no pulmonary nodule or pleural effusion.</p></div>"
* section[findings].entry[+] = Reference(ImgFindingPrimary)
* section[findings].entry[+] = Reference(ImgFindingNodes)
* section[findings].entry[+] = Reference(ImgFindingLiver)
* section[findings].entry[+] = Reference(ImgFindingLung)
* section[clinicalStage].title = "Imaging stage"
* section[clinicalStage].code = http://loinc.org#75620-5 "TNM clinical staging before treatment panel Cancer"
* section[clinicalStage].text.status = #generated
* section[clinicalStage].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><table><tr><td>T category</td><td>T3</td></tr><tr><td>N category</td><td>N1</td></tr><tr><td>M category</td><td>M0</td></tr><tr><td>Stage group</td><td>Stage IIIB</td></tr><tr><td>TNM edition and version</td><td>UICC 8</td></tr></table><p>Suggested by this imaging. The final pretreatment stage is agreed by the MDT.</p></div>"
* section[clinicalStage].entry[+] = Reference(ImgStageGroup)
* section[clinicalStage].entry[+] = Reference(ImgStageT)
* section[clinicalStage].entry[+] = Reference(ImgStageN)
* section[clinicalStage].entry[+] = Reference(ImgStageM)
* section[impression].title = "Conclusion"
* section[impression].code = http://loinc.org#19005-8 "Radiology Imaging study [Impression] (narrative)"
* section[impression].text.status = #generated
* section[impression].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Caecal mass with the appearance of a primary tumour. Suspicious regional lymph nodes. No distant metastases seen. Imaging stage T3 N1 M0 (UICC TNM 8). Histology awaited.</p></div>"
* section[impression].entry[+] = Reference(ImgFindingPrimary)
* section[recommendation].title = "Recommendation"
* section[recommendation].code = http://loinc.org#18783-1 "Radiology Study recommendation (narrative)"
* section[recommendation].text.status = #generated
* section[recommendation].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Discuss at the colorectal MDT with the biopsy result.</p></div>"

Instance:   ImgDocument
InstanceOf: Bundle
Title:      "CT report R23-88214 - FHIR Document"
Description: "Fictitious example Cancer Imaging Report as a FHIR Document (Bundle of type document)."
Usage:      #example
* identifier.system = "https://fhir.nhs.uk/Id/R0A/document"
* identifier.value = "R23-88214"
* type = #document
* timestamp = "2023-08-17T14:35:00+00:00"
* entry[+].fullUrl = "https://fhir.acme.example.org/CancerPathologyReport/Composition/ImgComposition"
* entry[=].resource = ImgComposition
* entry[+].fullUrl = "https://fhir.acme.example.org/CancerPathologyReport/DiagnosticReport/ImgDiagnosticReport"
* entry[=].resource = ImgDiagnosticReport
* entry[+].fullUrl = "https://fhir.acme.example.org/CancerPathologyReport/Patient/EolPatient"
* entry[=].resource = EolPatient
* entry[+].fullUrl = "https://fhir.acme.example.org/CancerPathologyReport/Organization/EolGPPractice"
* entry[=].resource = EolGPPractice
* entry[+].fullUrl = "https://fhir.acme.example.org/CancerPathologyReport/Practitioner/ImgRadiologist"
* entry[=].resource = ImgRadiologist
* entry[+].fullUrl = "https://fhir.acme.example.org/CancerPathologyReport/Practitioner/ImgRequester"
* entry[=].resource = ImgRequester
* entry[+].fullUrl = "https://fhir.acme.example.org/CancerPathologyReport/Organization/ImgSite"
* entry[=].resource = ImgSite
* entry[+].fullUrl = "https://fhir.acme.example.org/CancerPathologyReport/ServiceRequest/ImgOrder"
* entry[=].resource = ImgOrder
* entry[+].fullUrl = "https://fhir.acme.example.org/CancerPathologyReport/ImagingStudy/ImgStudy"
* entry[=].resource = ImgStudy
* entry[+].fullUrl = "https://fhir.acme.example.org/CancerPathologyReport/Observation/ImgFindingPrimary"
* entry[=].resource = ImgFindingPrimary
* entry[+].fullUrl = "https://fhir.acme.example.org/CancerPathologyReport/Observation/ImgFindingNodes"
* entry[=].resource = ImgFindingNodes
* entry[+].fullUrl = "https://fhir.acme.example.org/CancerPathologyReport/Observation/ImgFindingLiver"
* entry[=].resource = ImgFindingLiver
* entry[+].fullUrl = "https://fhir.acme.example.org/CancerPathologyReport/Observation/ImgFindingLung"
* entry[=].resource = ImgFindingLung
* entry[+].fullUrl = "https://fhir.acme.example.org/CancerPathologyReport/Observation/ImgStageGroup"
* entry[=].resource = ImgStageGroup
* entry[+].fullUrl = "https://fhir.acme.example.org/CancerPathologyReport/Observation/ImgStageT"
* entry[=].resource = ImgStageT
* entry[+].fullUrl = "https://fhir.acme.example.org/CancerPathologyReport/Observation/ImgStageN"
* entry[=].resource = ImgStageN
* entry[+].fullUrl = "https://fhir.acme.example.org/CancerPathologyReport/Observation/ImgStageM"
* entry[=].resource = ImgStageM
