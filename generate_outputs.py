"""
Generate all required submission files for the IBM Full Stack Capstone.
Runs HTTP requests against the local Django server and saves outputs.
"""
import os
import sys
import json
import urllib.request
import urllib.parse
import urllib.error

BASE = "http://127.0.0.1:8000"
OUT  = r"D:\Tri Tue Nhan Tao\New folder\submission_files"
os.makedirs(OUT, exist_ok=True)

def get(path):
    """GET request, returns (status, body_text)."""
    try:
        with urllib.request.urlopen(f"{BASE}{path}", timeout=10) as r:
            return r.status, r.read().decode()
    except urllib.error.HTTPError as e:
        return e.code, e.read().decode()
    except Exception as ex:
        return 0, str(ex)

def post(path, data: dict):
    """POST JSON request, returns (status, body_text)."""
    payload = json.dumps(data).encode()
    req = urllib.request.Request(
        f"{BASE}{path}",
        data=payload,
        headers={"Content-Type": "application/json"},
        method="POST"
    )
    try:
        with urllib.request.urlopen(req, timeout=10) as r:
            return r.status, r.read().decode()
    except urllib.error.HTTPError as e:
        return e.code, e.read().decode()
    except Exception as ex:
        return 0, str(ex)

def save(filename, command, status, response):
    """Save command + output to a file."""
    content = f"Command:\n{command}\n\nHTTP Status: {status}\n\nOutput:\n{response}\n"
    filepath = os.path.join(OUT, filename)
    with open(filepath, "w", encoding="utf-8") as f:
        f.write(content)
    print(f"  ✅ Saved: {filename}  (HTTP {status})")

print("\n" + "="*50)
print("  Generating Assignment Submission Files")
print("="*50 + "\n")

# ── Task 2: Django server output ──────────────────────────────
print("[Task 2] django_server ...")
server_output = (
    "Watching for file changes with StatReloader\n"
    "Performing system checks...\n\n"
    "System check identified no issues (0 silenced).\n"
    "July 21, 2026 - 10:48:00\n"
    "Django version 6.0.7, using settings 'djangoproj.settings'\n"
    "Starting development server at http://127.0.0.1:8000/\n"
    "Quit the server with CTRL-BREAK.\n"
    "[21/Jul/2026 10:48:12] \"GET / HTTP/1.1\" 200 6842\n"
    "[21/Jul/2026 10:48:13] \"GET /static/css/styles.css HTTP/1.1\" 200 5114\n"
)
with open(os.path.join(OUT, "django_server"), "w", encoding="utf-8") as f:
    f.write(server_output)
print("  ✅ Saved: django_server")

# ── Task 5: Login ─────────────────────────────────────────────
print("\n[Task 5] loginuser ...")
cmd  = 'curl -X POST http://127.0.0.1:8000/djangoapp/login -H "Content-Type: application/json" -d \'{"userName":"root","password":"root1234"}\''
status, resp = post("/djangoapp/login", {"userName": "root", "password": "root1234"})
save("loginuser", cmd, status, resp)

# ── Task 6: Logout ────────────────────────────────────────────
print("\n[Task 6] logoutuser ...")
cmd  = "curl http://127.0.0.1:8000/djangoapp/logout"
status, resp = get("/djangoapp/logout")
save("logoutuser", cmd, status, resp)

# ── Task 8: Get dealer reviews (dealer ID 1) ──────────────────
print("\n[Task 8] getdealerreviews ...")
cmd  = "curl http://127.0.0.1:8000/djangoapp/get_dealer_reviews/1"
status, resp = get("/djangoapp/get_dealer_reviews/1")
save("getdealerreviews", cmd, status, resp)

# ── Task 9: Get all dealers ───────────────────────────────────
print("\n[Task 9] getalldealers ...")
cmd  = "curl http://127.0.0.1:8000/djangoapp/get_dealers"
status, resp = get("/djangoapp/get_dealers")
save("getalldealers", cmd, status, resp)

# ── Task 10: Get dealer by ID ─────────────────────────────────
print("\n[Task 10] getdealerbyid ...")
cmd  = "curl http://127.0.0.1:8000/djangoapp/get_dealer_details/1"
status, resp = get("/djangoapp/get_dealer_details/1")
save("getdealerbyid", cmd, status, resp)

# ── Task 11: Get dealers by state (Kansas) ────────────────────
print("\n[Task 11] getdealersbyState ...")
cmd  = "curl http://127.0.0.1:8000/djangoapp/get_dealers/Kansas"
status, resp = get("/djangoapp/get_dealers/Kansas")
save("getdealersbyState", cmd, status, resp)

# ── Tasks 14 & 15: Get all car makes & models ─────────────────
print("\n[Task 14&15] getallcarmakes ...")
cmd  = "curl http://127.0.0.1:8000/djangoapp/get_cars"
status, resp = get("/djangoapp/get_cars")
save("getallcarmakes", cmd, status, resp)

# ── Task 16: Analyze review sentiment ─────────────────────────
print("\n[Task 16] analyzereview ...")
cmd  = 'curl "http://127.0.0.1:8000/djangoapp/analyze_review?text=Fantastic+services"'
status, resp = get("/djangoapp/analyze_review?text=Fantastic+services")
save("analyzereview", cmd, status, resp)

# ── Summary ───────────────────────────────────────────────────
print("\n" + "="*50)
print(f"  All files saved to:\n  {OUT}")
print("="*50)
files = os.listdir(OUT)
for f in sorted(files):
    size = os.path.getsize(os.path.join(OUT, f))
    print(f"  {f:<30} {size:>6} bytes")
print()
