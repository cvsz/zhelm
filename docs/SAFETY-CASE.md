# Safety Case and Wearable Restrictions

## Top-level claim
ZHelm is an experimental wearable prop, not certified protective equipment. No claim is made that the current design is safe for powered human-worn operation.

## Hazard themes
Restricted vision/hearing/breathing; inability to remove after power/software failure; pinch/entrapment/unexpected movement; battery/wiring/charging heat; electrical fault; poor balance/pressure/thermal comfort; loose/sharp parts; glare.

## Mandatory controls
1. Evaluate passive fit and manual removal before powered motion.
2. Manual release is mechanically independent of software and power.
3. Motor isolation is local and independent of MCU/network/app.
4. Powered movement is developed/tested on an unoccupied fixture first.
5. Sensor disagreement, obstruction, invalid position, timeout, abnormal power, overtemperature, watchdog, or controller fault inhibits motion.
6. No automatic closure while worn.
7. AI, voice, Bluetooth, Wi-Fi, and remote clients cannot override local interlocks.
8. Battery/charging architecture receives qualified review; do not charge while worn.
9. Evaluate visibility, ventilation, hearing, thermal comfort, and removal.
10. Independent mechanical/electrical review and explicit approval precede any powered human-worn trial.

## Stop-use conditions
Stop testing if release is obstructed, parts are damaged, abnormal heat/odor/noise occurs, insulation is compromised, visibility/ventilation is impaired, or any safety control behaves unexpectedly. Never bypass a failed control.

## Evidence
Link each control to procedure, result, reviewer, date, exact revision, and residual risk. Renders, simulations, checklists, and firmware unit tests alone do not prove physical safety.

Residual risk remains NOT VERIFIED until assessed on the assembled revision. Powered human-worn trial remains BLOCKED pending independent review and explicit approval.
