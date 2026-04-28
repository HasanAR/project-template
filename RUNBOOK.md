# Runbook: [PROJECT_NAME]

> **Purpose:** Everything needed to operate, deploy, and hand off this project.

## Quick Info

| Item | Value |
|------|-------|
| **Client** | [Client name] |
| **Production URL** | [https://domain.com] |
| **Staging URL** | [https://staging.domain.com] |
| **Hosting** | RunCloud VPS |
| **Repository** | [github.com/HasanAR/...] |

## Environments

### Production
- **URL:** https://[domain.com]
- **RunCloud Web App:** [app-name]

### Staging
- **URL:** https://staging.[domain.com]
- **Convention:** Always `staging.<domain>`
- **Purpose:** Client review before production

## Deployment

```bash
ssh root@[vps-ip]
cd /home/[user]/webapps/[app-name]
git pull origin main
# Run any build commands
```

## Pre-Deploy Checklist

### Security
- [ ] No secrets in code
- [ ] `.env` has production values
- [ ] HTTPS configured
- [ ] Input validation on forms

### Testing
- [ ] All tests pass
- [ ] Manual smoke test done
- [ ] Mobile responsive checked

## Client Handoff

### Admin Access
- **URL:** [https://domain.com/admin]
- **Credentials:** [provided separately]

### Support Terms
- [X months bug fixes included]
- Response time: 24-48 hours
