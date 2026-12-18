#!/system/bin/sh

MODDIR=${0%/*}
PID="$MODDIR/naive.pid"
BIN="$MODDIR/bin/naive"
CONFIG="$MODDIR/config/config.json"
LOG="$MODDIR/logs/naive.log"

if [ -f "$PID" ]; then
  OLD_PID=$(cat "$PID")
  kill "$OLD_PID" 2>/dev/null
  rm -f "$PID"
fi

"$BIN" "$CONFIG" >>"$LOG" 2>&1 &

echo $! >"$PID"

echo "NaiveProxy restarted"
