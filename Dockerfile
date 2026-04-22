# syntax=docker/dockerfile:1

FROM python:3.11-slim-bookworm AS builder

ARG COOLTOOLS_REF=v0.7.1

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        build-essential \
        ca-certificates \
        git \
    && rm -rf /var/lib/apt/lists/*

RUN python -m venv /opt/venv
ENV PATH="/opt/venv/bin:${PATH}"

WORKDIR /src
RUN git clone --depth 1 --branch "${COOLTOOLS_REF}" https://github.com/open2c/cooltools.git cooltools \
    || (git clone https://github.com/open2c/cooltools.git cooltools && cd cooltools && git checkout "${COOLTOOLS_REF}")

RUN pip install --no-cache-dir --upgrade pip setuptools wheel \
    && pip install --no-cache-dir /src/cooltools

FROM python:3.11-slim-bookworm

RUN apt-get update \
    && apt-get install -y --no-install-recommends libgomp1 \
    && rm -rf /var/lib/apt/lists/*

ENV PATH="/opt/venv/bin:${PATH}"
COPY --from=builder /opt/venv /opt/venv

WORKDIR /data
ENTRYPOINT ["cooltools"]
