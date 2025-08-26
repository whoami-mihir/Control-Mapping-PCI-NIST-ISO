# Access Control — Unified Mapping (MFA)

**Our Organizational Control:**  
`Multi-factor authentication is required for all remote network access (VPN, cloud consoles, bastions) and all access to cardholder data environments (CDE).`

| Our Organizational Control | PCI-DSS Requirement | NIST CSF Subcategory | ISO 27001:2022 Control |
|---|---|---|---|
| Multi-factor authentication is required for all remote network access (VPN, cloud consoles, bastions) and all access to cardholder data environments (CDE). | **Req 8.3.2** | **PR.AC-7** | **A.5.17** |

## Rationale
- **PCI-DSS (Req 8.3.2)**: Requires strong authentication for remote and administrative access to systems handling cardholder data. MFA mitigates credential compromise risks.
- **NIST CSF (PR.AC-7)**: PR.AC-7 requires multifactor authentication for network access — MFA provides verified identity assurance for users/devices.
- **ISO 27001 (A.5.17)**: A.5.17 covers authentication information — MFA demonstrates technical controls and secure authentication management.

## Analysis — Value for CISO & Audit Team
For the **CISO**, unifying control implementation reduces operational friction: one policy, common telemetry, centralized exception handling, and consolidated reporting. This accelerates risk-informed decision making, fosters consistent engineering standards (IdP configuration, token lifecycle, logging), and simplifies continuous monitoring. For the **audit team**, the mapping provides direct traceability: auditors can inspect a single control implementation and conclude compliance across multiple frameworks, minimizing redundant evidence requests and reducing audit time and organizational disruption.
