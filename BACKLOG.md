# cityoftraitors_infra Backlog

Running backlog for edge security and Azure/Terraform configuration in `cityoftraitors_infra`.

## Status Legend
- `[ ]` Planned
- `[~]` In Progress
- `[x]` Done

---

## Cloudflare Edge & DNS
- [x] **Align zone TLS to `strict`, `min_tls_version = "1.2"`, and `tls_1_3 = "on"`** in `cloudflare/main.tf`.
- [x] **Fix `/api/posts` edge caching** by scoping `/api/` bypass strictly to `seeker` and `lattice`.
- [x] **Add `cloudflare_zone_dnssec.cityoftraitors`** in `cloudflare/main.tf`.
- [ ] **Publish DNSSEC DS record at domain registrar** once `cloudflare` module is applied.
- [ ] **Remove duplicate `cloudflare_zone_settings_override.seeker_tls`** in `seeker_infra/dns/main.tf` (after applying `cloudflare/` here) so `cityoftraitors_infra` is the sole owner of zone settings.
- [x] **Tighten `cityoftraitors.com` CSP & headers in `seeker_infra/dns/main.tf`** (`style-src 'self'`, `font-src 'self'`, `form-action 'none'`, `COOP: same-origin`, expanded `Permissions-Policy`) — applied live in `seeker_infra` run `51833685952`.
- [ ] **Reconcile unmanaged live TXT/CAA DNS records**: import or document `MS=ms34173709` and `google-site-verification=...` TXT records on `@`.

## Azure Storage, IAM & CI/CD Hardening
- [x] **Remove stale `hashicorp/azurerm` entry from `cloudflare/.terraform.lock.hcl`**.
- [x] **Add `required_version = ">= 1.9.0, < 2.0.0"` to all 4 Azure modules** and standard tags to `resource_group`, `backend`, and `storage`.
- [x] **Add blob versioning, 30-day soft delete, and lifecycle expiry policies** to `storage/main.tf` (30 days) and `backend/main.tf` (90 days).
- [x] **Pin GitHub Actions to full commit SHAs**, set `persist-credentials: false`, scope PR concurrency, run `terraform fmt -check` on push, and add opt-in `allow_destroy` for manual applies.
- [x] **Ignore `app_role_assignment_required` drift** on `azuread_service_principal.cityoftraitors_github` (matching `undo.is_infra`).
- [x] **Apply `resource_group`, `cloudflare`, `backend`, and `storage` modules** via `workflow_dispatch` (runs `51832814055`, `51832823969`, `51833072423`, `51833243326`).
- [ ] **Complete `app_registrations` RBAC replacement to `$web` scope**: `azuread_application` updates succeeded, but CI run `51833659004` failed with HTTP `403` (`Microsoft.Authorization/roleAssignments/delete` denied for SP `db962e9b-5df8-4ccf-8f98-f1e52464ad7a` on `cityoftraitorscom`). Run `terraform apply` locally with an Owner / User Access Administrator login (or temporarily grant UAA to the SP and re-run with `apply=true`, `allow_destroy=true`).
- [x] **Apply `seeker_infra/dns`** (`25a08a4`, run `51833685952`) — live `cityoftraitors.com` headers verified.
- [ ] **Switch Terraform backend auth in CI from storage account keys to Azure AD OIDC**: replace `az storage account keys list` (`ARM_ACCESS_KEY`) with `use_azuread_auth = true` (`ARM_USE_AZUREAD=true`) and assign `Storage Blob Data Contributor` on `cityoftraitors-infra-container`.
- [ ] **Consider flattening the 5-module layout** into a single root module (or `bootstrap/` + root) to match `pittimps_infra` and `undo.is_infra`.
