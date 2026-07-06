INSERT INTO hotel_bookings (id, org_id, hotel_id, city, checkin_date, checkout_date, amount, status, created_at)
SELECT 
  gen_random_uuid() as id,
  ('{"a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11", "b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22", "c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a33"}'::uuid[])[floor(random()*3)+1] as org_id,
  'HOTEL-' || floor(random()*50+100)::text as hotel_id,
  ('{"delhi", "mumbai", "bengaluru", "goa"}'::text[])[floor(random()*4)+1] as city,
  CURRENT_DATE + (i || ' days')::interval as checkin_date,
  CURRENT_DATE + ((i+3) || ' days')::interval as checkout_date,
  (random() * 8000 + 2000)::numeric(12,2) as amount,
  ('{"CONFIRMED", "PENDING", "CANCELLED"}'::text[])[floor(random()*3)+1] as status,
  NOW() - (random() * 40 || ' days')::interval as created_at
FROM generate_series(1, 100) s(i);

INSERT INTO booking_events (booking_id, event_type, payload, created_at)
SELECT 
  id, 
  'BOOKING_CREATED', 
  jsonb_build_object('event_source', 'web_app', 'trace_id', gen_random_uuid()), 
  created_at 
FROM hotel_bookings 
LIMIT 40;
