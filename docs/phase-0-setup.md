# 🟢 Phase 0 — Environment Setup

**Duration:** Week 1
**Goal:** Get PyTorch + CUDA running on the RTX 5080 desktop, Ollama running on both machines.

---

## 🎯 Learning Objectives
- ✅ Working Python + PyTorch + CUDA setup on RTX 5080 desktop
- ✅ Working PyTorch with MPS on M5 Mac
- ✅ Ollama installed on both machines
- ✅ Comfortable with the basic command-line workflow

---

## 📋 Setup Checklist

### Desktop (Windows/Linux + RTX 5080)

- [ ] **Install Python 3.11+ via Miniconda**
  - https://docs.conda.io/projects/miniconda/en/latest/
  - `conda create -n llm python=3.11 -y && conda activate llm`

- [ ] **Install NVIDIA CUDA Toolkit 12.4+** (RTX 5080 requires CUDA 12.4 or newer)
  - https://developer.nvidia.com/cuda-downloads
  - Verify: `nvidia-smi`

- [ ] **Install PyTorch with CUDA**
  ```bash
  pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu124
  ```
  - Verify: `python -c "import torch; print(torch.cuda.is_available())"` → `True`

- [ ] **Install Ollama**
  - https://ollama.com/download
  - Verify: `ollama --version`

- [ ] **Install VS Code + Python extension**
  - https://code.visualstudio.com/

- [ ] **Install useful libraries**
  ```bash
  pip install numpy matplotlib jupyter tiktoken transformers datasets tqdm wandb
  ```

### Mac (Apple Silicon M5)

- [ ] **Install Miniconda for Apple Silicon** — same env name `llm`

- [ ] **Install PyTorch with MPS (Metal) support**
  ```bash
  pip install torch torchvision torchaudio
  ```
  - Verify MPS: `python -c "import torch; print(torch.backends.mps.is_available())"` → `True`

- [ ] **Install Ollama for macOS**
  - https://ollama.com/download/mac
  - Test: `ollama run llama3.2:1b` (downloads small model and lets you chat)

---

## 🛠️ Hands-on: Verify Your Stack

Save as `code/phase-0/verify_setup.py` and run on **both machines**:

```python
import torch

print(f"PyTorch: {torch.__version__}")
print(f"CUDA available: {torch.cuda.is_available()}")
print(f"MPS available: {torch.backends.mps.is_available()}")

device = "cuda" if torch.cuda.is_available() else \
         ("mps" if torch.backends.mps.is_available() else "cpu")
print(f"Using: {device}")

x = torch.randn(1000, 1000).to(device)
y = x @ x.T
print(f"Matmul on {device}: {y.shape}")
```

---

## ✅ Phase 0 Milestones

- [ ] Both machines run PyTorch with GPU acceleration
- [ ] Ollama runs `llama3.2:1b` successfully
- [ ] You can switch between machines via Git/cloud storage
- [ ] You wrote your first git commit on this repo!

---

[← Back to Roadmap](ROADMAP.md) | [Next: Phase 1 — Foundations →](phase-1-foundations.md)
