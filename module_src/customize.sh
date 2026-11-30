#!/system/bin/sh
# ==============================================================================
# Marca: ElKing Tech Solutions
# Eslogan: Rey absoluto del sistema de tu equipo.
# Desarrollador: Elkin Wilson Alejandro Dominguez (ELKIN)
# Origen: Santa Elena, Ecuador
# Canal Oficial: https://t.me/ElKingTechSolutions
# ==============================================================================

ui_print "**************************************************"
ui_print "              ELKING TECH SOLUTIONS               "
ui_print "      Rey absoluto del sistema de tu equipo.      "
ui_print "**************************************************"
ui_print " "
ui_print "- Autor: ELKIN (Santa Elena, Ecuador)"
ui_print "- Módulo: iOS System Sounds (Temp Root Safe)"
ui_print " "

SRC_AUDIO="$MODPATH/assets/audio"
BASE_AUDIO="$MODPATH/audio"
SYS_AUDIO="$MODPATH/system/media/audio"

if [ ! -d "$SRC_AUDIO/ui" ]; then
  abort "! Faltan los archivos de audio en assets/audio/."
fi

mkdir -p "$BASE_AUDIO" "$SYS_AUDIO/ui" "$SYS_AUDIO/alarms" "$SYS_AUDIO/notifications" "$SYS_AUDIO/ringtones"
mv -f "$SRC_AUDIO"/* "$BASE_AUDIO"/
rm -rf "$MODPATH/assets"

link_audio() {
  ln "$1" "$2" 2>/dev/null || cp -f "$1" "$2"
}

ui_print "- Instalando sonidos iOS (UI, tonos, notificaciones y alarmas)..."
COUNT=0

for cat in alarms notifications ringtones ui; do
  [ -d "$BASE_AUDIO/$cat" ] || continue
  for f in "$BASE_AUDIO/$cat"/*.ogg; do
    [ -f "$f" ] || continue
    fname="$(basename "$f")"
    link_audio "$f" "$SYS_AUDIO/$cat/$fname"
    COUNT=$((COUNT + 1))
  done
done

# Alias OEM adicionales en /system/media/audio/ui (solo si existen en el equipo)
map_alias() {
  src="$1"
  alias_name="$2"
  [ -f "$src" ] || return 0
  if [ -f "/system/media/audio/ui/$alias_name" ] && [ ! -e "$SYS_AUDIO/ui/$alias_name" ]; then
    link_audio "$src" "$SYS_AUDIO/ui/$alias_name"
    COUNT=$((COUNT + 1))
  fi
}

map_alias "$BASE_AUDIO/ui/ChargingStarted.ogg" "WirelessChargingStarted.ogg"
map_alias "$BASE_AUDIO/ui/ChargingStarted.ogg" "WirelessCharging.ogg"
map_alias "$BASE_AUDIO/ui/ChargingStarted.ogg" "Dock.ogg"
map_alias "$BASE_AUDIO/ui/ChargingStopped.ogg" "Undock.ogg"
map_alias "$BASE_AUDIO/ui/camera_click.ogg" "Shutter.ogg"
map_alias "$BASE_AUDIO/ui/VideoRecord.ogg" "Cam_Start.ogg"
map_alias "$BASE_AUDIO/ui/VideoStop.ogg" "Cam_Stop.ogg"
map_alias "$BASE_AUDIO/ui/Effect_Tick.ogg" "TW_Touch.ogg"

# Si /system/product es directorio real (no symlink), espejar UI existentes ahí también
if [ -d "/system/product/media/audio/ui" ] && [ ! -L "/system/product" ]; then
  mkdir -p "$MODPATH/system/product/media/audio/ui"
  for f in "$BASE_AUDIO/ui"/*.ogg; do
    [ -f "$f" ] || continue
    fname="$(basename "$f")"
    if [ -f "/system/product/media/audio/ui/$fname" ] && [ ! -L "/system/product/media/audio/ui/$fname" ]; then
      link_audio "$f" "$MODPATH/system/product/media/audio/ui/$fname"
      COUNT=$((COUNT + 1))
    fi
  done
fi

ui_print "- Archivos de audio mapeados de forma systemless: $COUNT"

set_perm_recursive "$BASE_AUDIO" 0 0 0755 0644
set_perm_recursive "$MODPATH/system" 0 0 0755 0644
chcon -R u:object_r:system_file:s0 "$BASE_AUDIO" "$MODPATH/system" 2>/dev/null

if [ ! -d "/data/adb/metamodule" ]; then
  ui_print "! Aviso: No se detectó un metamódulo en /data/adb/metamodule."
  ui_print "  En KernelSU moderno instala UN metamódulo (Mountify / meta-overlayfs / magic_mount_rs)."
fi

ui_print "- Haz un Soft Reboot para activar los sonidos en la sesión actual."
ui_print "- Abriendo canal oficial: https://t.me/ElKingTechSolutions"

if [ "$BOOTMODE" = "true" ] && command -v am >/dev/null 2>&1; then
  sleep 1
  am start -a android.intent.action.VIEW -d "https://t.me/ElKingTechSolutions" >/dev/null 2>&1 || true
fi
