*** Settings ***
Library  C://Users//vaishnavi.middela//workspace//DemoProject//libs//simulator_keywords.py

*** Keywords ***
Open Simulator
     Open Simulator App      de

Verify TC Processed
    TC Should Be Processed

Verify TC Rejected
    TC Should Be Rejected

Close Simulator
    Close Simulator App



