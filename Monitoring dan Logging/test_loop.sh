#!/bin/bash

# Default mode: tetap ada error kelipatan 5 jika tanpa flag
ALL_SUCCESS=false

# Cek apakah ada flag --allsucc yang dimasukkan saat menjalankan skrip
if [ "$1" == "--allsucc" ]; then
    ALL_SUCCESS=true
fi

echo "Memulai simulasi traffic ke MLServer... (Tekan CTRL+C untuk berhenti)"
if [ "$ALL_SUCCESS" = true ]; then
    echo "Mode: 🔥 100% SUKSES SEMUA (No Celah Mode Enabled)"
else
    echo "Mode: 4 Sukses + 1 Eror Sengaja (Jeda 2 Detik)"
fi
echo "----------------------------------------------------------------─"

# Counter untuk menghitung jumlah loop
loop_count=1

while true; do
  # Logika penentu: Jika ALL_SUCCESS=true, lewati trigger error dan langsung masuk ke blok else (sukses)
  if [ "$ALL_SUCCESS" = false ] && [ $((loop_count % 5)) -eq 0 ]; then
    echo -e "\n[$(date +%T)] ⚠️  Mengirimkan REQUEST EROR SENGGALA untuk memicu alert..."

    # Payload dirusak: Nama field diubah jadi 'Salah_Field' dan data dikosongkan []
    curl -X POST http://localhost:8080/v2/models/Eksperimen_SML_Satria_Ego_Vania/infer \
      -H "Content-Type: application/json" \
      -d '{
      "inputs": [
        {"name": "Salah_Field_Biar_Eror", "shape": [1], "datatype": "INT64", "data": []}
      ]
    }'
  else
    echo -e "\n[$(date +%T)] 🟢 Mengirimkan REQUEST SUKSES..."

    # Payload normal bawaan kamu yang sukses
    curl -X POST http://localhost:8080/v2/models/Eksperimen_SML_Satria_Ego_Vania/infer \
      -H "Content-Type: application/json" \
      -d '{
      "inputs": [
        {"name": "Pclass", "shape": [1], "datatype": "INT64", "data": [3]},
        {"name": "Age", "shape": [1], "datatype": "FP64", "data": [22.0]},
        {"name": "SibSp", "shape": [1], "datatype": "INT64", "data": [1]},
        {"name": "Parch", "shape": [1], "datatype": "INT64", "data": [0]},
        {"name": "Fare", "shape": [1], "datatype": "FP64", "data": [7.25]}
      ]
    }'
  fi

  # Menaikkan hitungan loop
  loop_count=$((loop_count + 1))

  # Mengubah jeda tembakan menjadi setiap 2 detik sesuai permintaanmu
  sleep 2
done