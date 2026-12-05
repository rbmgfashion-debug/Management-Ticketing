-- ============================================================================
-- SCHEMA DATABASE SUPABASE (POSTGRESQL) - MANAGEMENT TICKETING RSK
-- PT RSK Solusi Digital
-- ============================================================================

-- 1. Tabel Master Kategori & KPI SLA
CREATE TABLE IF NOT EXISTS public.master_kategori (
  kode TEXT PRIMARY KEY,
  nama_kategori TEXT NOT NULL UNIQUE,
  kpi_jam NUMERIC(6,2) NOT NULL DEFAULT 2
);

-- 2. Tabel Master Teknisi & CS
CREATE TABLE IF NOT EXISTS public.master_teknisi (
  id_teknisi SERIAL PRIMARY KEY,
  nama_teknisi TEXT NOT NULL UNIQUE,
  aktif BOOLEAN NOT NULL DEFAULT TRUE
);

-- 3. Tabel Utama Tiket Operasional
CREATE TABLE IF NOT EXISTS public.tickets (
  id BIGSERIAL PRIMARY KEY,
  no_urut INTEGER,
  id_tiket TEXT NOT NULL UNIQUE,
  nama_pelanggan TEXT NOT NULL,
  id_pelanggan TEXT,
  waktu_lapor TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  dikirim_oleh TEXT DEFAULT 'PELANGGAN',
  area TEXT NOT NULL,
  keluhan_pelanggan TEXT NOT NULL,
  root_cause TEXT,
  solusi TEXT,
  material_kabel_dc NUMERIC(10,2) DEFAULT 0,
  prioritas TEXT DEFAULT 'MEDIUM',
  penugasan_kepada TEXT,
  status TEXT NOT NULL DEFAULT 'OPEN',
  tanggal_selesai TIMESTAMPTZ,
  keterangan TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 4. Tabel Pengaturan WhatsApp Gateway (Wablas / Fonnte) & PIN Admin
CREATE TABLE IF NOT EXISTS public.app_settings (
  id INTEGER PRIMARY KEY DEFAULT 1,
  wa_enabled BOOLEAN NOT NULL DEFAULT TRUE,
  wa_provider TEXT NOT NULL DEFAULT 'WABLAS',
  wablas_domain TEXT NOT NULL DEFAULT 'https://solo.wablas.com',
  wa_token TEXT DEFAULT '',
  wa_group_id TEXT DEFAULT '',
  admin_pin TEXT NOT NULL DEFAULT '123456',
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  CONSTRAINT single_row CHECK (id = 1)
);

INSERT INTO public.app_settings (id, wa_enabled, wa_provider, wablas_domain, admin_pin)
VALUES (1, TRUE, 'WABLAS', 'https://solo.wablas.com', '123456')
ON CONFLICT (id) DO NOTHING;

-- 5. Index untuk pencarian dan filter cepat
CREATE INDEX IF NOT EXISTS idx_tickets_status ON public.tickets(status);
CREATE INDEX IF NOT EXISTS idx_tickets_area ON public.tickets(area);
CREATE INDEX IF NOT EXISTS idx_tickets_teknisi ON public.tickets(penugasan_kepada);
CREATE INDEX IF NOT EXISTS idx_tickets_waktu ON public.tickets(waktu_lapor DESC);

-- 6. Aktifkan Row Level Security (RLS) dengan akses penuh untuk aplikasi
ALTER TABLE public.master_kategori ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.master_teknisi ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.tickets ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.app_settings ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Allow all kategori" ON public.master_kategori FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all teknisi" ON public.master_teknisi FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all tickets" ON public.tickets FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all settings" ON public.app_settings FOR ALL USING (true) WITH CHECK (true);
