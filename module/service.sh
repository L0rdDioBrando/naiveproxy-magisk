#!/system/bin/sh

MODDIR=${0%/*}

BIN="$MODDIR/bin/naive"
CONFIG="$MODDIR/config/config.json"
LOG="$MODDIR/naive.log"
PID="$MODDIR/naive.pid"

while [ "$(getprop sys.boot_completed)" != "1" ]; do
  sleep 2
done

if [ ! -x "$BIN" ]; then
  chmod 0755 "$BIN"
fi

if [ ! -f "$BIN" ] || [ ! -f "$CONFIG" ]; then
  echo "NaiveProxy: missing binary or config" >>"$LOG"
  exit 1
fi

if [ -f "$PID" ]; then
  OLD_PID=$(cat "$PID")
  if kill -0 "$OLD_PID" 2>/dev/null; then
    exit 0
  fi
fi

"$BIN" "$CONFIG" >>"$LOG" 2>&1 &

echo $! >"$PID"
