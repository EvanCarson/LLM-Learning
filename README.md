# 🚀 Build Your Own LLM From Scratch

> A self-paced roadmap from beginner Python to a working GPT-style model hosted on Ollama.

![Status](https://img.shields.io/badge/status-in_progress-yellow)
![Level](https://img.shields.io/badge/level-beginner_friendly-brightgreen)
![Duration](https://img.shields.io/badge/duration-5--6_months-blue)
![PyTorch](https://img.shields.io/badge/PyTorch-2.x-EE4C2C?logo=pytorch&logoColor=white)
![Ollama](https://img.shields.io/badge/Ollama-Local-000000?logo=ollama&logoColor=white)

---

## 📖 About This Repo

This is my personal learning journey to build a small GPT-style language model **from scratch** and host it locally on **Ollama**. The roadmap is structured like a textbook with 7 progressive phases.

### 🎯 End Goal
By month 5–6, I will have:
- ✅ Trained a small GPT (10M–124M params) myself
- ✅ Converted it to **GGUF** format for Ollama
- ✅ Run my own model locally with a custom Modelfile
- ✅ Understood every line: tokenizer → attention → transformer → loss → inference

### 💻 My Hardware Setup
| Machine | Role |
|---|---|
| **Desktop:** RTX 5080 + 64GB RAM | Primary training rig |
| **Laptop:** M5 Mac (48GB unified) | Development + Ollama hosting + inference |

---

## 🗺️ Roadmap Overview

| Phase | Topic | Weeks | Status |
|---|---|---|---|
| [0](docs/phase-0-setup.md) | Environment Setup | Week 1 | ⬜ |
| [1](docs/phase-1-foundations.md) | Python & Math Foundations | Weeks 2–4 | ⬜ |
| [2](docs/phase-2-pytorch.md) | PyTorch Fundamentals | Weeks 5–7 | ⬜ |
| [3](docs/phase-3-neural-nets.md) | Neural Networks & Backprop | Weeks 8–10 | ⬜ |
| [4](docs/phase-4-transformers.md) | Transformers & Attention | Weeks 11–14 | ⬜ |
| [5](docs/phase-5-build-gpt.md) | Build a GPT From Scratch | Weeks 15–18 | ⬜ |
| [6](docs/phase-6-ollama-deploy.md) | Train, Quantize & Deploy on Ollama | Weeks 19–22 | ⬜ |
| [7](docs/phase-7-beyond.md) | Fine-tuning & Beyond *(Optional)* | — | ⬜ |

📚 **Full roadmap:** [`docs/ROADMAP.md`](docs/ROADMAP.md)
🛠️ **Resources library:** [`docs/RESOURCES.md`](docs/RESOURCES.md)
🐛 **Troubleshooting:** [`docs/TROUBLESHOOTING.md`](docs/TROUBLESHOOTING.md)

---

## 📂 Repo Structure

```
llm-from-scratch-roadmap/
├── README.md                  ← you are here
├── docs/
│   ├── ROADMAP.md             ← full detailed roadmap
│   ├── RESOURCES.md           ← books, videos, papers
│   ├── TROUBLESHOOTING.md     ← hardware & error tips
│   ├── phase-0-setup.md
│   ├── phase-1-foundations.md
│   ├── phase-2-pytorch.md
│   ├── phase-3-neural-nets.md
│   ├── phase-4-transformers.md
│   ├── phase-5-build-gpt.md
│   ├── phase-6-ollama-deploy.md
│   └── phase-7-beyond.md
├── code/                      ← my own implementations
│   ├── phase-2-pytorch/
│   ├── phase-3-micrograd/
│   ├── phase-4-attention/
│   └── phase-5-mygpt/
├── notes/                     ← daily/weekly learning notes
├── checkpoints/               ← .gitignored - trained models
└── .gitignore
```

---

## 📅 Progress Log

| Date | Phase | Notes |
|---|---|---|
| _2026-MM-DD_ | _Phase 0_ | _Set up CUDA + PyTorch on 5080_ |

Update this as you go!

---

## 🚀 Quick Start

```bash
# Clone (after pushing to GitHub)
git clone https://github.com/<your-username>/llm-from-scratch-roadmap.git
cd llm-from-scratch-roadmap

# Read the full roadmap
cat docs/ROADMAP.md

# Start with Phase 0
cat docs/phase-0-setup.md
```

---

## 🙏 Credits & Inspirations

This roadmap stands on the shoulders of giants:
- **Andrej Karpathy** — Neural Networks: Zero to Hero, nanoGPT, micrograd
- **Sebastian Raschka** — *Build a Large Language Model From Scratch*
- **3Blue1Brown** — Visual math intuition
- **Stanford CS336** — Language Modeling From Scratch
- **The Ollama, llama.cpp, and HuggingFace teams**

---

## 📜 License

MIT — feel free to fork this roadmap for your own learning journey.

---

*Last updated: May 2026*
