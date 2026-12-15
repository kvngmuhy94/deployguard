
import json
import os
import time
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

START_TIME = time.monotonic()
VERSION = os.getenv("APP_VERSION", "1.0.0")


class DeployGuardHandler(BaseHTTPRequestHandler):

    def do_GET(self):

        if self.path == "/":
            self.send_json(200, {
                "service": "DeployGuard",
                "version": VERSION,
                "status": "running"
            })

        elif self.path == "/healthz":
            self.send_json(200, {
                "status": "healthy"
            })

        elif self.path == "/readyz":
            self.send_json(200, {
                "status": "ready"
            })

        elif self.path == "/metrics":
            self.send_json(200, {
                "uptime_seconds": round(
                    time.monotonic() - START_TIME, 2
                )
            })

        else:
            self.send_json(404, {
                "error": "Endpoint not found"
            })

    def send_json(self, status_code, data):
        body = json.dumps(data).encode()

        self.send_response(status_code)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)


if __name__ == "__main__":
    port = int(os.getenv("PORT", "8080"))

    server = ThreadingHTTPServer(
        ("0.0.0.0", port),
        DeployGuardHandler
    )

    print(f"DeployGuard running on port {port}")

    server.serve_forever()
