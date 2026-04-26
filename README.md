# cooltools

Small compatibility-focused container for `cooltools`, a toolkit for downstream Hi-C/Cooler analysis.

## Quick Usage

```bash
docker pull docker.io/picotainers/cooltools:latest
docker run --rm docker.io/picotainers/cooltools:latest --help
```

## Usage

```bash
# show command help
docker run --rm docker.io/picotainers/cooltools:latest --help

# mount current directory to work with local .cool inputs
docker run --rm -v "$(pwd):/data" docker.io/picotainers/cooltools:latest --help
```

## Building

```bash
docker build -t docker.io/picotainers/cooltools:latest .
```
