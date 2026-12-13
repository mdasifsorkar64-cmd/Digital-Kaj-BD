# ডিজিটাল কাজ BD 🇧🇩

বাংলাদেশের গ্রাহক ও ডিজাইনারদের জন্য বাংলা-প্রথম ডিজিটাল সার্ভিস মার্কেটপ্লেস।

## তৈরি করা হয়েছে
- Responsive Bengali-first storefront and service catalog
- Supabase email/password sign-up and login
- Customer order submission and order history
- Designer application submission
- Order message threads for order participants
- Admin dashboard for order assignment, order status, and designer application review
- Progressive Web App manifest, app icon and service worker
- Bengali privacy policy and terms pages
- Bangladesh currency display (BDT)

## Live backend
- Supabase project ref: `dxztszxgzsbgfojpuskp`
- Project URL: https://dxztszxgzsbgfojpuskp.supabase.co
- Region: ap-south-1 (Mumbai, India)
- Currency: BDT (৳)

The frontend uses the Supabase publishable key, which is intended for public clients. Never put a Supabase service-role/secret key, database password, payment secret, or private token in frontend files.

## Bengali setup guide
See [SETUP-BN.md](./SETUP-BN.md) for the GitHub Pages setup, Supabase redirect URL configuration, and first admin account steps.

## Deploy
This is a static website. Deploy the repository root to Cloudflare Pages or another static host. Build command: none. Output directory: `/`.

## Required before public launch
1. Create the owner's account and securely assign the first admin role in Supabase SQL Editor (do not let users self-assign roles).
2. Configure and test email confirmation and password reset.
3. Test customer, designer, and admin flows using separate test accounts.
4. Add verified payment, refund, commission, and designer payout workflows before accepting any money.
5. Review legal/privacy requirements, support contact details, abuse handling, backups and monitoring.
6. Run a full RLS/security review and production smoke test.

No real payment collection or automatic payout is enabled yet. Do not accept customer payments until a verified payment flow is implemented.

## Credit
Power by : MD ASIF SORKAR


<!-- Deployment check: Pages source configured via GitHub Actions. -->
