# CUDA Music Generation Project

This repository is a template for running music generation experiments with CUDA and PyTorch in WSL2 Fedora, independent of the facebookresearch/audiocraft repo.

## Features
- Fedora WSL2 setup script for Python 3.11, CUDA, and PyTorch
- Virtual environment creation and activation
- Editable installation workflow for future model code
- Scaffold for future music generation models and demos

## Setup
1. Open this repo in your Fedora WSL2 shell.
2. Run the setup script:
   ```bash
   bash ./setup_wsl_fedora.sh
   ```
3. Start developing your own CUDA-enabled music generation models!

## Structure
- `setup_wsl_fedora.sh`: All setup steps for Python, CUDA, and dependencies
- `requirements.txt`: Python dependencies for music generation
- `.github/copilot-instructions.md`: Workspace automation and checklist

## Next Steps
- Add your own model code in the repo
- Use the provided environment for experiments
