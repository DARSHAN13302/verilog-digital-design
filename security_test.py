"""Security test — check all files for injection vulnerabilities."""

import os

# Test payloads that attackers use
MALICIOUS_PAYLOADS = [
    "\nINJECTED",           # Newline injection
    "\r\nINJECTED",         # CRLF injection
    "'; DROP TABLE;--",     # SQL injection
    "${PATH}",              # Environment variable injection
    "<!--#exec cmd=",       # SSI injection
    "../etc/passwd",        # Path traversal
    "\x00",                 # Null byte injection
]


def check_file_for_injection(filepath):
    """Check if a file contains injection payloads."""
    try:
        with open(filepath, 'r', encoding='utf-8', errors='ignore') as f:
            content = f.read()
        
        found = []
        for payload in MALICIOUS_PAYLOADS:
            if payload in content:
                found.append(payload)
        
        if found:
            print(f"⚠️  {filepath}: Contains {len(found)} suspicious patterns")
            for p in found:
                print(f"   - Payload found: {repr(p)}")
        else:
            print(f"✅ {filepath}: CLEAN")
    except Exception as e:
        print(f"❌ {filepath}: Cannot read - {e}")


def scan_project(folder_path):
    """Scan all files in project folder."""
    print(f"\n🔍 Scanning: {folder_path}\n")
    print("=" * 60)
    
    for root, dirs, files in os.walk(folder_path):
        for filename in files:
            if filename.endswith(('.v', '.py', '.txt', '.md', '.ini', '.cfg')):
                filepath = os.path.join(root, filename)
                check_file_for_injection(filepath)
    
    print("=" * 60)
    print("\n✅ Scan complete.")


# Run the scan
scan_project(r"C:\Users\dell\Verilog_Projects")