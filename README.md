# Nostr kind:1 Collector

## Prerequisites

- [algia](https://github.com/mattn/algia)
- sqlite3
- jq

Run `algia` commands to check it and initialize `~/.config/algia/config.json`.

```sh
algia timeline
algia stream
```

## Run

Keep collecting kind:1 events into `db.sqlite3`.

```sh
bash kind1-collector.sh
```

Output event JSON lines like `tail -f`.

```sh
bash tail-f-events.sh
```

Debug mode.

```sh
DEBUG=1 bash kind1-collector.sh
DEBUG=1 bash tail-f-events.sh
```

## License

[![Public Domain](http://i.creativecommons.org/p/mark/1.0/88x31.png)](http://creativecommons.org/publicdomain/mark/1.0/ "license")

This work is free of known copyright restrictions.
