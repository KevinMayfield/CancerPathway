// Local codes for structured imaging findings. Placeholders until a SNOMED CT value set is agreed.

CodeSystem:     ImagingFindingPresenceCS
Id:             imaging-finding-presence
Title:          "Imaging Finding Presence Code System"
Description:    "Proof of concept - not an authoritative source. Whether the finding was seen. Local codes, not a national code list."
* ^status = #draft
* ^experimental = true
* ^caseSensitive = true
* ^content = #complete
* #present "Present"
* #absent "Absent"
* #indeterminate "Indeterminate"

ValueSet:       ImagingFindingPresence
Id:             imaging-finding-presence
Title:          "Imaging Finding Presence"
Description:    "Proof of concept - not an authoritative source. Whether the finding was seen. Local codes, not a national code list."
* insert COSDValueSet
* include codes from system ImagingFindingPresenceCS

CodeSystem:     ImagingFindingChangeCS
Id:             imaging-finding-change
Title:          "Imaging Finding Change Code System"
Description:    "Proof of concept - not an authoritative source. Change in the finding since earlier imaging. Local codes, not a national code list."
* ^status = #draft
* ^experimental = true
* ^caseSensitive = true
* ^content = #complete
* #new "New"
* #increased "Increased"
* #stable "Stable"
* #decreased "Decreased"
* #resolved "Resolved"

ValueSet:       ImagingFindingChange
Id:             imaging-finding-change
Title:          "Imaging Finding Change"
Description:    "Proof of concept - not an authoritative source. Change in the finding since earlier imaging. Local codes, not a national code list."
* insert COSDValueSet
* include codes from system ImagingFindingChangeCS
