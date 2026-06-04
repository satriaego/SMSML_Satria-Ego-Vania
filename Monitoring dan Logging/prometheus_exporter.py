#!/usr/bin/env python3
import time
import requests
from prometheus_client import start_http_server, Gauge

print("============================================================")
print("  PROMETHEUS EXPORTER PEEK (PORT 8000)")
print("============================================================")

start_http_server(8000)
print("[INFO] Server Exporter berjalan di http://localhost:8000/metrics")

MLSERVER_HEALTH = Gauge('custom_mlserver_health_status', 'Status kesehatan MLServer (1=Sehat, 0=Mati)')

TARGET_URL = "http://localhost:8080/v2/models/Eksperimen_SML_Satria_Ego_Vania"

while True:
    try:
        response = requests.get(TARGET_URL, timeout=2)
        
        if response.status_code == 200:
            print(f"[{time.strftime('%T')}] 🟢 MLServer Sehat. Mengirim metrik status: 1")
            MLSERVER_HEALTH.set(1)
        else:
            print(f"[{time.strftime('%T')}] 🟡 MLServer merespon tapi error. Mengirim metrik status: 0")
            MLSERVER_HEALTH.set(0)
            
    except requests.exceptions.RequestException:
        print(f"[{time.strftime('%T')}] 🔴 MLServer Mati/Tidak Terjangkau! Mengirim metrik status: 0")
        MLSERVER_HEALTH.set(0) 

    time.sleep(5)