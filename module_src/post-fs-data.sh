#!/system/bin/sh
# ==============================================================================
# Marca: ElKing Tech Solutions
# Eslogan: Rey absoluto del sistema de tu equipo.
# Desarrollador: Elkin Wilson Alejandro Dominguez (ELKIN)
# Origen: Santa Elena, Ecuador
# Canal Oficial: https://t.me/ElKingTechSolutions
# ==============================================================================
# post-fs-data.sh - Bind-mount temporal en RAM para /product y /system_ext audio UI

MODDIR="${0%/*}"
UI_SRC="$MODDIR/audio/ui"

[ -d "$UI_SRC" ] || exit 0

bind_if_exists() {
  src="$1"
  dst="$2"
  [ -f "$src" ] && [ -f "$dst" ] && [ ! -L "$dst" ] || return 0
  mount -o bind "$src" "$dst" 2>/dev/null
}

for target_dir in /product/media/audio/ui /system_ext/media/audio/ui; do
  [ -d "$target_dir" ] || continue

  for f in "$UI_SRC"/*.ogg; do
    [ -f "$f" ] || continue
    fname="$(basename "$f")"
    bind_if_exists "$f" "$target_dir/$fname"
  done

  bind_if_exists "$UI_SRC/ChargingStarted.ogg" "$target_dir/WirelessChargingStarted.ogg"
  bind_if_exists "$UI_SRC/ChargingStarted.ogg" "$target_dir/WirelessCharging.ogg"
  bind_if_exists "$UI_SRC/ChargingStarted.ogg" "$target_dir/Dock.ogg"
  bind_if_exists "$UI_SRC/ChargingStopped.ogg" "$target_dir/Undock.ogg"
  bind_if_exists "$UI_SRC/camera_click.ogg" "$target_dir/Shutter.ogg"
  bind_if_exists "$UI_SRC/VideoRecord.ogg" "$target_dir/Cam_Start.ogg"
  bind_if_exists "$UI_SRC/VideoStop.ogg" "$target_dir/Cam_Stop.ogg"
  bind_if_exists "$UI_SRC/Effect_Tick.ogg" "$target_dir/TW_Touch.ogg"
done
