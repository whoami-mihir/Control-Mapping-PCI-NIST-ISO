#!/usr/bin/env bash
# local_compliance_check.sh AC-001
set -euo pipefail
CTRL="${1:-AC-001}"
BASE_DIR="../evidence/${CTRL}"
echo "Running quick validations for control: $CTRL"
# 1) Check required files exist
required=(idp_policy_okta.txt user_enrollment_sample.csv vpn_config.txt siem_mfa_events.json)
missing=()
for f in "${required[@]}"; do
  if [ ! -f "$BASE_DIR/$f" ]; then
    missing+=("$f")
  fi
done
if [ "${#missing[@]}" -gt 0 ]; then
  echo "MISSING required evidence files: ${missing[*]}"
  exit 3
fi
# 2) Simple check: ensure at least one MFA_TRUE in CSV
if ! grep -i "TRUE" "$BASE_DIR/user_enrollment_sample.csv" >/dev/null 2>&1; then
  echo "No enrolled MFA users found in user_enrollment_sample.csv"
  exit 4
fi
# 3) Check SIEM JSON for MFA_SUCCESS entries
if ! grep -q "MFA_SUCCESS" "$BASE_DIR/siem_mfa_events.json"; then
  echo "No MFA_SUCCESS events found in siem_mfa_events.json"
  exit 5
fi
echo "Quick checks passed: required files present, MFA enrollments and MFA_SUCCESS events detected."
