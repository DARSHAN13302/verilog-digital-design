"""Complete system health and security check."""

import os
import hashlib
import datetime

PROJECT_PATH = r"C:\Users\dell\Verilog_Projects"


def check_disk_space():
    """Check available disk space."""
    print("\n💾 DISK SPACE")
    print("-" * 40)
    result = os.popen('wmic logicaldisk get size,freespace,caption').read()
    print(result)


def check_file_integrity(folder_path):
    """Generate checksums for critical files."""
    print("\n🔐 FILE INTEGRITY (SHA-256 checksums)")
    print("-" * 40)
    
    critical_extensions = ('.v', '.py', '.md')
    
    for root, dirs, files in os.walk(folder_path):
        for filename in files:
            if filename.endswith(critical_extensions):
                filepath = os.path.join(root, filename)
                with open(filepath, 'rb') as f:
                    file_hash = hashlib.sha256(f.read()).hexdigest()
                rel_path = os.path.relpath(filepath, folder_path)
                print(f"  {rel_path}")
                print(f"    Hash: {file_hash[:16]}...")


def check_network_connections():
    """Check for suspicious network connections."""
    print("\n🌐 ACTIVE NETWORK CONNECTIONS")
    print("-" * 40)
    result = os.popen('netstat -an | findstr ESTABLISHED').read()
    if result:
        print(result[:500])
    else:
        print("  No established connections found")


def check_running_processes():
    """Check for suspicious processes."""
    print("\n⚙️  RUNNING PROCESSES (filtered)")
    print("-" * 40)
    suspicious = ['cmd.exe', 'powershell.exe', 'python.exe', 'wscript.exe']
    for proc in suspicious:
        result = os.popen(f'tasklist | findstr {proc}').read()
        if result:
            print(f"  {proc}: RUNNING")


def generate_report():
    """Generate complete health report."""
    print("=" * 60)
    print("   SYSTEM HEALTH & SECURITY REPORT")
    print(f"   Generated: {datetime.datetime.now()}")
    print("=" * 60)
    
    check_disk_space()
    check_file_integrity(PROJECT_PATH)
    check_network_connections()
    check_running_processes()
    
    print("\n" + "=" * 60)
    print("   REPORT COMPLETE")
    print("=" * 60)


if __name__ == "__main__":
    generate_report()