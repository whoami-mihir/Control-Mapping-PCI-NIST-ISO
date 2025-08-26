# AC-001 — Test Procedure

## Objective
Verify MFA enforcement and logging for in-scope remote and CDE accounts.

## Steps
1. Obtain authoritative list of in-scope systems (CDE segments) and IdP configuration (Okta policy exports).
2. Export user enrollment information from IdP: user principal name, MFA status, last_auth_time.
   - Sample file: evidence/AC-001/user_enrollment_sample.csv
3. Verify remote access configuration:
   - VPN config snippet: evidence/AC-001/vpn_config.txt
   - Bastion config: evidence/AC-001/bastion_config.txt
4. Review SIEM logs for MFA events (successful and failed) for a representative period (30 days).
   - Sample file: evidence/AC-001/siem_mfa_events.json
5. Confirm exceptions:
   - exceptions.csv must contain approver, justification, compensating controls, expiry date.

## Acceptance Criteria
- 100% of active remote access accounts in scope have MFA enabled, excluding documented, time-boxed exceptions.
- SIEM demonstrates MFA events recorded for remote access attempts.
