FROM python:3.15-alpine@sha256:13776e2caf0d34b5e76aedb7cec8682d4912b694e2cfda15ec7391124c1d211b
COPY --from=ghcr.io/astral-sh/uv:0.13.8@sha256:5cc1805e2426484abca4ad46ea783bab281fdb225fd82d8ce6d66a81254bac85 /uv /uvx /bin/
LABEL maintainer="0xflotus"

RUN apk add --virtual build-deps --no-cache gcc musl-dev zlib-dev jpeg-dev
RUN apk add zlib jpeg

WORKDIR /app

COPY pyproject.toml uv.lock ./
RUN uv sync --locked --extra test --no-install-project
COPY . .
RUN uv sync --locked --extra test

RUN uv run pytest

ENTRYPOINT ["uv", "run", "--no-sync", "python", "-m", "hashpic"]
