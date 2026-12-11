from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.parse import urlparse

ROOT = Path(__file__).resolve().parent / "web-build"


class PreviewHandler(SimpleHTTPRequestHandler):
    def translate_path(self, path):
        parsed = urlparse(path)
        clean = parsed.path
        if clean == "/":
            relative = Path("index.html")
        elif clean.startswith("/artist/"):
            relative = Path("artist/[artist].html")
        elif clean.startswith("/event-share/"):
            relative = Path("event-share/[token].html")
        elif clean.startswith("/reader/"):
            relative = Path("reader/[id].html")
        else:
            relative = Path(clean.lstrip("/"))
            if relative.suffix == "":
                relative = Path(f"{clean.lstrip('/')}.html")
        candidate = ROOT / relative
        if not candidate.is_file():
            candidate = ROOT / "index.html"
        return str(candidate)

    def log_message(self, format, *args):
        pass


if __name__ == "__main__":
    ThreadingHTTPServer(("0.0.0.0", 3000), PreviewHandler).serve_forever()
