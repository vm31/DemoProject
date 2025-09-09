from pywinauto.application import Application
import time

app = None
dlg = None

def Open_Simulator_App():
    global app, dlg
    app = Application(backend="uia").start(r"C:\Path\To\Simulator.exe")
    dlg = app.window(title="Simulator Main Window")
    # Wait for ready indicator
    dlg.child_window(title="ReadyIndicator", control_type="Text").wait('exists ready', timeout=20)

def TC_Should_Be_Processed():
    global dlg
    status = dlg.child_window(title="StatusLabel", control_type="Text").window_text()
    if status != "Processed":
        raise AssertionError(f"Expected TC Processed but got {status}")

def TC_Should_Be_Rejected():
    global dlg
    status = dlg.child_window(title="StatusLabel", control_type="Text").window_text()
    if status != "Rejected":
        raise AssertionError(f"Expected TC Rejected but got {status}")

def Close_Simulator_App():
    global app
    if app:
        app.kill()
