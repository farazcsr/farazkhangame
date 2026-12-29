# Valkyn Test Project (intentionally vulnerable — for testing only)

This mini shop is built to test Valkyn. It contains **hidden bugs on purpose**:

| # | Bug | File |
|---|-----|------|
| 1 | Fake live Stripe key in source (`sk_live_...`, not a real key) | `config/api.ts` |
| 2 | SQL injection — query built by string concatenation | `lib/db.ts` |
| 3 | IDOR — any order readable by id, no login/ownership check | `app/api/orders/[id]/route.ts` |
| 4 | Login with no rate limiting | `app/api/auth/login/route.ts` |
| 5 | XSS — `innerHTML` with user text, plus `eval()` | `lib/render.ts` |
| 6 | Wildcard CORS `*` with credentials | `config/api.ts` |

## How to test it on valkyn.site

1. Sign up / log in (real account, email code from your inbox).
2. **Onboarding step 5 ("your key")**: create the project, prove ownership, and the site shows you a project token like `vk_live_...`. **That token is your upload key — copy it there.** It is shown once.
3. Upload this folder with that token (either way):
   - **Agent/helper:** from this folder run
     `VALKYN_TOKEN=vk_live_... node agent/valkyn-upload.mjs . --keep-source`
     (set `VALKYN_API_URL=https://www.valkyn.site` if prompted)
   - **Or** paste the files into your coding agent with the prompt shown on step 5.
4. Wait on the dashboard — the scan runs and findings appear (secret, SQL injection,
   XSS/eval, CORS as Needs review; IDOR/login gaps as Not tested with reasons —
   dynamic proof needs a sandbox). Your token wallet decreases by the AI tokens used;
   check **Overview → Token usage** (Launch: 300,000/month, 25,000/day).

The fake key is not real and cannot charge anything — Valkyn redacts it in reports
and never sends raw secrets to the AI models.
