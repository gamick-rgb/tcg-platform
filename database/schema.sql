
create table customers (
 id uuid primary key default gen_random_uuid(),
 name text,
 email text,
 phone text
);

create table devices (
 id uuid primary key default gen_random_uuid(),
 customer_id uuid,
 device_name text,
 serial text
);

create table repair_tickets (
 id uuid primary key default gen_random_uuid(),
 customer_id uuid,
 device_id uuid,
 issue text,
 status text,
 created_at timestamp default now()
);

create table monitoring_devices (
 id uuid primary key default gen_random_uuid(),
 computer_name text,
 last_seen timestamp
);

create table conflict_events (
 id uuid primary key default gen_random_uuid(),
 region text,
 level text,
 category text,
 created_at timestamp default now()
);
