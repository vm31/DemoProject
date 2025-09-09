# DemoProject

Project Description:

It is communication application

Ground station: Operator does some operations in order to resolve or do some changes in Satellite. TC command from ground station to Satellite

Space : Satellite simulator : Receives the TC from ground station and does some action based on TC and send back TM to ground station

Root Certification Authority (RCA) : securing the TC and send to satellite simulator.Securing the TM and send to ground station

Integration test workflow is a full end-to-end chain:

1. Ground Station UI (browser) → operator enters/initiates TC.
2. Root CA validation → secures TC messages (signatures, cert validation).
3. Simulator desktop app (satellite) → receives TC.
4. Simulator processing → executes command, changes state, triggers response.
5. Simulator sends telemetry → back to Ground Station UI for operator monitoring.

Steps to start with :

1.  # create project and open ide
    mkdir demoproject && cd demoproject
    code . # or open in your IDE
2.  # Create python environment and activate it
    python -m venv .venv
    windows (powershell)
    .\.venv\Scripts\Activate.ps1
3.  # Install core package
    pip install --upgrade pip
    pip install robotframework robotframework-seleniumlibrary robotframework-requests selenium requests paramiko pytest flask
4.  # Create repository layout
    demoProject/
    ├─ .venv/
    ├─ libs/
    │ └─ SimulatorLib.py
    ├─ simulator/
    │ └─ app.py
    ├─ tests/
    │ ├─ robot/
    │ │ └─ e2e.robot
    │ └─ python/
    │ └─ test_simulatorlib.py
    ├─ docker-compose.yml
    ├─ requirements.txt
    └─ README.md
5.  # Think Python Robot library - libs/SimulatorLib.py
    Note: Place this under libs/. Robot imports python classes by module name (no package required).
6.  # Robot test file - tests/robot/e2e.robot
    Note:Place this under libs/. Robot imports python classes by module name (no package required).

# Run Test cases from terminal :

    activate python environment -> .\.venv\Scripts\Activate.ps1
    run in quite mode - Minimal output: dots, F for fail, plus summary
    pytest -q
    run in verbos -Detailed info about each test, names and results
    pytest -v tests/python/test_simulatorlib.py
    -----------------------------------------

install dependencies
pip install robotframework-appiumlibrary
