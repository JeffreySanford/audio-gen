#!/bin/bash
# Fedora WSL2 setup for CUDA-enabled music generation

# Update and install essentials
sudo dnf update -y
sudo dnf install -y python3.11 python3.11-venv python3-pip git ffmpeg-free gcc-c++ make

# Create and activate Python 3.11 virtual environment
python3.11 -m venv ~/musicgen-env
source ~/musicgen-env/bin/activate

# Upgrade pip
pip install --upgrade pip

# Install Python dependencies
pip install -r requirements.txt

# Ready for your own code!
# Example: python -c "import torch; print(torch.cuda.is_available())"
