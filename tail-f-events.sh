LATEST_ID=$(sqlite3 -list 'file:db.sqlite3?mode=ro' "SELECT MAX(id) FROM t;")
LATEST_ID=${LATEST_ID:-0}
N=30
sqlite3 -json 'file:db.sqlite3?mode=ro' "SELECT json FROM (SELECT id,json FROM t WHERE id <= ${LATEST_ID} ORDER BY id DESC LIMIT ${N}) ORDER BY id ASC;" | jq -r '.[].json'
INTERVAL_SECONDS=1
while :; do
  COUNT=$(sqlite3 'file:db.sqlite3?mode=ro' "SELECT COUNT(*) FROM t WHERE id > ${LATEST_ID};")
  COUNT=${COUNT:-0}
  if [[ -n $DEBUG ]]; then echo "LATEST_ID: $LATEST_ID, COUNT: $COUNT" >&2; fi
  if [ $COUNT -gt 0 ]; then
    NEW_LATEST_ID=$(sqlite3 -list 'file:db.sqlite3?mode=ro' "SELECT MAX(id) FROM t;")
    sqlite3 -json 'file:db.sqlite3?mode=ro' "SELECT json FROM t WHERE id > ${LATEST_ID} AND id <= ${NEW_LATEST_ID} ORDER BY id ASC;" | jq -r '.[].json'
    LATEST_ID=$NEW_LATEST_ID
  fi
  if [[ -n $DEBUG ]]; then echo "$(date); sleep $INTERVAL_SECONDS" >&2; fi
  sleep $INTERVAL_SECONDS
done
