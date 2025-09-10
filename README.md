# WebGoat Apex (Salesforce)

**READ ME FIRST — FOR TRAINING ONLY.**  
This project is an intentionally vulnerable Salesforce Apex/Visualforce app designed to teach common security pitfalls in the Salesforce platform. Use **ONLY** in a scratch org or a safe sandbox with dummy data.

## Lessons included
1. **SOQL Injection** — dynamic SOQL built from user input.
2. **Cross-Site Scripting (XSS)** — unescaped output in Visualforce.
3. **Insecure Sharing** — `without sharing` exposes records broadly.
4. **Missing CRUD/FLS** — DML without field/object-level checks.
5. **Insecure Deserialization** — `JSON.deserializeUntyped` abuse.
6. **Insecure REST API** — user-controlled SOQL via Apex REST.
7. **Weak Crypto** — insecure hashing (MD5).

## Quick start (Scratch Org)
```bash
# From this folder:
sfdx auth:web:login -r https://login.salesforce.com
sfdx force:org:create -f config/project-scratch-def.json -a webgoatApex -s -d 7
sfdx force:source:push
sfdx force:org:open
```

> If you don't have a `config/project-scratch-def.json`, create one quickly:
```json
{
  "orgName": "WebGoat Apex",
  "edition": "Developer",
  "features": [],
  "settings": {
    "lightningExperienceSettings": { "enableS1DesktopEnabled": true }
  }
}
```

## Pages to try
- `/apex/soql_injection`
- `/apex/xss_demo`
- `/apex/insecure_sharing`
- `/apex/crud_fls`
- `/apex/deserialize_demo`

## REST API
`/services/apexrest/webgoat?id=<ContactId>` — vulnerable to SOQL injection.

## Warnings
- Do not deploy to production.
- Expect errors if your org lacks Contacts/Accounts data; add a few test records first.
- These examples purposefully omit best practices.
