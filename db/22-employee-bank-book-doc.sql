-- Migration 22: Tambah kolom foto buku tabungan pegawai & kurir
ALTER TABLE users ADD COLUMN IF NOT EXISTS doc_bank_book_url TEXT;
