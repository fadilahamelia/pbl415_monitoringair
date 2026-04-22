# Backend Service

Backend untuk sistem monitoring kejernihan air real-time.

## Tanggung Jawab

- Menerima data sensor turbidity dari perangkat IoT.
- Menyediakan REST API untuk mobile/dashboard.
- Menyimpan data time-series ke database.
- Menyediakan endpoint untuk konsumsi hasil prediksi AI.

## Struktur Singkat

- `src/api/v1/` -> Versi API.
- `src/controllers/` -> Handler request/response.
- `src/services/` -> Logic bisnis.
- `src/repositories/` -> Akses data.
- `src/models/` -> Definisi model data.
- `src/middleware/` -> Middleware HTTP/API.
- `tests/` -> Unit dan integration test.
