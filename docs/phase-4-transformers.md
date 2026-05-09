# 🟠 Phase 4 — Transformers & Attention

**Duration:** Weeks 11–14
**Goal:** Understand self-attention deeply. Build it from scratch.

---

## 🎯 Learning Objectives
- Understand self-attention from scratch
- Know what Q, K, V are and why we use them
- Understand multi-head attention, layer norm, residual connections, positional embeddings

---

## 📚 Core Resources

| Resource | Type | URL |
|---|---|---|
| Karpathy — Let's build GPT (from scratch) | YouTube (2h) | https://www.youtube.com/watch?v=kCc8FmEb1nY |
| The Illustrated Transformer (Jay Alammar) | Blog | https://jalammar.github.io/illustrated-transformer/ |
| The Annotated Transformer (Harvard) | Tutorial | http://nlp.seas.harvard.edu/annotated-transformer/ |
| Sebastian Raschka — Self-Attention Mechanism | Blog | https://magazine.sebastianraschka.com/p/understanding-and-coding-self-attention |
| Original Paper: Attention Is All You Need | Paper | https://arxiv.org/abs/1706.03762 |
| 3Blue1Brown — But what is a GPT? | YouTube | https://www.youtube.com/watch?v=wjZofJX0v4M |
| 3Blue1Brown — Attention in Transformers | YouTube | https://www.youtube.com/watch?v=eMlx5fFNoYc |

---

## 📝 Topics to Master

### 1. Tokenization
- Character-level (simple)
- Word-level
- **BPE** (Byte-Pair Encoding) — used by GPT-2/3

### 2. Embeddings
- **Token embeddings** — map IDs to vectors
- **Positional embeddings** — why position matters in attention

### 3. Self-Attention (the heart of the transformer)
- Query, Key, Value matrices
- Scaled dot-product: `softmax(QK^T / sqrt(d_k)) * V`

### 4. Multi-Head Attention
Parallel attention heads for richer representations.

### 5. Causal Mask
Preventing tokens from "seeing the future" (decoder-only models).

### 6. Layer Normalization
Stabilizing training.

### 7. Residual Connections
`x = x + sublayer(x)` — helps gradient flow.

### 8. Feed-Forward Network
The MLP after attention in each transformer block.

---

## 🛠️ Hands-on Project: Self-Attention From Scratch

Code attention without using `nn.MultiheadAttention`. Save in `code/phase-4-attention/`.

```python
import torch
import torch.nn as nn
import torch.nn.functional as F

class Head(nn.Module):
    """Single-head self-attention."""
    def __init__(self, n_embd, head_size, block_size):
        super().__init__()
        self.key   = nn.Linear(n_embd, head_size, bias=False)
        self.query = nn.Linear(n_embd, head_size, bias=False)
        self.value = nn.Linear(n_embd, head_size, bias=False)
        self.register_buffer('tril', torch.tril(torch.ones(block_size, block_size)))

    def forward(self, x):
        B, T, C = x.shape
        k = self.key(x)
        q = self.query(x)
        v = self.value(x)
        # Compute attention scores
        wei = q @ k.transpose(-2, -1) * k.shape[-1]**-0.5
        # Causal mask
        wei = wei.masked_fill(self.tril[:T, :T] == 0, float('-inf'))
        wei = F.softmax(wei, dim=-1)
        return wei @ v
```

Then build `MultiHeadAttention` by stacking multiple `Head`s.

---

## ✅ Phase 4 Milestones

- [ ] You explained attention to a friend (or rubber duck) without notes
- [ ] You wrote single-head attention from scratch
- [ ] You wrote multi-head attention from scratch
- [ ] You finished Karpathy's "Let's build GPT" video and have working code
- [ ] You read "Attention Is All You Need" (at least skimmed it)

---

[← Phase 3](phase-3-neural-nets.md) | [Roadmap](ROADMAP.md) | [Next: Phase 5 — Build a GPT →](phase-5-build-gpt.md)
