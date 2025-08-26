# AC-001 — Multi-Factor Authentication for Remote and CDE Access

## Control Statement
Multi-factor authentication is required for all remote network access (VPN, cloud consoles, bastions) and all access to cardholder data environments (CDE).

## Scope
- Corporate VPN (PerimeterVPN), Cloud Admin Consoles (Azure, AWS), Bastion hosts, Remote Desktop Gateways.
- Systems and services that store/process/transmit cardholder data (CDE segments: cde-app-01, cde-db-01).
- Privileged administrative accounts and third-party vendor remote access accounts.

## Roles & Owner
- Control Owner: Director, Identity & Access Management — Priya Kaur (pri.kaur@lancersec.example)
- Technical Lead: Cloud Platform Lead — Rafael Gomez (r.gomez@lancersec.example)
- Evidence Custodian: SOC — soc@lancersec.example

## Policy Requirements (actionable)
1. Enforce MFA for all remote access methods: VPN (PerimeterVPN), cloud consoles (Azure AD, AWS IAM), bastion SSH sessions.
2. Approved second factors: FIDO2/WebAuthn, platform authenticators, OATH TOTP (Auth app). SMS OTP may be used only during documented emergency onboarding and expires after 30 days.
3. All remote access must be logged; MFA events forwarded to SIEM (LancerSIEM) with retention of 12 months.
4. Exceptions are temporary (max 90 days), require CISO approval, compensating controls (IP allowlist + continuous session monitoring).

## Implementation Notes
- Okta is used as primary IdP; Azure AD B2B is used for vendor access.
- VPN vendors: PerimeterVPN v5.4 with RADIUS integration to Okta.
- Bastion sessions are brokered via BastionPro with SSO and MFA enforcement.

## Monitoring & Metrics
- Enrollment coverage metric: percentage of active remote accounts with MFA enabled (target: 100%).
- Weekly SIEM alert if any remote session is observed without an MFA event.
- Quarterly control effectiveness review by Risk & Compliance team.

## Audit Evidence
See evidence/AC-001/ for sample artifacts (IdP policy export, user_enrollment.csv, vpn_config.txt, siem_mfa_events.json, exceptions.csv).
