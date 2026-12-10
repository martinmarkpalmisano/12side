BEGIN;
UPDATE public.spots SET region = 'Canary Islands' WHERE country = 'Spain' AND region = 'Gran Canaria';
UPDATE public.spots SET region = 'Apulia' WHERE country = 'Italy' AND region = 'Puglia';
COMMIT;
