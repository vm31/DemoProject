*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${GROUND_STATION_URL}    http://localhost:8080

*** Keywords ***
Open Ground Station
    Open Browser    ${GROUND_STATION_URL} chrome
    Maximize Browser Window

Send Telecommand
    [Arguments]    ${tc}
    Input Text    id=tcInput    ${tc}
    Click Button    id=sendBtn

Check Telemetry Received
    Wait Until Page Contains Element    id = telemetryStatus 30s
    Element Text Should Be    id = telemetryStatus    OK 




