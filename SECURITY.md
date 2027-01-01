# Security Policy

## About LedgerSMB Security

LedgerSMB is an open-source, web-based accounting and ERP application. Because it handles financial information, business records, authentication credentials, and other potentially sensitive data, security is an important consideration in its design, development, deployment, and maintenance.

The LedgerSMB project welcomes responsible security research and encourages users, developers, administrators, and security researchers to report potential vulnerabilities.

This policy describes how to report security vulnerabilities and how the LedgerSMB project intends to handle them.

## 1. Reporting a Security Vulnerability

**Please do not report security vulnerabilities through public GitHub Issues, pull requests, public mailing lists, or public discussion forums.**

Security vulnerabilities should be reported through the official LedgerSMB security reporting page:

https://ledgersmb.org/contact/security_report

Please include the following information where available:

- A description of the vulnerability.
- The LedgerSMB version or development branch affected.
- The affected component, module, or functionality.
- The potential security impact.
- Steps to reproduce the vulnerability.
- A proof of concept, if available.
- Any suggested remediation or mitigation.

Please avoid including actual customer data, financial records, passwords, authentication tokens, or other confidential information in vulnerability reports.

If you cannot submit a report through the security reporting page, use the contact information published on the official LedgerSMB website to request an alternative reporting method.

## 2. CVE Assignment and Coordination

LedgerSMB works with the **CPAN Security Group (CPANSec)** for the assignment and coordination of Common Vulnerabilities and Exposures (CVE) identifiers.

CPANSec is an officially recognized **CVE Numbering Authority (CNA)** within the CVE Program, with responsibility for vulnerabilities within its defined Perl and CPAN ecosystem scope.

Security researchers, third-party organizations, distributors, and other parties seeking a CVE identifier for a vulnerability affecting LedgerSMB are encouraged to coordinate with the LedgerSMB maintainers.

LedgerSMB requests that third parties coordinate with the project maintainers before publicly disclosing vulnerabilities or requesting CVE identifiers. This coordination helps ensure that vulnerability reports are properly investigated, that affected versions are identified, and that remediation and disclosure can be coordinated.

CPANSec is the designated CVE coordination authority for Perl and CPAN ecosystem vulnerabilities affecting LedgerSMB where those vulnerabilities fall within CPANSec's CNA scope. Vulnerabilities outside that scope may require coordination with another appropriate CNA.

## 3. Scope

This policy covers security vulnerabilities in the official LedgerSMB project, including:

- The LedgerSMB application and its Perl code.
- The LedgerSMB web interface and JavaScript components.
- Database schemas, PostgreSQL functions, stored procedures, and database access mechanisms.
- Authentication, authorization, session management, and access controls.
- Application configuration and installation mechanisms maintained by the project.
- Security-sensitive integrations and application interfaces maintained by the project.
- Dependencies and third-party components where a vulnerability materially affects LedgerSMB.

The policy applies to the official repository:

https://github.com/ledgersmb/LedgerSMB

Other repositories and third-party integrations are outside the direct scope of this policy unless explicitly maintained as part of the LedgerSMB project.

## 4. Types of Vulnerabilities

The LedgerSMB project is particularly interested in reports involving:

- SQL injection and other database injection vulnerabilities.
- Authentication bypasses and weaknesses in password handling.
- Authorization failures and privilege escalation.
- Cross-site scripting (XSS).
- Cross-site request forgery (CSRF).
- Remote code execution.
- Arbitrary file access, file disclosure, or unauthorized file modification.
- Session fixation, session hijacking, and insecure session management.
- Insecure direct object references and broken access controls.
- Information disclosure involving financial or confidential business information.
- Insecure handling of uploaded files.
- Cryptographic weaknesses or insecure handling of sensitive credentials.
- Vulnerabilities in dependencies that expose LedgerSMB installations to security risks.

The project also welcomes reports of security weaknesses that do not fit neatly into these categories.

## 5. Responsible Disclosure

The LedgerSMB project requests that security researchers:

1. Report vulnerabilities privately using the official reporting channel.
2. Allow the project reasonable time to investigate and address the reported issue.
3. Avoid publicly disclosing vulnerability details before coordinated disclosure has been agreed upon.
4. Avoid accessing, modifying, deleting, or disclosing information belonging to other users or organizations.
5. Avoid activities that could interrupt services, damage data, or negatively affect production installations.
6. Limit security testing to systems and environments for which they have authorization.

The project recognizes that responsible security research benefits the entire LedgerSMB community and appreciates the cooperation of researchers in protecting its users.

## 6. Vulnerability Handling

Upon receiving a vulnerability report, the LedgerSMB project will make reasonable efforts to:

1. Acknowledge receipt of the report.
2. Review and assess the reported vulnerability.
3. Determine affected versions and the severity and potential impact.
4. Work with the reporter to obtain additional information when necessary.
5. Develop and test an appropriate correction or mitigation.
6. Prepare security-related release information and, where appropriate, a security advisory.
7. Coordinate public disclosure with the reporter.

