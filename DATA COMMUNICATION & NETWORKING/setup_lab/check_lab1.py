"""Check Wireshark's loopback interface and optionally capture a local practice request."""

import argparse
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile
import threading
import time

from serve_lab1 import HOST, PAGE, practice_server


LOOPBACK_DEVICES = {"lo", "lo0", r"\device\npf_loopback"}
PCAP_HEADER_SIZE = 24


def run_tool(*command):
    result = subprocess.run(command, capture_output=True, text=True, errors="replace", timeout=10)
    if result.returncode:
        detail = result.stderr.strip() or result.stdout.strip()
        raise RuntimeError(f"{Path(command[0]).name} returned {result.returncode}. {detail}")
    return result.stdout


def find_loopback(dumpcap):
    for line in run_tool(dumpcap, "-D").splitlines():
        match = re.match(r"^\s*\d+\.\s+(\S+)", line)
        if match and match[1].casefold() in LOOPBACK_DEVICES:
            interface = match[1]
            run_tool(dumpcap, "-i", interface, "-L")
            return interface, line.strip()
    raise RuntimeError("Wireshark did not list a loopback adapter. Check Npcap, ChmodBPF, or Linux capture permissions.")


def check_request(dumpcap, interface, curl, port, capture):
    capture_filter = f"host {HOST} and tcp port {port}"
    command = [dumpcap, "-i", interface, "-f", capture_filter, "-p", "-q",
               "-a", "duration:4", "-F", "pcap", "-w", str(capture)]
    with subprocess.Popen(command, stdout=subprocess.DEVNULL, stderr=subprocess.PIPE,
                          text=True, errors="replace") as recorder:
        try:
            deadline = time.monotonic() + 5
            while not capture.is_file() and recorder.poll() is None and time.monotonic() < deadline:
                time.sleep(0.05)
            if recorder.poll() is not None:
                _, detail = recorder.communicate()
                raise RuntimeError(f"Loopback capture stopped before the test request. {detail.strip()}")
            if not capture.is_file():
                raise RuntimeError("Wireshark did not start the temporary loopback capture.")

            response = run_tool(curl, "--noproxy", "*", "--http1.1", "--fail", "--silent",
                                "--show-error", "--max-time", "3", f"http://{HOST}:{port}/")
            if response != PAGE.decode("ascii"):
                raise RuntimeError("The HTTP request did not return the practice page.")

            _, detail = recorder.communicate(timeout=8)
            if recorder.returncode:
                raise RuntimeError(f"Loopback capture failed. {detail.strip()}")
        finally:
            if recorder.poll() is None:
                recorder.kill()

    if capture.stat().st_size <= PCAP_HEADER_SIZE:
        raise RuntimeError("The practice page responded, but Wireshark recorded no packets on loopback.")


def smoke_test(dumpcap, interface, curl):
    with tempfile.TemporaryDirectory(prefix="dcn-lab1-") as directory, practice_server(0) as server:
        worker = threading.Thread(target=server.serve_forever, kwargs={"poll_interval": 0.05}, daemon=True)
        worker.start()
        try:
            check_request(dumpcap, interface, curl, server.server_port, Path(directory) / "loopback.pcap")
        finally:
            server.shutdown()
            worker.join()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dumpcap", required=True, help="path to the Wireshark capture utility")
    parser.add_argument("--smoke", action="store_true", help="capture a temporary HTTP request to 127.0.0.1")
    args = parser.parse_args()
    curl = shutil.which("curl.exe" if sys.platform == "win32" else "curl")
    if not curl:
        parser.exit(1, "curl is missing. Install it and reopen your terminal. See setup_lab/README.md.\n")

    try:
        run_tool(curl, "--version")
        interface, label = find_loopback(args.dumpcap)
        print(f"Loopback interface: {label}")
        if args.smoke:
            smoke_test(args.dumpcap, interface, curl)
            print("Lab 1 smoke test passed. The practice page responded and Wireshark recorded packets.")
        else:
            print("Lab 1 prerequisites passed. Run the launcher with --smoke to verify a live capture.")
    except (OSError, RuntimeError, subprocess.TimeoutExpired) as error:
        parser.exit(1, f"Lab 1 check failed: {error}\nSee setup_lab/README.md for platform instructions.\n")


if __name__ == "__main__":
    main()
