# User stories – NGO ERP (Finance & Procurement)

Each story starts from a real donor or internal-control rule, states what the user needs, and ends with acceptance criteria that can be tested. Examples are generic and based on my experience managing US Government, EU and AECID grants in an NGO country office.

---

## 1. Computing devices charged as direct costs (US Government awards)

Computers have their own rule. Under 2 CFR 200.453(c), computing devices can be charged as a direct cost to a Federal award when they are essential and allocable to the award, even if they are not used only for that award. Devices below the equipment threshold are treated as supplies, not equipment, so they do not need equipment-level tracking. The system should allow this charge but ask for the justification that auditors will look for.

**User story:** As a procurement officer, I want the system to let me charge a laptop directly to a USG grant when I record why it is essential and how it is allocated, so that the cost is allowable and the justification is ready for the audit.

**Acceptance criteria**
- Given a purchase request with item category "Computing device" charged to a USG grant, when the unit cost is below the equipment threshold, then the request requires two fields before submission: "Why essential to the award" and "Allocation basis".
- Given the unit cost is at or above the equipment threshold, then the item is classified as equipment and routed to the equipment approval and asset register workflow.
- The justification is stored with the transaction and appears in the grant's audit report.

---

## 2. Approval chain by amount and funding source

Purchases are approved by different people depending on the amount and on who pays for them. A small office purchase on core funds can be approved by the budget holder, but a large purchase on a donor grant usually needs the finance lead and sometimes the donor's prior approval. The approval chain must follow the organization's delegation of authority, not a single fixed path.

**User story:** As a budget holder, I want purchase requests above the organization's threshold that are charged to a donor grant to be routed automatically to the Finance Director, so that we comply with our delegation of authority and the grant's rules.

**Acceptance criteria**
- Given a request below the threshold, when submitted, then it goes only to the budget holder of the cost centre.
- Given a request above the threshold charged to a grant, when submitted, then it goes to the budget holder and then to the Finance Director, and a purchase order cannot be issued until both approve.
- Given the grant is flagged "Donor prior approval required" for the item category, then the request stays "Pending donor approval" until a document is attached.

---

## 3. Activity-level coding for grant reporting

Many donors ask for budget-versus-actuals by activity, not only by budget line. If transactions are not coded to an activity when they are entered, the finance team has to recode them by hand at reporting time, which causes errors and delays. The system should make the right coding mandatory at entry.

**User story:** As a finance officer, I want the system to require a grant code and an activity code on every expense charged to a grant, so that donor reports by activity come straight from the books without manual recoding.

**Acceptance criteria**
- Given an expense line charged to a grant set up for activity-level reporting, when the activity code is missing, then the line cannot be posted and the user sees which field is missing.
- Only activity codes that belong to the selected grant can be chosen.
- The budget-versus-actuals report by grant and activity matches the general ledger total for the grant.

---

## 4. Charges after the end of the award

Costs are allowable only if they are incurred during the period of performance of the award (2 CFR 200.309 for US Government awards). Late invoices for work done inside the period can still be paid during the closeout period, but new costs incurred after the end date cannot be charged. The system should stop the most common closeout error: charging new expenses to a grant that has ended.

**User story:** As a grants accountant, I want the system to block charges to a grant when the date the cost was incurred is after the award end date, so that we avoid disallowed costs at closeout.

**Acceptance criteria**
- Given a grant with an end date, when a user enters an expense whose incurred date is after the end date, then the line is rejected with a clear message.
- Given an invoice received after the end date for goods or services delivered before it, then the line is accepted and flagged "Closeout period" for review.
- The finance lead can see a list of all lines flagged "Closeout period" by grant.
