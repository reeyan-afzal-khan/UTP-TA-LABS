"""Serve a fixed practice page on this computer for the Wireshark lab."""

import argparse
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer


HOST = "127.0.0.1"
PORT = 8000
PAGE = b"<!doctype html><title>Networking Lab 1</title><h1>Loopback request received</h1>\n"


class PracticePage(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"

    def do_GET(self):
        if self.path != "/":
            self.send_error(404)
            return
        self.send_response(200)
        self.send_header("Content-Type", "text/html; charset=utf-8")
        self.send_header("Content-Length", str(len(PAGE)))
        self.end_headers()
        self.wfile.write(PAGE)

    def log_message(self, *args):
        pass


def practice_server(port):
    return ThreadingHTTPServer((HOST, port), PracticePage)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--port", type=int, default=PORT, help=f"local HTTP port (default: {PORT})")
    args = parser.parse_args()
    if not 1 <= args.port <= 65535:
        parser.error("--port must be between 1 and 65535")

    try:
        with practice_server(args.port) as server:
            print(f"Open http://{HOST}:{args.port}/ in the other terminal. Press Ctrl+C to stop.", flush=True)
            server.serve_forever()
    except KeyboardInterrupt:
        return
    except OSError as error:
        parser.exit(1, f"Could not start the practice page on port {args.port}: {error}\n")


if __name__ == "__main__":
    main()
