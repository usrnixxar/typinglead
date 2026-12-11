# TypingLead — Skillence Academy
Mobile-first 1v1 typing challenge registration and Razorpay checkout. No entry fee or contest date has been assumed.

## Launch checklist
1. Create a dedicated Supabase project. Run `database/schema.sql` in SQL Editor. Ensure the public schema/table is exposed to the Data API for service_role only; no public row policies.
2. Import this GitHub repository into Vercel as Other (no framework; root directory). The static index and api/checkout.mjs are deployed together.
3. Set environment variables in Vercel (server only): `SUPABASE_URL`, `SUPABASE_SECRET_KEY` (or legacy SUPABASE_SERVICE_ROLE_KEY), `RAZORPAY_KEY_ID`, `RAZORPAY_KEY_SECRET`, `RAZORPAY_WEBHOOK_SECRET`, `ENTRY_FEE_PAISE` (integer paise, minimum 100). Never commit keys. Start with Razorpay test keys. Redeploy after changes.
4. In Razorpay enable automatic capture and create a webhook at https://YOUR-DOMAIN/api/checkout?action=webhook for payment.captured with the matching webhook secret. Test payment, cancellation, retries, browser refresh, webhook and duplicate callback. Verify database rows before going live.
5. Replace the Know Your Speed href="#" with the actual typing test URL. Publish official contest timing, eligibility, refund/cancellation and privacy terms (including guardian consent if minors participate), and confirm gateway merchant approval before live payments. Configure Vercel WAF rate limits/bot protection for the checkout API before public launch. Only collect necessary student info.
6. Once test mode is verified, switch to live keys and webhook, and verify the fee. Do not use test keys for public registration.

## Behavior
Students fill personal details, WPM, review, consent, then pay through hosted Razorpay checkout. Payment amount is derived from the server, never browser input. HMAC verification and a provider API capture check are required for immediate confirmation; signed capture webhooks also reconcile. Resume uses a random private token stored in the browser's local storage; no personal information is stored in local storage. Keep the reference private. A registration stuck in creating state requires organizer reconciliation using the UUID receipt in Razorpay before resetting it; no blind duplicate orders are created. Paid status is idempotent. The rank tabs show self-reported skill bands, not an official leaderboard. Paid registration confirms entry only; matchmaking/gameplay is a separate system.
No actual merchant credentials, live fee, or database project have been configured in this repository.
