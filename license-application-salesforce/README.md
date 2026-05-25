# License Application Salesforce Assignment

## Overview
This project implements a Salesforce custom object called License Application with validation rules, Apex SOQL-based service methods, Apex tests, and documentation using Salesforce DX structure.

## Object & Fields

| Field API Name | Type | Notes |
|---|---|---|
| Applicant_Name__c | Text(80) | Required |
| Contact_Email__c | Email | Required |
| Application_Type__c | Picklist | RN, LPN, Other |
| Status__c | Picklist | Draft, Submitted, Under Review |
| Submitted_Date__c | Date | Optional |

---

## Validation Rules

### 1. Submitted Requires Email

### Description
Cannot move application to Submitted without email.

### Formula

```text
AND(
 ISPICKVAL(Status__c, "Submitted"),
 ISBLANK(Contact_Email__c)
)
```

---

### 2. Under Review Requires Submitted Date

### Description
Cannot move application to Under Review without Submitted Date.

### Formula

```text
AND(
 ISPICKVAL(Status__c, "Under Review"),
 ISBLANK(Submitted_Date__c)
)
```

---

## Apex Class

### LicenseApplicationService

Methods:

1. getSubmittedApplications()
- Returns all submitted applications

2. getCountByApplicationType()
- Returns aggregate count grouped by application type

3. getApplicationsCreatedInLastNDays(Integer daysBack)
- Returns applications created in last N days

---

## SOQL File

Location:

```text
scripts/soql/license-applications.soql
```

---

## Test Plan

| Scenario | Expected Result |
|---|---|
| Submit without email | Fail |
| Under Review without Submitted Date | Fail |
| Draft with valid data | Pass |
| Submitted with valid email | Pass |

---

## Apex Tests

Run tests using:

```bash
sf apex run test --tests LicenseApplicationServiceTest --result-format human
```

---

## Screenshots

Included screenshots:
- Object fields
- Validation rules
- Validation error
- Apex test passed
- Apex class

---

## How to Deploy

```bash
sf project deploy start --target-org mtx-dev
```

---

## Known Limitations

- No triggers implemented
- No integrations implemented
- No Lightning Web Components

---

## Hours Spent

Approximately 4-6 hours.