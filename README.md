# Control-Mapping: PCI / NIST / ISO (Access Control)

Repository: github.com/whoami-mihir/Control-Mapping-PCI-NIST-ISO (local scaffold)

**Objective:** Demonstrate how a single organizational control can satisfy PCI-DSS v4.0, NIST CSF v2.0, and ISO/IEC 27001:2022 requirements.

**Control Area:** Access Control — Multi-Factor Authentication (MFA)

**Organizational Control (canonical):**
`Multi-factor authentication is required for all remote network access (VPN, cloud consoles, bastions) and all access to cardholder data environments (CDE).`

**Contact:** Lancer Security Inc. — security-liaison@lancersec.example

This repo contains:
- mapping/ : markdown, csv, json, yaml of the mapping
- controls/ : policy, test procedures, monitoring playbook, owner info
- evidence/AC-001/ : sanitized sample evidence (IdP policy text, user enrollment CSV, VPN config, SIEM logs, exception log)
- scripts/ : checklist generator, redaction helper, local compliance check
- .github/workflows/ : sample CI to run local checks
- .meta/ : version & changelog
