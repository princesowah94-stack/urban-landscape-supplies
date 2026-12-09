-- api/square-webhook.js writes square_payment_id when it marks an order paid.
-- The column was never created, so every "paid" update failed and Square kept retrying.
alter table public.orders
  add column if not exists square_payment_id text;
