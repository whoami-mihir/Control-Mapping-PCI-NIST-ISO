#!/usr/bin/env bash
# generate_evidence_checklist.sh
# Usage: ./generate_evidence_checklist.sh AC-001
set -euo pipefail
CTRL=${1:-AC-001}
OUT="../evidence/${CTRL}/${CTRL}_evidence_checklist.csv"
mkdir -p "../evidence/${CTRL}"
cat > "$OUT" <<CSV
control_id,item_id,description,required,example_filename,status,notes
${CTRL},EVID-01,IdP sign-on policy export,yes,idp_policy_okta.txt,open,Sanitized export showing MFA rule
${CTRL},EVID-02,User enrollment export (MFA status),yes,user_enrollment_sample.csv,open,Provide CSV from IdP
${CTRL},EVID-03,VPN configuration showing MFA integration,yes,vpn_config.txt,open,PerimeterVPN + RADIUS to Okta
${CTRL},EVID-04,Bastion config showing MFA enforcement,yes,bastion_config.txt,open,
${CTRL},EVID-05,SIEM sample showing MFA events,yes,siem_mfa_events.json,open,Include timeframe and query used
${CTRL},EVID-06,Exception log (approved),no,exceptions.csv,open,Show approver and expiry
CSV
echo "Checklist created at: $OUT"
