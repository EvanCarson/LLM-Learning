# 🟡 Phase 2 — PyTorch Fundamentals

**Duration:** Weeks 5–7
**Goal:** Master PyTorch tensors, autograd, and the training loop.

---

## 🎯 Learning Objectives
- Use PyTorch tensors (the backbone of everything)
- Understand `autograd` (automatic differentiation)
- Write a basic training loop confidently

---

## 📚 Core Resources

| Resource | Type | URL |
|---|---|---|
| Official PyTorch 60-min Blitz | Tutorial | https://pytorch.org/tutorials/beginner/deep_learning_60min_blitz.html |
| Sebastian Raschka — PyTorch in One Hour | Tutorial | https://sebastianraschka.com/teaching/pytorch-1h/ |
| Daniel Bourke — PyTorch for Deep Learning | YouTube (24h) | https://www.youtube.com/watch?v=Z_ikDlimN6A |
| Made With ML — PyTorch | Tutorial | https://madewithml.com/courses/foundations/pytorch/ |

---

## 📝 Topics to Master

### Tensors
- `torch.Tensor` (creating, reshaping, indexing, broadcasting)
- Moving tensors to GPU (`.to(device)`, `.cuda()`)

### Building Models
- `torch.nn.Module` (base class for all models)
- `torch.optim` (SGD, Adam)

### The 5-Step Training Loop
```python
for batch in dataloader:
    # 1. Forward pass
    y_pred = model(x)
    # 2. Compute loss
    loss = criterion(y_pred, y)
    # 3. Zero gradients
    optimizer.zero_grad()
    # 4. Backward pass
    loss.backward()
    # 5. Update weights
    optimizer.step()
```

---

## 🛠️ Hands-on Project: Character MLP on Tiny Shakespeare

Build a "next character predictor" using only an MLP (no transformers yet).

**Dataset:** https://raw.githubusercontent.com/karpathy/char-rnn/master/data/tinyshakespeare/input.txt

**Skeleton (flesh this out):**
```python
import torch
import torch.nn as nn

class CharMLP(nn.Module):
    def __init__(self, vocab_size, hidden=128):
        super().__init__()
        self.embed = nn.Embedding(vocab_size, hidden)
        self.fc1 = nn.Linear(hidden, hidden)
        self.fc2 = nn.Linear(hidden, vocab_size)

    def forward(self, x):
        x = self.embed(x).mean(dim=1)  # average context embeddings
        x = torch.relu(self.fc1(x))
        return self.fc2(x)
```

Save in `code/phase-2/char_mlp.py`

---

## ✅ Phase 2 Milestones

- [ ] You wrote a training loop without copy-pasting
- [ ] Your character MLP generates Shakespeare-like gibberish
- [ ] You understand why we call `.zero_grad()` every step
- [ ] You can move tensors between CPU/GPU/MPS confidently

---

[← Phase 1](phase-1-foundations.md) | [Roadmap](ROADMAP.md) | [Next: Phase 3 — Neural Networks →](phase-3-neural-nets.md)
