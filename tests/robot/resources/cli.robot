*** Settings ***
Library    Process
Library    Python    libs.tc_helper

*** Keywords ***
Tamper Telecommand
    [Arguments]    ${valid_tc_file}=valid_tc.json    ${output_file}=invalid_tc.json
    ${valid_tc}=    Evaluate    json.loads(open(r'${valid_tc_file}').read())    json
    ${invalid_tc}=    Create Invalid Tc    ${valid_tc}
    Save Tc To File    ${invalid_tc}    ${output_file}

Send Tampered Telecommand
    [Arguments]    ${tc_file}=invalid_tc.json
    ${result}=    Run Process    bash    -c    ./scripts/send_tc.sh ${tc_file}
    Should Contain    ${result.stdout}    Sent
