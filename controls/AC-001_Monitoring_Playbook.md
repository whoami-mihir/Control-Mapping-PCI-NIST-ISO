# AC-001 — Monitoring & Response Playbook

## Purpose
Detect and respond to anomalous remote access that bypasses or circumvents MFA.

## Detection Rules (examples)
- Alert if a remote access session to a CDE host is initiated without corresponding MFA success event within 60 seconds.
- Alert on more than 5 failed MFA attempts for the same user within 10 minutes.
- Alert on new device enrollment followed by immediate admin-level CDE access in under 2 hours.

## Response Play (high-level)
1. SOC receives alert, validates against IdP logs and VPN logs.
2. If confirmed bypass or misuse, SOC escalates to IAM owner and CISO; disable account and initiate incident response.
3. Document remediation actions and update exception tracking if needed.

## Reporting
- Weekly summary to Risk & Compliance with metrics: MFA coverage (%), exceptions open, high-severity MFA anomalies.
