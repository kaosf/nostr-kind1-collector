if [ ! -f db.sqlite3 ]; then
cat <<'EOF' | sqlite3 db.sqlite3
PRAGMA journal_mode=WAL;
CREATE TABLE IF NOT EXISTS t (
  id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
  evid TEXT NOT NULL,
  pubkey TEXT NOT NULL,
  created_at INTEGER NOT NULL,
  kind INTEGER NOT NULL,
  json TEXT NOT NULL
) STRICT;
CREATE INDEX IF NOT EXISTS t_id ON t(id);
CREATE UNIQUE INDEX IF NOT EXISTS t_evid ON t(evid);
CREATE INDEX IF NOT EXISTS t_pubkey ON t(pubkey);
CREATE INDEX IF NOT EXISTS t_created_at ON t(created_at);
CREATE INDEX IF NOT EXISTS t_kind ON t(kind);
EOF
fi

insert () {
  local EV=$(mktemp)
  echo -n "$1" > $EV
  local EVID=$(< $EV jq -r .id)
  local PUBKEY=$(< $EV jq -r .pubkey)
  local CREATED_AT=$(< $EV jq -r .created_at)
  local KIND=$(< $EV jq -r .kind)
  if [[ -n $DEBUG ]]; then echo "${EVID},${PUBKEY},${CREATED_AT},${KIND}"; fi
  local ERR=$(mktemp)
  sqlite3 db.sqlite3 "INSERT INTO t(evid,pubkey,created_at,kind,json) VALUES ('${EVID}','${PUBKEY}',${CREATED_AT},'${KIND}',CAST(readfile('${EV}') AS TEXT));" 2> $ERR
  local RET=$?
  rm -f $EV
  if [ $RET != 0 ] && [[ -n $DEBUG ]]; then cat $ERR; fi
  rm -f $ERR
}

collect-past-events () {
algia timeline --json | while read -r EV; do
  insert "$EV"
done
echo 'collect-past-events finished.' >&2
}

collect-past-events &

algia stream --json | while read -r EV; do
  insert "$EV"
done
