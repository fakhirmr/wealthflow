-- Logo dompet unggahan pengguna (WealthFlow, 4 Des 2026)
--
-- Untuk bank/e-wallet yang logonya belum tersedia otomatis (mis. bank daerah).
-- Gambar dikecilkan di perangkat pengguna (sisi terpanjang maks. 160 px) dan
-- disimpan sebagai data URL. Kolom kosong = pakai logo otomatis dari nama dompet.
-- Kebijakan RLS tabel wallets yang ada sudah mencakup kolom baru ini.

alter table public.wallets add column if not exists logo text;

-- Batas ukuran supaya data dompet yang dimuat di setiap halaman tetap ringan.
alter table public.wallets drop constraint if exists wallets_logo_ukuran;
alter table public.wallets add constraint wallets_logo_ukuran
  check (logo is null or length(logo) <= 200000);