The project will make reasonable efforts to keep the reporter informed about the status of the investigation.

Response and remediation times will depend on the severity, complexity, reproducibility, and resources available to the project. No fixed response or remediation timeframe is guaranteed.

## 7. Rejected Security Vulnerability Reports

Not every report submitted as a security vulnerability necessarily represents an actual security vulnerability in LedgerSMB.

The LedgerSMB security team reserves the right to reject reports that, following reasonable investigation, are determined to be invalid, inapplicable, or otherwise do not constitute an actionable security vulnerability.

Reasons for rejection may include, but are not limited to:

- The reported behavior does not exist in the LedgerSMB source code.
- The report is based on an incorrect understanding of LedgerSMB functionality or architecture.
- The reported condition cannot be reached or exploited under the circumstances described.
- The reported behavior does not result in a demonstrable security impact.
- The behavior is intentional and does not violate an established security requirement.
- The report concerns functionality or versions outside the scope of the LedgerSMB project.
- The report duplicates an already documented vulnerability.

A report that lacks sufficient information to establish the existence or absence of a vulnerability will not automatically be rejected. The reporter may be asked to provide additional information, including reproduction steps, proof of concept, or further technical details.

### Rejection Decisions

All rejection decisions must be supported by a documented technical assessment explaining why the reported condition does not constitute an actionable security vulnerability.

Reports that are rejected will normally be published in sanitized form after the investigation and disposition have been finalized.

The reporter will be notified of the decision and provided with an explanation of the technical grounds for rejection.

### Challenging a Rejection

A reporter who disagrees with a rejection may request reconsideration by providing additional technical evidence or explaining why the original assessment is incorrect.

LedgerSMB will reconsider the report when substantive new information is provided.

Where a disagreement cannot be resolved, LedgerSMB may request assistance from the CPAN Security Group (CPANSec) for an independent assessment.

### CVE Coordination

The rejection of a vulnerability report by LedgerSMB does not, by itself, determine the disposition of a CVE record or prevent a reporter from pursuing the matter through the applicable CVE Program processes.

Any CVE record already published must be handled in accordance with the CVE Program's applicable correction, rejection, and dispute-resolution procedures.

## 8. Security Updates and Disclosure

When a vulnerability is confirmed and corrected, the project may publish:

- A security advisory.
- A description of the vulnerability and its potential impact.
- The affected LedgerSMB versions.
- The versions containing the correction.
- Available workarounds or mitigation instructions.
- Appropriate vulnerability identifiers, such as CVE or GitHub Security Advisory identifiers, where applicable.

Security fixes may be incorporated into development and maintenance branches as appropriate.

Users and administrators are encouraged to monitor official LedgerSMB announcements and security advisories and to apply security updates promptly.

## 9. Supported Versions

Security fixes will generally be prioritized for versions and branches that are actively maintained by the LedgerSMB project.

Users should run a currently maintained LedgerSMB release and keep their installations and associated dependencies up to date.

Unsupported versions, which are versions the project marks as "end-of-life", may contain vulnerabilities that have been corrected in later releases. The project cannot guarantee that security fixes will be made available for unsupported versions.

Commercial vendors that support LedgerSMB may offer extended support and/or security fixes for "end-of-life" versions and should be contacted directly.

## 10. Security Considerations for Deployments

LedgerSMB administrators are responsible for securing their installations and the underlying infrastructure.

At a minimum, production deployments should:

- Use HTTPS for all application access.
- Keep LedgerSMB, Perl dependencies, PostgreSQL, and the operating system updated.
- Restrict access to database servers and administrative interfaces.
- Use appropriately restricted database and operating-system accounts.
- Protect database backups and other stored financial information.
- Use strong authentication credentials and appropriate access controls.
- Secure session cookies and web server configuration.
- Avoid exposing development, testing, or database administration services to untrusted networks.
- Maintain appropriate backup, recovery, and monitoring procedures.

Additional deployment and configuration guidance is available through the official LedgerSMB documentation.

## 11. Recognition

The LedgerSMB project appreciates the efforts of security researchers and community members who responsibly report vulnerabilities.

Unless the reporter requests otherwise, the project intends to acknowledge the reporter for all initial, non duplicate, complete contributions and any significant additional contributions in the relevant security advisory or release information.

The LedgerSMB project will NOT recognize any people or entities that publicly release vulnerabilities without giving the project proper notice and reasonable time to respond with a fix or other resolution.

The largely un-funded, free and open source LedgerSMB project does not have the resources to fund or pay for any vulnerability research, rewards or solutions. We expect security researchers and other providers to fund their own efforts in the spirit of the free and open source community.

## 12. Policy Changes

This security policy may be updated as the LedgerSMB project evolves.

The authoritative version of this policy is maintained in the official LedgerSMB GitHub repository.

---

**Project:** LedgerSMB  
**Repository:** https://github.com/ledgersmb/LedgerSMB  
**Security reporting:** https://ledgersmb.org/contact/security_report  
**Website:** https://ledgersmb.org/