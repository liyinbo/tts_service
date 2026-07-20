from http.server import BaseHTTPRequestHandler, HTTPServer


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        responses = {
            "/health": b'{"status":"ok"}',
            "/v1/models": b'{"data":[{"id":"mock-tts"}]}',
            "/v1/audio/voices": b'{"voices":[],"uploaded_voices":[]}',
        }
        body = responses.get(self.path)
        if body is None:
            self.send_error(404)
            return
        self.send_response(200)
        self.send_header("Content-Type", "application/json")
        self.end_headers()
        self.wfile.write(body)

    def do_POST(self):
        if self.path != "/v1/audio/speech":
            self.send_error(500)
            return
        self.send_response(200)
        self.send_header("Content-Type", "application/octet-stream")
        self.end_headers()
        self.wfile.write(b"\x00\x00" * 1024)

    def log_message(self, _format, *_args):
        return


HTTPServer(("0.0.0.0", 80), Handler).serve_forever()
