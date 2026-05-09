# 🗺️ Full Roadmap

The full overview. Each phase has its own detailed page.

---

## 🎯 The Big Picture

By the end of this journey, you'll have:
1. A small **GPT-style model** (10M–124M parameters) trained by you
2. The model **converted to GGUF format** (Ollama's native format)
3. The model **running locally in Ollama** with a custom Modelfile
4. A solid grasp of every component: tokenizer → embedding → attention → transformer block → loss → training loop → inference

### How LLMs Work (Mental Model)
```
Text Input
    ↓
[Tokenizer]   → splits text into integer IDs
    ↓
[Embedding]   → maps IDs to vectors
    ↓
[Transformer Blocks × N] → self-attention + feedforward
    ↓
[Linear Head] → logits over vocabulary
    ↓
[Softmax + Sample] → next token
    ↓
Repeat → generated text
```

---

## 📅 Phases at a Glance

| Phase | Topic | Weeks | Difficulty |
|---|---|---|---|
| [0 — Setup](phase-0-setup.md) | Environment Setup | Week 1 | 🟢 |
| [1 — Foundations](phase-1-foundations.md) | Python & Math | Weeks 2–4 | 🟢 |
| [2 — PyTorch](phase-2-pytorch.md) | PyTorch Fundamentals | Weeks 5–7 | 🟡 |
| [3 — Neural Nets](phase-3-neural-nets.md) | NN & Backprop (Karpathy ZTH) | Weeks 8–10 | 🟡 |
| [4 — Transformers](phase-4-transformers.md) | Attention & Transformers | Weeks 11–14 | 🟠 |
| [5 — Build GPT](phase-5-build-gpt.md) | Train Your Own GPT | Weeks 15–18 | 🔴 |
| [6 — Deploy](phase-6-ollama-deploy.md) | Ollama Deployment | Weeks 19–22 | 🔴 |
| [7 — Beyond](phase-7-beyond.md) | Fine-tuning (Optional) | Open | 🟣 |

---

## 📌 How to Use This Roadmap

Each phase contains:
- 🎯 **Learning Objectives** — what you'll be able to do
- 📚 **Core Resources** — books, videos, courses with URLs
- 🛠️ **Hands-on Project** — code something real
- ✅ **Self-Check Milestones** — verify before moving on

**Golden Rule:** Don't skip the early phases! Many beginners jump to building GPT and fail because they don't understand backprop.

---

## 🎯 Final Words

Building an LLM from scratch is one of the most rewarding things you can do as a programmer. You'll go from "AI is magic" to "AI is just matrix multiplication, gradient descent, and a lot of data."

The mystique disappears, but the appreciation for what makes a great model deepens.

Good luck, and have fun! 🚀

---

[← Back to README](../README.md) | [📚 Resources](RESOURCES.md) | [🛠️ Troubleshooting](TROUBLESHOOTING.md)
