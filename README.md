# CUDA Music Generation Project

This repository provides a Docker-based template for running music generation experiments with CUDA and PyTorch.

## Features
- Docker + Docker Compose setup for development and GPU workloads
- CUDA-capable PyTorch base image (optional) and system deps (ffmpeg)
- Editable scaffold for future music generation models and demos

## Setup (Docker-first)
- Install Docker Desktop (Windows) or Docker Engine (Linux). For GPU support on Windows enable the WSL2 backend and install NVIDIA's WSL drivers; on Linux install the `nvidia-container-toolkit`.
- Build the image (CPU):

```bash
docker build -t audio-gen .
```

- Build the GPU image (requires host GPU drivers):

```bash
docker build -t audio-gen:gpu .
```

- Run an interactive container (mounts repo):

```bash
docker run --rm -it -v "$(pwd)":/app audio-gen bash
```

- Or use `docker compose` for development:

```bash
docker compose up --build
```

## Structure
- `Dockerfile`: builds the project image (CPU or CUDA image depending on tag)
- `docker-compose.yml`: development compose file with optional GPU support
- `.github/copilot-instructions.md`: workspace automation and checklist

## Next Steps
- Add your own model code in the repo
- Use the provided environment for experiments

**Docker**

- **Build image:**  Builds a development image using a PyTorch CPU base and installs the remaining Python dependencies (excludes `torch`, `torchvision`, `torchaudio` because the base image already provides them).

```bash
docker build -t audio-gen .
```

- **Run container (interactive):** Mounts the repo into the container for iterative development.

```bash
docker run --rm -it -v "$(pwd)":/app audio-gen bash
```

- **Using docker-compose (recommended for development):**

```bash
docker compose up --build
```

- **Notes:**
   - If you need GPU support, change the base image in `Dockerfile` to a CUDA-capable PyTorch image (for example, a `pytorch/pytorch:*-cuda*` tag) and run with `--gpus all` or use Docker Compose with the appropriate runtime. Adjust versions to match your host GPU drivers.
   - If pip fails to install `torch` in the container, prefer using an official PyTorch image that already includes the correct `torch` wheel for the platform.
   - WSL-specific issues can often be avoided by running Docker Desktop with WSL integration enabled instead of installing packages directly inside a distro.

**GPU / CUDA instructions**

- **Prerequisites (Windows):**
   - Install Docker Desktop and enable the WSL2 backend. Docker Desktop uses WSL2 on Windows to provide GPU support.  
   - Install the NVIDIA drivers for WSL (CUDA for WSL) from NVIDIA so containers can access the GPU.  
   - Install the `nvidia-container-toolkit` on Linux hosts if using native Linux.

- **Use the GPU-enabled image:** The repository `Dockerfile` can use a CUDA-capable PyTorch base image. The project `Dockerfile` has been updated to use `pytorch/pytorch:2.2.0-cuda11.8-cudnn8-runtime` which ships a matching `torch` build.

- **Build (GPU image):**

```bash
docker build -t audio-gen:gpu .
```

- **Run with GPU support (single container):**

```bash
docker run --gpus all --rm -it -v "$(pwd)":/app audio-gen:gpu bash
```

- **Run with docker-compose (GPU):** `docker-compose.yml` includes `gpus: all` for the `app` service. Start with:

```bash
docker compose up --build
```

- **Notes & troubleshooting:**
   - On Windows, GPU access from containers requires WSL2 + NVIDIA WSL drivers. Without WSL2 you will likely not have working GPU access.  
   - Confirm the container sees the GPU by running inside the container: `python -c "import torch; print(torch.cuda.is_available(), torch.cuda.device_count())"`. It should print `True` and a positive device count if GPU is available.  
   - If the container cannot access the GPU, verify Docker Desktop WSL integration, NVIDIA WSL driver installation, and that `nvidia-smi` works on the host.
