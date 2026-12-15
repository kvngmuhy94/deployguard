
import unittest
import json
import threading

from urllib.request import urlopen
from urllib.error import HTTPError
from http.server import ThreadingHTTPServer
from app.server import DeployGuardHandler


class TestDeployGuard(unittest.TestCase):

    @classmethod
    def setUpClass(cls):
        cls.server = ThreadingHTTPServer(
            ("127.0.0.1", 0),
            DeployGuardHandler
        )

        cls.base_url = (
            f"http://127.0.0.1:{cls.server.server_port}"
        )

        cls.thread = threading.Thread(
            target=cls.server.serve_forever,
            daemon=True
        )
        cls.thread.start()

    @classmethod
    def tearDownClass(cls):
        cls.server.shutdown()
        cls.server.server_close()
        cls.thread.join()

    def test_home(self):
        with urlopen(self.base_url) as response:
            data = json.load(response)
            self.assertEqual(response.status, 200)
            self.assertEqual(data["service"], "DeployGuard")

    def test_health(self):
        with urlopen(self.base_url + "/healthz") as response:
            data = json.load(response)
            self.assertEqual(data["status"], "healthy")

    def test_readiness(self):
        with urlopen(self.base_url + "/readyz") as response:
            data = json.load(response)
            self.assertEqual(data["status"], "ready")

    def test_metrics(self):
        with urlopen(self.base_url + "/metrics") as response:
            data = json.load(response)
            self.assertIn("uptime_seconds", data)

    def test_invalid_endpoint(self):
        with self.assertRaises(HTTPError) as error:
            urlopen(self.base_url + "/invalid")

        with error.exception as response:
            self.assertEqual(response.code, 404)


if __name__ == "__main__":
    unittest.main()
