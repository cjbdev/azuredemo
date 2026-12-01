# ---- Stage 1: build ----
FROM gcc:13 AS builder

WORKDIR /build
COPY main.c .

RUN gcc -fopenmp -O2 -o openmp_hello main.c

# ---- Stage 2: runtime ----
FROM debian:12-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends libgomp1 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY --from=builder /build/openmp_hello .

CMD ["./openmp_hello"]
