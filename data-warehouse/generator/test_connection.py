#!/usr/bin/env python3
"""
Test connectivity to a source DB without saving it to sources.yml.
Reads a single JSON source object from stdin, prints {"ok": true}
or {"ok": false, "error": "..."} to stdout.

Usage: echo '{"type":"postgres","host":"...", ...}' | python3 test_connection.py
"""
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from dialects.registry import get_dialect


def main():
    try:
        source = json.loads(sys.stdin.read())
    except Exception as e:
        print(json.dumps({'ok': False, 'error': f'Invalid input: {e}'}))
        return

    try:
        dialect = get_dialect(source)
        conn = dialect.connect()
        conn.close()
        print(json.dumps({'ok': True}))
    except Exception as e:
        print(json.dumps({'ok': False, 'error': str(e)}))


if __name__ == '__main__':
    main()
