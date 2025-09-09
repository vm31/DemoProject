import json
import copy

def create_invalid_tc(valid_tc):
    """
    create a tampered telecommand by modifying command or signature
    """
    tampered_tc = copy.deepcopy(valid_tc)
    if "command" in tampered_tc:
        tampered_tc["command"] = "INVALID_COMMAND"
    if "signature" in tampered_tc:
        tampered_tc["signature"] ="BAD_SIGNATURE"
    return tampered_tc

def save_tc_to_file(tc, filename="invalid_tc.json"):
    """
    save dictionary as JSON file
    """
    with open (filename,"w") as f:
        json.dump(tc,f,indent=2)
        

