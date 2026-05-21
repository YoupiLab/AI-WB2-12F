# AI-WB2-12F — BLE Slave (UART + DHT11)

Firmware embarqué pour le module **AI-WB2-12F** (BL602/BL604) combinant :
- Communication **BLE** (Bluetooth Low Energy) en mode esclave
- Réception de données via **UART**
- Lecture de température et humidité via capteur **DHT11**

---

## 📦 Fonctionnalités

| Fonctionnalité | Description |
|---|---|
| BLE Slave | Envoie des notifications BLE via `UUID1_SendNotify` |
| UART (pin TX:16 / RX:7) | Reçoit des données série et les retransmet en BLE |
| DHT11 | Lit température (°C) et humidité (%) toutes les 2 secondes |
| FreeRTOS | Gestion multi-tâches (TaskUart, TaskDHT11, proc_main_entry) |

---

## 🔧 Matériel requis

- Module **AI-WB2-12F** (BL602/BL604)
- Capteur **DHT11**
- Câble USB-UART (115200 baud)

---

## 🔌 Brochage

| Signal | Pin |
|---|---|
| UART TX | 16 |
| UART RX | 7 |
| DHT11 DATA | selon `driver_dht11_basic` |

---

## 🗂️ Structure du code

```
ble_slave/
├── main.c               # Point d'entrée, création des tâches FreeRTOS
├── ble_interface.h      # Interface BLE (UUID1_SendNotify)
├── driver_dht11_basic.h # Driver DHT11
└── ...
```

---

## ⚙️ Tâches FreeRTOS

### `TaskUart` (priorité 15)
- Initialise l'UART à 115200 baud
- Lit les données reçues toutes les 50 ms
- Envoie les données reçues via notification BLE

### `TaskDHT11` (priorité 15)
- Lit la température et l'humidité du DHT11 toutes les 2 secondes
- Formate le message : `Temp: XX.XX C, Hum: XX%`
- Envoie le message via notification BLE et log série

### `proc_main_entry` (priorité 15)
- Démarre la stack BLE via `apps_ble_start()`
- Se supprime après initialisation

---

## 🚀 Compilation & Flash

Ce projet est basé sur le SDK **Bouffalo Lab** (bl_iot_sdk).

```bash
# Compiler
make

# Flasher
make flash
```

> Assurez-vous d'avoir le SDK bl_iot_sdk correctement configuré dans votre environnement.

---

## 📡 Utilisation BLE

Une fois flashé, le module se comporte en **périphérique BLE esclave**.  
Connectez-vous avec une application BLE (ex: **nRF Connect**) pour recevoir les notifications :
- Données UART reçues
- Données température/humidité du DHT11

---

## 📝 Licence

Projet open-source — YoupiLab
