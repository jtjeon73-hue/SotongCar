# -*- coding: utf-8 -*-
"""Simple SPA static server for Flutter web build."""
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1] / 'build' / 'web'
PORT = int(sys.argv[1]) if len(sys.argv) > 1 else 4173


class Handler(SimpleHTTPRequestHandler):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=str(ROOT), **kwargs)

    def end_headers(self):
        self.send_header('Cache-Control', 'no-store')
        super().end_headers()

    def do_GET(self):
        path = self.path.split('?', 1)[0]
        file_path = ROOT / path.lstrip('/')
        if path != '/' and not file_path.exists():
            self.path = '/index.html'
        return super().do_GET()


if __name__ == '__main__':
    if not ROOT.exists():
        raise SystemExit(f'missing {ROOT}')
    httpd = ThreadingHTTPServer(('127.0.0.1', PORT), Handler)
    print(f'Serving {ROOT} on http://127.0.0.1:{PORT}', flush=True)
    httpd.serve_forever()
