import http.server
import socketserver

PORT = 8085
DIRECTORY = "build/web"

class RobustNoCacheHandler(http.server.SimpleHTTPRequestHandler):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=DIRECTORY, **kwargs)

    def end_headers(self):
        self.send_header("Cache-Control", "no-cache, no-store, must-revalidate")
        self.send_header("Access-Control-Allow-Origin", "*")
        super().end_headers()

    def log_message(self, format, *args):
        # Quiet logger to keep terminal clean
        pass

if __name__ == "__main__":
    socketserver.TCPServer.allow_reuse_address = True
    server = http.server.ThreadingHTTPServer(("0.0.0.0", PORT), RobustNoCacheHandler)
    print(f"Multi-threaded Web Server running at http://localhost:{PORT}")
    try:
        server.serve_forever()
    except Exception as e:
        print("Server stopped:", e)
