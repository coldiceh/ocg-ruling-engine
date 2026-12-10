# Engine service image: build the pinned core, scripts and database, then ship only what runs.
# docker build -f Containerfile -t ocgrepro .
FROM python:3.12-slim-bookworm AS build
RUN apt-get update && apt-get install -y --no-install-recommends g++ make git curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /src
COPY build/ build/
# The service runs the pre-release profile: MyCard's stable pool + this repository's fixes + pre-release cards.
ARG OCG_BUILD_PROFILE=prerelease
RUN OCG_BUILD_PROFILE="$OCG_BUILD_PROFILE" bash build/build.sh

FROM python:3.12-slim-bookworm
RUN useradd --system --uid 10001 engine
WORKDIR /app
COPY ocgrepro/ ocgrepro/
COPY schema/ schema/
COPY --from=build /src/build/out/libocgcore.so /src/build/out/manifest.json /src/build/out/pool.json build/out/
COPY --from=build /src/build/out/script/ build/out/script/
COPY --from=build /src/build/out/db/ build/out/db/
# GPL-2.0 card scripts ship as source (build/out/script). Core source for the MIT notice:
COPY --from=build /src/build/out/src/ build/out/src/
# The commit this image was built from (the deploy workflow passes it); /health reports it.
ARG ENGINE_BUILD_COMMIT=""
ENV OCG_REPRO_ROOT=/app/build/out PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1 PORT=8080 \
    ENGINE_BUILD_COMMIT=${ENGINE_BUILD_COMMIT}
USER engine
EXPOSE 8080
CMD ["python3", "-m", "ocgrepro", "serve"]
