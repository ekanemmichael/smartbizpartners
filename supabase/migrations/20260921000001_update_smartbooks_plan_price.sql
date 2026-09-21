-- Drop the monthly fee from ₦20,000 to ₦5,000.
-- paystack-checkout charges whatever is in subscription_plans, so this is the source of truth.
-- No unique constraint exists on subscription_plans.name, so update-then-insert-if-missing is used
-- instead of an upsert to stay idempotent.

UPDATE public.subscription_plans SET price = 5000, currency = 'NGN' WHERE name = 'SmartBooks';

INSERT INTO public.subscription_plans (name, price, currency, features, access_level)
SELECT 'SmartBooks', 5000, 'NGN', '[]'::jsonb, 1
WHERE NOT EXISTS (SELECT 1 FROM public.subscription_plans WHERE name = 'SmartBooks');
