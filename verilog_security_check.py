"""Check Verilog files for security issues — handles any encoding."""

import os
import re

SECURITY_CHECKS = {
    "Hardcoded path": r'["\'](?:/|C:\\)[^"\']+',
    "Shell command": r'\$system\(',
    "File access": r'\$(?:fopen|readmemh|readmemb)',
    "Unbounded loop": r'while\s*\(\s*1\s*\)',
}


def check_verilog_file(filepath):
    """Security audit a Verilog file."""
    print(f"\n📄 {os.path.basename(filepath)}")
    print("-" * 40)
    
    try:
        # Try reading with UTF-8, fall back to ignoring errors
        with open(filepath, 'r', encoding='utf-8', errors='ignore') as f:
            lines = f.readlines()
        
        found_issues = False
        for line_num, line in enumerate(lines, 1):
            for issue_name, pattern in SECURITY_CHECKS.items():
                if re.search(pattern, line, re.IGNORECASE):
                    print(f"  ⚠️  Line {line_num}: {issue_name}")
                    print(f"     Code: {line.strip()[:80]}")
                    found_issues = True
        
        if not found_issues:
            print("  ✅ No security issues found")
    
    except Exception as e:
        print(f"  ⚠️  Could not read file: {e}")


def scan_verilog_files(folder_path):
    """Scan all Verilog files."""
    print("=" * 60)
    print("   VERILOG SECURITY AUDIT")
    print("=" * 60)
    
    count = 0
    for root, dirs, files in os.walk(folder_path):
        for filename in files:
            if filename.endswith('.v'):
                filepath = os.path.join(root, filename)
                check_verilog_file(filepath)
                count += 1
    
    print("\n" + "=" * 60)
    print(f"   Audited {count} Verilog files")
    print("=" * 60)


if __name__ == "__main__":
    scan_verilog_files(r"C:\Users\dell\Verilog_Projects")