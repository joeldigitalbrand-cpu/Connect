# AllConnect — marketplace starter

Responsive Next.js starter for AllConnect, a marketplace connecting customers with local services, sellers, delivery partners and digital products. Initial launch focus: Kenya.

## Included
- Landing page and responsive category overview
- Email/password sign-up and sign-in UI using Supabase Auth
- Registration collects name, phone, email and password
- Initial PostgreSQL schema in `supabase/schema.sql`
- 10% proposed marketplace commission represented as 1,000 basis points in the schema

## Run locally or in a compatible online IDE
Requires Node.js 20.9 or newer.

```bash
npm install
npm run dev
```

Open the preview provided by your development environment.

## Connect Supabase
1. Create a Supabase project.
2. Copy `.env.example` to `.env.local`.
3. Set `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_ANON_KEY` to your project URL and publishable key.
4. In Supabase SQL Editor, run `supabase/schema.sql`.
5. Configure email authentication and the site's allowed redirect URLs in Supabase Auth settings.

Do not commit `.env.local`, database passwords, or secret/service-role keys.

## Important status
This is a development starter, not a complete or production-ready marketplace. SMS phone verification, role approval workflows, seller dashboards, listings management, checkout, M-Pesa and international payments, delivery tracking, messaging, moderation and admin tools still need implementation. Payment calculations and privileged actions must be performed on a trusted server. Review and strengthen database row-level security before real users or money are involved.
