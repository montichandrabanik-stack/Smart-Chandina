-- Supabase Schema for Smart Chandina

-- 1. Services Table
CREATE TABLE public.services (
  id text PRIMARY KEY,
  title text NOT NULL,
  description text,
  content text,
  statistics jsonb DEFAULT '[]'::jsonb,
  "quickNote" text,
  "iconUrl" text,
  "pdfUrl" text,
  "pdfName" text,
  categories jsonb DEFAULT '[]'::jsonb,
  items jsonb DEFAULT '[]'::jsonb
);

-- 2. Settings Table (for at_a_glance, branding, dashboard_services, banner)
CREATE TABLE public.settings (
  id text PRIMARY KEY,
  data jsonb NOT NULL DEFAULT '{}'::jsonb
);

-- 3. Hotlines Table
CREATE TABLE public.hotlines (
  id text PRIMARY KEY,
  title text NOT NULL,
  num text NOT NULL,
  color text NOT NULL
);

-- 4. Submissions Table
CREATE TABLE public.submissions (
  id text PRIMARY KEY,
  "serviceId" text NOT NULL,
  item jsonb NOT NULL,
  "submittedAt" timestamp with time zone,
  status text NOT NULL DEFAULT 'pending',
  "submittedBy" text
);

-- 5. Service Attachments Table (for storing pdfs/images base64)
CREATE TABLE public.service_attachments (
  id text PRIMARY KEY,
  data text NOT NULL
);

-- Setup Row Level Security (RLS)
-- For this app, we will initially allow public read/write to mimic the current Firebase setup.
-- You can tighten these policies later in the Supabase Dashboard.

ALTER TABLE public.services ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.settings ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.hotlines ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.submissions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.service_attachments ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Enable public read access for services" ON public.services FOR SELECT USING (true);
CREATE POLICY "Enable public write access for services" ON public.services FOR ALL USING (true) WITH CHECK (true);

CREATE POLICY "Enable public read access for settings" ON public.settings FOR SELECT USING (true);
CREATE POLICY "Enable public write access for settings" ON public.settings FOR ALL USING (true) WITH CHECK (true);

CREATE POLICY "Enable public read access for hotlines" ON public.hotlines FOR SELECT USING (true);
CREATE POLICY "Enable public write access for hotlines" ON public.hotlines FOR ALL USING (true) WITH CHECK (true);

CREATE POLICY "Enable public read access for submissions" ON public.submissions FOR SELECT USING (true);
CREATE POLICY "Enable public write access for submissions" ON public.submissions FOR ALL USING (true) WITH CHECK (true);

CREATE POLICY "Enable public read access for service_attachments" ON public.service_attachments FOR SELECT USING (true);
CREATE POLICY "Enable public write access for service_attachments" ON public.service_attachments FOR ALL USING (true) WITH CHECK (true);
