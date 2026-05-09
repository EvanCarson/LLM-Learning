# 🔴 Phase 5 — Build a GPT From Scratch

**Duration:** Weeks 15–18
**Goal:** Build and train a complete GPT-style model in ~300 lines of PyTorch.

---

## 🎯 Learning Objectives
- Build a complete GPT-style model in ~300 lines of PyTorch
- Train it on real text data (Tiny Shakespeare → larger corpus)
- Sample text from your trained model

---

## 📚 Core Resources

| Resource | Type | URL |
|---|---|---|
| **nanoGPT (Karpathy)** | GitHub | https://github.com/karpathy/nanoGPT |
| build-nanogpt (step-by-step commits) | GitHub | https://github.com/karpathy/build-nanogpt |
| Karpathy — Let's reproduce GPT-2 (124M) | YouTube (4h) | https://www.youtube.com/watch?v=l8pRSuU81PU |
| **Sebastian Raschka — Build a Large Language Model From Scratch** | Book | https://www.manning.com/books/build-a-large-language-model-from-scratch |
| LLMs-from-scratch (book code) | GitHub | https://github.com/rasbt/LLMs-from-scratch |
| nanochat (Karpathy's full-stack pipeline) | GitHub | https://github.com/karpathy/nanochat |

> 💡 **Recommendation:** Buy Sebastian Raschka's book. Best beginner-friendly resource that walks through every line. Pair with Karpathy's videos for deep intuition.

---

## 🏗️ Architecture You'll Build

```
Input tokens
        ↓
Token Embedding (vocab_size, n_embd)
+ Positional Embedding (block_size, n_embd)
        ↓
[ Transformer Block × N ]:
    LayerNorm → Multi-Head Attention → Residual
    LayerNorm → FeedForward (MLP)    → Residual
        ↓
Final LayerNorm
        ↓
Linear (n_embd → vocab_size)  ← logits
        ↓
Softmax + Sample → next token
```

---

## ⚙️ Recommended Hyperparameters for RTX 5080

A 10M–50M parameter model is comfortable. Starting config (from `nanoGPT`):

```python
n_layer = 6
n_head = 6
n_embd = 384
block_size = 256
batch_size = 64
```

---

## 🛠️ Major Project: Train Your Own GPT

### Stage 1 — Tiny Shakespeare (~minutes on 5080)
- **Dataset:** ~1MB of Shakespeare text
- **Output:** model produces vaguely Shakespeare-sounding text
- **Config:** `nanoGPT/config/train_shakespeare_char.py`

### Stage 2 — Scale Up (overnight training)
- **Dataset options:**
  - **OpenWebText** (open reproduction of GPT-2's training data) — https://huggingface.co/datasets/Skylion007/openwebtext
  - **FineWeb-Edu** (high-quality educational text) — https://huggingface.co/datasets/HuggingFaceFW/fineweb-edu
- **Output:** coherent English sentences after ~12 hours
- **Track:** Use Weights & Biases — https://wandb.ai/

### Stage 3 — BPE Tokenizer (more realistic)
- Move from character-level to BPE tokenizer
- **Use `tiktoken`:** https://github.com/openai/tiktoken
- **Result:** model has a 50,257-token vocabulary like real GPT-2

---

## 🔥 Pro Tips for the RTX 5080

| Optimization | Speedup |
|---|---|
| `torch.compile()` (PyTorch 2.x) | ~30% |
| Mixed precision: `bfloat16` (Ada/Blackwell-friendly) | ~50% |
| Flash Attention via `F.scaled_dot_product_attention()` | ~40% |
| Gradient checkpointing (if VRAM tight) | Saves VRAM at small speed cost |

```python
# Enable bf16 mixed precision
with torch.amp.autocast(device_type='cuda', dtype=torch.bfloat16):
    logits = model(x)
    loss = F.cross_entropy(logits, y)
```

Watch VRAM: open another terminal and run `nvidia-smi -l 1`

---

## 📁 Suggested Code Structure

```
code/phase-5-mygpt/
├── model.py        ← GPT class (transformer blocks, attention)
├── train.py        ← training loop
├── sample.py       ← generation script
├── tokenizer.py    ← BPE wrapper around tiktoken
└── config.py       ← hyperparameters
```

---

## ✅ Phase 5 Milestones

- [ ] Trained on Tiny Shakespeare → recognizable Shakespearean nonsense
- [ ] Trained on a larger corpus → coherent English sentences
- [ ] You can explain what every line of `model.py` does
- [ ] You saved a model checkpoint (`.pt` file) you're proud of
- [ ] You can sample text from your model with different temperatures

---

[← Phase 4](phase-4-transformers.md) | [Roadmap](ROADMAP.md) | [Next: Phase 6 — Deploy on Ollama →](phase-6-ollama-deploy.md)
