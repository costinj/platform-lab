import sys

import requests

url = sys.argv[1] if len(sys.argv) > 1 else "http://localhost:8080/health"
r = requests.get(url, timeout=10)
print(f"Health: {r.status_code} {r.text}")
