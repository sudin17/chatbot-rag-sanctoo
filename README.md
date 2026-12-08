# Penerapan Metode RAG pada Chatbot AI untuk Layanan Front Office di Sanctoo Suites & Villas

![PostgreSQL](https://img.shields.io/badge/PostgreSQL_17-pgvector_3072d-336791?style=flat-square)
![n8n](https://img.shields.io/badge/Automation-n8n_Self--Hosted-EA4B71?style=flat-square)
![Gemini](https://img.shields.io/badge/LLM_%26_Embedding-Google_Gemini-4285F4?style=flat-square)
![Docker](https://img.shields.io/badge/Deployment-Docker_%2B_Caddy_HTTPS-2496ED?style=flat-square)

Artefak lengkap penelitian skripsi—mencakup naskah laporan, skema & cadangan database vektor (`pgvector`), alur kerja otomasi (`n8n`), skrip pengujian evaluasi (`Hit@k`, `MRR`, dan `RAGAS`), konfigurasi `Docker`, serta *widget* percakapan—untuk asisten virtual **Retrieval-Augmented Generation (RAG)** pada layanan Front Office **Sanctoo Suites & Villas** (Ubud, Bali).

<p align="center">
  <img src="assets/demo-chatbot.jpg" alt="Antarmuka Website dan Chat Widget Sanctoo Suites & Villas" width="880"><br>
  <em>Tampilan landing page dan floating chat widget dwibahasa pada Sanctoo Suites & Villas</em>
</p>

## Identitas & Tautan Cepat
* **Penulis:** Syamsuddin (NIM: 2201010029) — Prodi Informatika, INSTIKI Denpasar (2026)
* **Pembimbing:** Dr. I Gede Totok Suryawan, S.Kom., M.T. & Maria Osmunda Eawea Monny, S.Pd., M.Hum.
* **Live Demo (HTTPS):** [https://43.157.205.202.sslip.io](https://43.157.205.202.sslip.io)
* **Naskah Skripsi (PDF):** [`docs/SKRIPSI_Sanctoo_RAG.pdf`](docs/SKRIPSI_Sanctoo_RAG.pdf)
* **Dataset (1.301 Q&A) & Uji 120 Soal:** [`frontend/knowledge_base_sanctoo.csv`](frontend/knowledge_base_sanctoo.csv) | [`pengujian/`](pengujian/)

## Arsitektur & Peta Artefak
1. **Sinkronisasi (*Workflow 1*):** Membaca 1.301 Q&A dwibahasa (651 ID & 650 EN pada 7 kategori) dari Google Sheets (`Knowledge_Base`), *batching* per 50 baris (*Loop Over Items*), vektorisasi 3.072 dimensi via `gemini-embedding-001`, dan *upsert* ke PostgreSQL 17 (`pgvector`).
2. **Interaksi RAG (*Workflow 2 & 3*):** *Workflow 2* (`AI Agent` + `Postgres PGVector Store` + `Simple Memory`) sebagai arsitektur utama dan *Workflow 3* (`Question and Answer Chain` dengan *retrieval* wajib sebelum generasi jawaban) sebagai pembanding evaluasi 120 soal, dilengkapi *guardrails* & kontak resmi Front Office (`+62 361 4711222` / WhatsApp).
3. **Navigasi Folder:** `assets/` (gambar antarmuka), `database/` (`schema.sql` & `backup_knowledge_base_sanctoo.sql`), `deployment/` (`docker-compose.yml`, `Caddyfile`, `.env.example`), `docs/` (PDF & DOCX skripsi), `frontend/` (`chatbot-widget.html` & 3 CSV), `pengujian/` (`dataset_120_pertanyaan.csv`, `uji_dan_evaluasi_120_soal.py`, `uji_ragas.py`, & hasil Excel), `workflows/` (file JSON n8n).

## Ringkasan Hasil Evaluasi

| Tahapan Pengujian | Indikator / Metrik | Hasil | Keterangan |
| :--- | :--- | :--- | :--- |
| **Black Box Testing** | 8 Skenario Fungsional Utama | **100% Valid** | RAG, memori sesi, *fallback*, *auto-sync*, dan *logging* |
| **Uji 120 Skenario** | *In-Domain*, *Out-of-Domain*, & *Guardrails* | **100% Terkendali** | Bebas halusinasi pada pertanyaan luar domain & *unanswerable* |
| **RAGAS Assessment** | *Faithfulness* / *Context Precision* / *Answer Relevancy* | **0,98** | `1,00` / `0,98` / `0,96` |
| **Usabilitas (Likert)** | 14 Pernyataan x 20 Responden (11 Staf, 9 Tamu) | **98,57%** | Skor 1.380 / 1.400 (**Sangat Layak**) |
