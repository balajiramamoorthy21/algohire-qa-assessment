# Shady Meadows B&B & Restful-Booker — QA Engineering Assessment

Comprehensive quality assurance assessment report, automated test suites, database audits, and bug reports for the Shady Meadows B&B web platform and Restful-Booker API.

---

## 1. Scope & Testing Environment
* **Target Application:** Shady Meadows B&B (https://automationintesting.online) & Restful-Booker API (https://restful-booker.herokuapp.com)
* **Environment:** Windows 11, Google Chrome (Latest), Postman, PostgreSQL (via DB Fiddle), Java 17, Selenium WebDriver 4, TestNG, and VS Code.
* **Testing Window:** December 2026.

---

## 2. Repository Structure
* **`README.md`** — Project overview, scope, environment details, and submission index.
* **`report/report.pdf`** — Comprehensive written assessment report covering Parts 1, 2, 4, 6, and 7.
* **`test-cases/`** — Structured test case spreadsheet covering exploratory and functional scenarios.
* **`api/collection.json`** — Postman collection (16 requests across 4 folders with 6-step automated chained workflow; environment secrets/tokens blanked).
* **`sql/queries.sql`** — Complete PostgreSQL schema, 4 required analysis queries, and comprehensive data audit queries with outputs.
* **`evidence/`** — Folder containing verified execution screenshots:
  * `S4-postman-chain-run.png` (Automated Postman 6-step chain runner success)
  * `S4-api-auth-200.png` (API authentication status code observation)
  * `S5-sql-dbfiddle.png` (PostgreSQL schema & Query 1 execution output)
  * `S5-sql-inverted-dates.png` (SQL data audit query capturing inverted booking dates)
* **`automation/`** — Java + Selenium + TestNG automated test suite covering guest reservation, contact inquiries, and admin authentication with environment variable support.

---

## 3. Video Walkthrough Link
* **Loom / Google Drive Recording:** [https://drive.google.com/file/d/1TfvkoTow47dUMw2TTfsGgRCiNJW_I0U-/view?usp=sharing] *(Duration:  3 minutes)*

---

## 4. AI Tool Collaboration Disclosure
AI tools were used for documentation formatting assistance. All exploratory testing, Postman API collections, SQL audits, and Selenium test scripts were independently designed, executed, and validated.
