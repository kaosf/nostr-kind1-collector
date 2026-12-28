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

[![CC0](https://i.creativecommons.org/p/zero/1.0/88x31.png)](https://creativecommons.org/publicdomain/zero/1.0/ "license")

This work is dedicated to the public domain under [CC0 1.0 Universal](https://creativecommons.org/publicdomain/zero/1.0/).
