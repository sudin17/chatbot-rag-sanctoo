# Penerapan Metode RAG pada Chatbot AI untuk Layanan Front Office di Sanctoo Suites & Villas

Repositori ini memuat artefak lengkap penelitian skripsi—mencakup naskah laporan, skema serta cadangan basis data vektor (`pgvector`), alur kerja otomasi (`n8n`), konfigurasi kontainer (`Docker`), dan kode antarmuka *widget* percakapan—untuk pengembangan asisten virtual berbasis **Retrieval-Augmented Generation (RAG)** pada layanan informasi Front Office **Sanctoo Suites & Villas** (Ubud, Bali).

## Identitas Penelitian
* **Penulis:** Syamsuddin (NIM: 2201010029)
* **Program Studi:** Informatika — Institut Bisnis dan Teknologi Indonesia (INSTIKI), Denpasar (2026)
* **Dosen Pembimbing I:** Dr. I Gede Totok Suryawan, S.Kom., M.T.
* **Dosen Pembimbing II:** Maria Osmunda Eawea Monny, S.Pd., M.Hum.

---

## Arsitektur Sistem

1. **Knowledge Base & Logging:** Google Spreadsheet (`Knowledge_Base`, `Summary_Dashboard`, dan `Chat_Log`) berisi **1.301 pasangan tanya-jawab atomik dwibahasa** (651 Bahasa Indonesia & 650 Bahasa Inggris) pada 7 kategori (`greeting`, `general_info`, `room`, `facilities`, `services`, `experience`, dan `policy`).
2. **Vector Database:** PostgreSQL 17 dengan ekstensi `pgvector` (dimensi vektor **3.072**) yang di-hosting secara mandiri (*self-hosted*) pada Docker dan dikelola melalui Adminer.
3. **Workflow Automation (n8n):**
   * *Workflow 1 (`01_sync_dataset_sheets_to_postgres.json`):* Membaca data dari Google Sheets, melakukan *batching* per 50 baris (*Loop Over Items*), mengonversi teks menjadi vektor 3.072 dimensi melalui API `gemini-embedding-001`, dan menyimpannya ke PostgreSQL dengan kueri *upsert* (`ON CONFLICT DO UPDATE`).
   * *Workflow 2 (`02_sanctoo_chatbot_rag.json`):* Menangkap pesan dari *webhook* widget, melakukan pencarian kemiripan semantik (*Cosine Similarity*) pada `Postgres PGVector Store`, menjaga konteks sesi dengan *Simple Memory*, menghasilkan jawaban natural dengan **Google Gemini** disertai *system prompt guardrails* & kontak *fallback* resmi Front Office, serta mencatat riwayat percakapan otomatis ke Google Sheets.
4. **Frontend & Reverse Proxy:** *Floating chat widget* (*Glassmorphism UI*) pada WordPress yang dilayani melalui *reverse proxy* Caddy dengan sertifikat SSL otomatis (HTTPS).

---

## Ringkasan Hasil Evaluasi

| Tahapan Pengujian | Indikator / Metrik | Hasil | Keterangan |
| :--- | :--- | :---: | :--- |
| **Black Box Testing** | 8 Skenario Fungsional Utama | **100% Valid** | Sapaan, RAG dwibahasa, memori sesi, *fallback*, *auto-sync*, dan *logging* berjalan sesuai rancangan |
| **Uji Relevansi & Latensi** | 10 Skenario *In-Domain* & *Out-of-Domain* | **100% Sesuai** | Bebas halusinasi pada pertanyaan jebakan di luar domain hotel |
| **RAGAS Assessment** | *Faithfulness* / *Context Precision* / *Answer Relevancy* | **0,98** | *Faithfulness*: `1,00` \| *Context Precision*: `0,98` \| *Answer Relevancy*: `0,96` |
| **Usabilitas (Skala Likert)** | 14 Pernyataan × 20 Responden (11 Staf, 9 Tamu) | **98,57%** | Skor total 1.380 / 1.400 (**Kategori Sangat Layak**) |
