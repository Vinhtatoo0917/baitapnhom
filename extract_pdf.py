import sys

def extract_strings(filename):
    with open(filename, 'rb') as f:
        content = f.read()
    
    # Try to find sequences of printable characters
    import re
    # We look for sequences that might be encoded text or raw strings
    # This is a very basic attempt
    strings = re.findall(rb'[^\x00-\x1F\x7F-\x9F]{6,}', content)
    for s in strings:
        try:
            decoded = s.decode('utf-8', errors='ignore')
            if any(c in decoded.lower() for c in 'sinh viên' or 'họ tên' or 'mssv' or 'quản lý'):
                print(decoded)
        except:
            pass

if __name__ == "__main__":
    if len(sys.argv) > 1:
        extract_strings(sys.argv[1])
