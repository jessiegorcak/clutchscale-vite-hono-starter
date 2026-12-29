# Security Policy — ClutchScale Template

## Reporting a Vulnerability
Email **security@clutchscale.com** with reproduction steps. Do not open public GitHub issues for security vulnerabilities.

## Automated Security Controls
- **GitHub Actions (`.github/workflows/security.yml`):**
  - `npm audit --audit-level=high` on every push, PR, and weekly Monday schedule.
  - **Gitleaks** secret scanning across full commit history.
  - **CodeQL** SAST analysis for JavaScript/TypeScript.
  - **Trivy** filesystem & container scan (fails on HIGH/CRITICAL with available fixes).
- **Dependabot (`.github/dependabot.yml`):** weekly automated security PRs for npm and GitHub Actions.
- **Pre-Deploy Gate (`scripts/pre-deploy-security-gate.sh`):** run before every Railway/Vercel/Cloudflare deployment.

## Production Hardening Checklist
- Set strong random secrets (`>= 32` bytes) in environment variables; never commit `.env`.
- Enable `Strict-Transport-Security`, `Content-Security-Policy`, `X-Frame-Options: DENY`, and `X-Content-Type-Options: nosniff`.
- Configure Cloudflare Turnstile (`TURNSTILE_SITE_KEY` / `TURNSTILE_SECRET_KEY`) on public lead and booking forms.
- Rotate API keys and webhook signing secrets on a 90-day schedule using dual-secret grace periods where supported.
