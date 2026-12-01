<div align="center">
  <img src="./assets/elkingtech_logo.jpg" alt="ElKing Tech Solutions Logo" width="480" />

  # [ElKing Tech] iOS System Sounds — Temp Root Safe

  **Rey absoluto del sistema de tu equipo.**

  [![Version](https://img.shields.io/badge/Version-v1.0.0-00E5FF?style=for-the-badge)](https://github.com/Elkin151123/ElKingTech-iOSSounds-TempRoot/releases)
  [![Audio](https://img.shields.io/badge/37%20Sonidos-OGG%20iOS-D4AF37?style=for-the-badge)](#)
  [![Risk](https://img.shields.io/badge/Riesgo-Cero%20Bootloop-00E676?style=for-the-badge)](#)
  [![Telegram](https://img.shields.io/badge/Telegram-ElKingTechSolutions-26A5E4?style=for-the-badge&logo=telegram)](https://t.me/ElKingTechSolutions)

  *Desarrollado por **Elkin Wilson Alejandro Dominguez (ELKIN)** — Santa Elena, Ecuador*

  [🇪🇸 Español](#-español) • [🇬🇧 English](#-english)
</div>

<p align="center">
  <img src="./assets/preview_iossounds_v100.png" alt="ElKing iOSSounds v1.0.0 Preview" width="100%" />
</p>

---

## 🇪🇸 Español

Módulo **100% systemless, ultraligero (~550 KB) y cero bootloop** desarrollado por **ElKing Tech Solutions** para llevar los **37 sonidos del sistema de iOS** a Android 12–16 en **Root Temporal** (**DirtyFrag / DFRoot**, **KernelSU / Next**, **BakaSU**, **SukiSU**, **APatch** y **Magisk**).

Completa el trío estético junto a [**ElKingTech-iOS-Emoji-TempRoot**](https://github.com/Elkin151123/ElKingTech-iOS-Emoji-TempRoot) y [**ElKingTech-SFPro-TempRoot**](https://github.com/Elkin151123/ElKingTech-SFPro-TempRoot).

### ¿Qué sonidos incluye?
* **Interfaz y sistema (UI):** Bloqueo (`Lock`), desbloqueo (`Unlock`), inicio y fin de carga (cable e inalámbrica), batería baja, toques (`Effect_Tick`), volumen, NFC, captura de pantalla y obturador/video de cámara.
* **Teclado:** Tecla estándar, barra espaciadora, borrar, Enter e inválido.
* **Selector de Ajustes → Sonido:** Tonos de llamada (`IOSDefaultRingtone`, `IOSReflection`, `IOSSashimi`), notificaciones (`IOSDefaultMessageNotification`, `IOSNewMail`, `IOSSentMessage`, `IOSCalendarAlert`, `IOSReminderAlert`, etc.) y alarmas (`IOSDefaultAlarm`, `IOSBedtimeAlarm`, `IOSNightstandAlarm`).

### ¿Por qué es 100% seguro para Root Temporal?
* **Solo archivos `.ogg` válidos (`OggS`):** No toca código del framework, no usa Xposed, no cambia `ro.product.*` y no borra nada en `/data`.
* **Compatible con particiones `/product` y `/system_ext`:** Usa *hardlinks* en `/system/media/audio/` y `mount -o bind` temporal en RAM sobre `/product/media/audio/ui/` y `/system_ext/media/audio/ui/` (ideal para Tecno HiOS, Infinix XOS, Samsung One UI, HyperOS y AOSP).
* **Reversible al 100%:** Un reinicio completo sin root temporal restaura tus sonidos de fábrica.

### Guía de Instalación
1. En **KernelSU / BakaSU / SukiSU**, asegúrate de tener instalado **un único** metamódulo de montaje (`Mountify`, `meta-overlayfs`, `magic_mount_rs` o `Hybrid Mount`).
2. Descarga `ElKingTech-iOSSounds-TempRoot_v1.0.0.zip` desde [**Releases**](https://github.com/Elkin151123/ElKingTech-iOSSounds-TempRoot/releases).
3. Instala desde tu gestor → **Módulos** → **Instalar desde almacenamiento**.
4. Realiza un **Soft Reboot** (root temporal) o **Reinicio normal** (root permanente).
5. En **Ajustes → Sonido y vibración**, activa los sonidos de bloqueo/carga/toque y elige los nuevos tonos `IOS*` para llamadas, notificaciones y alarmas.

### Verificar Firma de Marca (Opcional)
```sh
getprop | grep elkingtech
```

---

## 🇬🇧 English

A **100% systemless, ultra-lightweight (~550 KB), zero-bootloop** module developed by **ElKing Tech Solutions** that brings **37 iOS system sounds** to Android 12–16 on **Temporary Root** (**DirtyFrag / DFRoot**, **KernelSU / Next**, **BakaSU**, **SukiSU**, **APatch**, and **Magisk**).

Completes the iOS aesthetic trio alongside [**ElKingTech-iOS-Emoji-TempRoot**](https://github.com/Elkin151123/ElKingTech-iOS-Emoji-TempRoot) and [**ElKingTech-SFPro-TempRoot**](https://github.com/Elkin151123/ElKingTech-SFPro-TempRoot).

### Included Audio Pack
* **System UI:** Lock, Unlock, Wired/Wireless Charging, Low Battery, Touch Tick, Volume step, NFC, Screenshot, Camera Shutter & Video Record/Stop.
* **Keyboard:** Standard key, Spacebar, Delete, Return & Invalid key.
* **Sound Settings Picker:** Ringtones (`IOSDefaultRingtone`, `IOSReflection`, `IOSSashimi`), Notifications (`IOSDefaultMessageNotification`, `IOSNewMail`, `IOSSentMessage`, `IOSCalendarAlert`, `IOSReminderAlert`, etc.), and Alarms (`IOSDefaultAlarm`, `IOSBedtimeAlarm`, `IOSNightstandAlarm`).

### Why is it 100% Temp-Root Safe?
* **Pure valid `.ogg` audio files (`OggS`):** Zero framework hooks, zero Xposed dependencies, zero `ro.product.*` spoofing, and zero permanent `/data` writes.
* **SAR `/product` & `/system_ext` ready:** Uses hardlinks under `/system/media/audio/` plus temporary RAM `mount -o bind` over `/product/media/audio/ui/` and `/system_ext/media/audio/ui/` (Tecno HiOS, Infinix XOS, Samsung One UI, HyperOS, AOSP).
* **Fully reversible:** A normal full reboot without temp root cleanly restores stock sounds.

### Installation Guide
1. On **KernelSU / BakaSU / SukiSU**, ensure **one** mounting metamodule is active (`Mountify`, `meta-overlayfs`, `magic_mount_rs`, or `Hybrid Mount`).
2. Download `ElKingTech-iOSSounds-TempRoot_v1.0.0.zip` from [**Releases**](https://github.com/Elkin151123/ElKingTech-iOSSounds-TempRoot/releases).
3. Flash via Root Manager → **Modules** → **Install from storage**.
4. Perform a **Soft Reboot** (temp root) or **Normal Reboot** (permanent root).
5. Enable lock/charging/touch sounds in **Settings → Sound & vibration**, and pick the new `IOS*` ringtones, notifications, and alarms.

### Verify Brand Signature (Optional)
```sh
getprop | grep elkingtech
```

---

## Canal Oficial / Official Channel
* **Telegram:** [t.me/ElKingTechSolutions](https://t.me/ElKingTechSolutions)
