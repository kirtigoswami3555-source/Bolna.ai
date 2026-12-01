CREATE TABLE IF NOT EXISTS appointments (
 id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 customer_name text NOT NULL,
 phone_number text UNIQUE NOT NULL,
 appointment_time timestamptz NOT NULL,
 appointment_status text NOT NULL DEFAULT 'Pending',
 call_status text,
 call_summary text,
 transcript text,
 call_duration numeric,
 total_call_cost numeric,
 call_id text,
 updated_at timestamptz DEFAULT now()
);
ALTER TABLE appointments ENABLE ROW LEVEL SECURITY;
INSERT INTO appointments (customer_name,phone_number,appointment_time)
VALUES ('Test Customer','+919000000001',now()+interval '1 day')
ON CONFLICT (phone_number) DO NOTHING;
SELECT * FROM appointments;
