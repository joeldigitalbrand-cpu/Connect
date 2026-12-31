# AllConnect setup checklist

- [ ] Create a Supabase project.
- [ ] Add the Project URL and publishable key to environment variables.
- [ ] Run `supabase/schema.sql` in Supabase SQL Editor.
- [ ] Configure email confirmation and redirect URLs.
- [ ] Add and verify an SMS provider before enabling phone OTP.
- [ ] Implement server-side role grants and seller/service/delivery verification review.
- [ ] Implement payment provider integration (M-Pesa for Kenya is a likely first option) with server-side payment confirmation.
- [ ] Test authorization, database policies, order lifecycle, delivery and refunds.
- [ ] Deploy to a hosting provider and configure production environment variables.

This starter does not yet implement SMS OTP, M-Pesa, international payments, seller dashboards, order processing or delivery tracking.
