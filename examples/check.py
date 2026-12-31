"""Exercise the extracted desktop engine without a window, account or network."""
import json
from pathlib import Path
import subprocess
import sys
import tempfile

BASE = Path(__file__).resolve().parents[1] / "buddy"


def main():
    import tkinter
    import numpy
    import regex
    from PIL import Image

    with tempfile.TemporaryDirectory(prefix="buddy-test-") as folder:
        output = Path(folder) / "check.png"
        response = subprocess.run(
            [sys.executable, "-E", "-s", "-B", "aurora_little_buddy.py",
             "--live-ink", "--headless", "--frame", str(output)],
            cwd=BASE, input=(BASE / "assets/little_buddy/flow-lab.jsonl").read_bytes(),
            stdout=subprocess.PIPE, timeout=40, check=True)
        info = json.loads(response.stdout)
        if (info["accepted"] != 3 or info["duplicates"] != 1 or info["projected"]
                or info["recording"] or not info["frame_saved"]
                or [item["style"] for item in info["flows"]] != ["stream", "particles", "wave"]):
            raise RuntimeError("The local flow test returned an unexpected receipt.")
        with Image.open(output) as frame:
            if frame.size != (1280, 720) or frame.mode != "RGBA" or not frame.getbbox():
                raise RuntimeError("The local renderer did not draw the expected transparent frame.")
    print("Passed. Three effects accepted, one duplicate ignored, transparent frame checked.")


if __name__ == "__main__":
    main()
