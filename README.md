# Penerapan Metode RAG pada Chatbot AI untuk Layanan Front Office di Sanctoo Suites & Villas

![PostgreSQL](https://img.shields.io/badge/PostgreSQL_17-pgvector_3072d-336791?style=flat-square&logo=postgresql&logoColor=white)
![n8n](https://img.shields.io/badge/Automation-n8n_Self--Hosted-EA4B71?style=flat-square&logo=n8n&logoColor=white)
![Google Gemini](https://img.shields.io/badge/LLM_%26_Embedding-Google_Gemini-4285F4?style=flat-square&logo=googlegemini&logoColor=white)
![Docker](https://img.shields.io/badge/Deployment-Docker_%2B_Caddy_HTTPS-2496ED?style=flat-square&logo=docker&logoColor=white)

Repositori ini memuat artefak lengkap penelitian skripsi—mencakup naskah laporan, skema serta cadangan basis data vektor (`pgvector`), alur kerja otomasi (`n8n`), skrip pengujian evaluasi (`Hit@k`, `MRR`, dan `RAGAS`), konfigurasi kontainer (`Docker`), serta kode antarmuka *widget* percakapan—untuk pengembangan asisten virtual berbasis **Retrieval-Augmented Generation (RAG)** pada layanan informasi Front Office **Sanctoo Suites & Villas** (Ubud, Bali).

<p align="center">
  <img src="assets/demo-chatbot.jpg" alt="Tampilan Antarmuka Website dan Floating Chat Widget Sanctoo Suites & Villas" width="880"><br>
  <em>Tampilan antarmuka landing page dan floating chat widget dwibahasa pada Sanctoo Suites & Villas</em>
</p>

## Identitas Penelitian
* **Penulis:** Syamsuddin (NIM: 2201010029) — Program Studi Informatika, Institut Bisnis dan Teknologi Indonesia (INSTIKI), Denpasar (2026)
* **Dosen Pembimbing I:** Dr. I Gede Totok Suryawan, S.Kom., M.T.
* **Dosen Pembimbing II:** Maria Osmunda Eawea Monny, S.Pd., M.Hum.

---

## Tautan Cepat & Artefak Penelitian
* **Live Demo Website & Chatbot (HTTPS):** [https://43.157.205.202.sslip.io](https://43.157.205.202.sslip.io)
* **Naskah Laporan Skripsi (PDF):** [`docs/SKRIPSI.pdf`](docs/SKRIPSI.pdf)
* **Dataset Knowledge Base (1.301 Q&A):** [`frontend/knowledge_base_sanctoo.csv`](frontend/knowledge_base_sanctoo.csv)
* **Dataset & Hasil Pengujian 120 Soal:** [`pengujian/dataset_120_pertanyaan.csv`](pengujian/dataset_120_pertanyaan.csv) | [`pengujian/`](pengujian/)

---

## Arsitektur & Alur Kerja Sistem

```text
Google Sheets (Knowledge_Base) ──► n8n Workflow 1 (Batch 50 + Gemini Embedding) ──► PostgreSQL (pgvector 3072-d)
                                                                                              │
Pengunjung Website (WordPress Widget) ──► Caddy (HTTPS) ──► n8n Workflow 2 & 3 (RAG) ─────────┘
                                                                  │
                                             ┌────────────────────┴────────────────────┐
                                             ▼                                         ▼
                                   Google Gemini Flash-Lite               Google Sheets (Chat_Log)
```

1. **Knowledge Base & Logging:** Google Spreadsheet (`Knowledge_Base`, `Summary_Dashboard`, `Chat_Log`, dan `Chat_Log_Retrieval_Wajib`) memuat **1.301 pasangan tanya-jawab atomik dwibahasa** (651 Bahasa Indonesia & 650 Bahasa Inggris) pada 7 kategori (`greeting`, `general_info`, `room`, `facilities`, `services`, `experience`, dan `policy`).
2. **Vector Database:** PostgreSQL 17 dengan ekstensi `pgvector` (dimensi vektor **3.072**) yang di-hosting secara mandiri (*self-hosted*) di dalam Docker dan dikelola melalui Adminer.
3. **Workflow Automation (n8n):**
   * *Workflow 1 (`01_sync_dataset_sheets_to_postgres.json`):* Sinkronisasi otomatis dari Google Sheets ke PostgreSQL dengan *Loop Over Items* (50 baris/iterasi), embedding `gemini-embedding-001`, dan kueri *upsert* (`ON CONFLICT (id) DO UPDATE`).
   * *Workflow 2 (`02_sanctoo_chatbot_rag.json`):* Arsitektur utama berbasis *AI Agent* dengan pencarian semantik *Cosine Similarity* (`Postgres PGVector Store`), memori percakapan (*Simple Memory*), serta *guardrails* kontak resmi Front Office.
   * *Workflow 3 (`03_sanctoo_chatbot_retrieval_wajib.json`):* Arsitektur pembanding menggunakan *Question and Answer Chain* dan *Vector Store Retriever* yang mewajibkan pengambilan dokumen konteks sebelum generasi jawaban untuk pengujian 120 soal.
4. **Frontend & Reverse Proxy:** *Floating chat widget* (*Glassmorphism UI*) pada WordPress yang dilayani melalui *reverse proxy* Caddy dengan sertifikat SSL otomatis (HTTPS).

---

## Peta File (Navigasi Repositori)

```text
.
├── assets/demo-chatbot.jpg                                 # Tangkapan layar antarmuka website & widget chatbot
├── database/
│   ├── schema.sql                                  # Skema PostgreSQL + pgvector, tabel 6 kolom, & match_documents
│   └── backup_knowledge_base_sanctoo.sql           # Cadangan penuh pg_dump (1.301 baris + vektor 3.072 dimensi)
├── deployment/
│   ├── docker-compose.yml                          # Orkestrasi kontainer (postgres, adminer, n8n, mariadb, wordpress, caddy)
│   ├── Caddyfile                                   # Konfigurasi reverse proxy & SSL otomatis (HTTPS)
│   └── .env.example                                # Templat variabel environment server VPS
├── docs/
│   ├── SKRIPSI.pdf                                 # Naskah laporan skripsi final (PDF)
│   └── SKRIPSI.docx                                # Naskah laporan skripsi final (Word)
├── frontend/
│   ├── chatbot-widget.html                         # Kode sumber floating chat widget (HTML, CSS Glassmorphism, Fetch API)
│   ├── knowledge_base_sanctoo.csv                  # Dataset utama (1.301 Q&A: 651 ID & 650 EN pada 7 kategori)
│   ├── summary_dashboard_sanctoo.csv               # Ringkasan statistik dataset per kategori & bahasa
│   └── chat_log_sanctoo.csv                        # Sampel log riwayat percakapan sistem
├── pengujian/
│   ├── dataset_120_pertanyaan.csv                  # Dataset 120 skenario uji (70 Faktual, 20 Gabungan, 15 Out-of-Domain, 15 Unanswerable)
│   ├── uji_dan_evaluasi_120_soal.py                # Skrip otomatis pengujian webhook & kalkulasi Hit@k, MRR, dan RAGAS
│   └── uji_ragas.py                                # Skrip evaluasi RAGAS otomatis ke Google Sheets
├── workflows/
│   ├── 01_sync_dataset_sheets_to_postgres.json     # Alur kerja n8n sinkronisasi Google Sheets ke PostgreSQL
│   ├── 02_sanctoo_chatbot_rag.json                 # Alur kerja n8n AI Agent RAG utama
│   └── 03_sanctoo_chatbot_retrieval_wajib.json     # Alur kerja n8n RAG dengan retrieval wajib (pembanding)
├── .gitignore                                      # Pengecualian file kredensial sensitif (.env, service_account.json)
└── README.md                                       # Dokumentasi utama repositori
```

---

## Parameter Utama Sistem

| Komponen / Parameter | Konfigurasi | Keterangan |
| :--- | :--- | :--- |
| **Model Embedding** | `models/gemini-embedding-001` | Dimensi vektor **3.072**, *batching* sinkronisasi 50 baris/iterasi |
| **Model Bahasa (LLM)** | `gemini-flash-lite-latest` | Generasi jawaban dwibahasa (Indonesia & Inggris) berbasis konteks |
| **Basis Data Vektor** | PostgreSQL 17 + `pgvector` | Struktur 6 kolom identik Spreadsheet + kolom otomatis `content` & `metadata` |
| **Metode Retrieval** | *Cosine Similarity* (`<=>`) | Fungsi `match_documents` mengambil konteks teratas (`top-k` 4–5) |
| **Memori Percakapan** | *Simple Memory* (n8n) | Mempertahankan konteks percakapan lanjutan per `sessionId` |
| **Infrastruktur VPS** | Ubuntu 24.04 LTS (2 vCPU, 2 GB RAM) | *Self-hosted* Docker Compose + Caddy Reverse Proxy (HTTPS) |

---

## Ringkasan Hasil Evaluasi

| Tahapan Pengujian | Indikator / Metrik | Hasil | Keterangan |
| :--- | :--- | :--- | :--- |
| **Black Box Testing** | 8 Skenario Fungsional Utama | **100% Valid** | Sapaan, RAG dwibahasa, memori sesi, *fallback*, *auto-sync*, dan *logging* |
| **Uji 120 Skenario** | 70 Faktual, 20 Gabungan, 15 *Out-of-Domain*, 15 *Unanswerable* | **Terkendali** | Evaluasi komparatif dengan metrik *Hit@k*, *MRR*, dan *RAGAS* serta *guardrails* kontak resmi |
| **RAGAS Assessment** | *Faithfulness* / *Context Precision* / *Answer Relevancy* | **0,98** | *Faithfulness*: 1,00 \| *Context Precision*: 0,98 \| *Answer Relevancy*: 0,96 |
| **Usabilitas (Skala Likert)** | 14 Pernyataan × 20 Responden (11 Staf, 9 Tamu) | **98,57%** | Skor total 1.380 / 1.400 (**Kategori Sangat Layak**) |

---

## Panduan Replikasi (*Setup*)

1. **Jalankan Layanan Kontainer (Docker):**
   ```bash
   cd deployment
   cp .env.example .env   # Sesuaikan kredensial database dan domain host
   docker compose up -d
   ```
2. **Pulihkan Skema & 1.301 Data Vektor PostgreSQL:**
   ```bash
   docker exec -i sanctoo_postgres psql -U sanctoo_admin -d sanctoo_rag < ../database/backup_knowledge_base_sanctoo.sql
   ```
3. **Impor Workflow n8n & Pasang Widget Frontend:**
   * Buka dashboard n8n (`https://n8n.43.157.205.202.sslip.io`), tautkan kredensial **Postgres**, **Google Sheets**, dan **Google Gemini API**, impor berkas `.json` dari folder `workflows/`, lalu klik **Publish**.
   * Pasang kode dari `frontend/chatbot-widget.html` pada WordPress dan arahkan `webhookUrl` ke *Production URL* node *Chat Trigger*.
