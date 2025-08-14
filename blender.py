from http.server import HTTPServer, BaseHTTPRequestHandler
import threading
import json

class SimpleHandler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == '/quit':
            self.send_response(200)
            self.end_headers()
            self.wfile.write(b"Shutting down server.")
            threading.Thread(target=self.shutdown_server).start()

    def shutdown_server(self):
        self.server.shutdown()
    
    def do_POST(self):
        content_length = int(self.headers['Content-Length'])
        body = self.rfile.read(content_length).decode('utf-8')
        data = json.loads(body)
        self.send_response(200)
        self.end_headers()
        print(data)




def run(server_class=HTTPServer, handler_class=SimpleHandler, port=8000):
    server_address = ('', port)
    httpd = server_class(server_address, handler_class)
    httpd.serve_forever()

if __name__ == '__main__':
    run()