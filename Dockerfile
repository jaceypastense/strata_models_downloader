
FROM debian:13-slim

RUN apt-get update && apt-get install -y \
    curl \
    wget \
    git \
    python3 \
    python3-venv \
    ca-certificates \
    procps \
    && rm -rf /var/lib/apt/lists/*

# Install Strata
RUN curl -fsSL https://raw.githubusercontent.com/Niko1221/Strata/main/install.sh | bash

ENV PATH="/root/.local/bin:${PATH}"

WORKDIR /app

COPY scripts/ /app/scripts/

RUN chmod +x /app/scripts/*.sh

CMD ["/bin/bash"]
