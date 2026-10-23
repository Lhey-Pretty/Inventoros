# Inventoros SysML Requirement Diagram

![Inventoros SysML requirement diagram](./inventoros-requirement-diagram.svg)

Ang diagram na ito ay nagmamapa ng system requirements ng Inventoros sa
software components at verification test cases:

- **REQ-001 Inventory control:** accurate stock visibility at traceability
- **REQ-002 Secure access:** authentication, roles, permissions, at 2FA
- **REQ-003 Operational workflow:** orders, purchasing, returns, at production
- **REQ-001.1 Stock tracking:** warehouse, location, batch, at serial tracking
- **REQ-002.1 Secure access:** roles, permissions, at organization-level access
- **REQ-003.1 Order lifecycle:** approval, fulfillment, receiving, at returns
- **Implementation blocks:** Inventory Services, Persistence, at Sales & Production
- **Test cases:** stock accuracy, access control, workflow, at integrations

SysML relationships used:

- `deriveReqt` decomposes a high-level requirement into a detailed requirement.
- `satisfy` maps a requirement to the component that implements it.
- `verify` maps a requirement to a test case that validates it.
- `trace` records a supporting relationship between requirements and components.

Editable vector source: [inventoros-requirement-diagram.svg](./inventoros-requirement-diagram.svg).
