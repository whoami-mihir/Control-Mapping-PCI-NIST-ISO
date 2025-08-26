#!/usr/bin/env bash
# redact_emails_hash.sh <input-file> <output-file>
# Replaces email-like tokens with deterministic hash (sha1) to avoid exposing PII.
set -euo pipefail
if [ "$#" -ne 2 ]; then
  echo "Usage: $0 input-file output-file"
  exit 2
fi
IN="$1"
OUT="$2"
awk '{
  line = $0
  while (match(line, /[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}/)) {
    email = substr(line, RSTART, RLENGTH)
    cmd = "printf \"%s\" \"" email "\" | sha1sum"
    cmd |& getline hashed
    close(cmd)
    sub(email, "[redacted_email_" substr(hashed,1,8) "]", line)
  }
  print line
}' "$IN" > "$OUT"
echo "Redacted copy created: $OUT"
