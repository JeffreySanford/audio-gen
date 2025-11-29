FROM pytorch/pytorch:2.2.0-cuda11.8-cudnn8-runtime

ENV DEBIAN_FRONTEND=noninteractive
WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    ffmpeg git build-essential gcc && \
    rm -rf /var/lib/apt/lists/*

# Upgrade pip and install runtime Python dependencies (torch is provided by the base image)
RUN python -m pip install --upgrade pip setuptools wheel && \
    pip install --no-cache-dir \
      einops \
      hydra-core \
      "spacy==3.7.6" \
      ffmpeg-python \
      cymem \
      cython || true

COPY . /app

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["bash"]
