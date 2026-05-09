# 🟡 Phase 3 — Neural Networks & Backpropagation

**Duration:** Weeks 8–10
**Goal:** Deeply understand backpropagation. This is **THE** most important phase.

> ⚠️ **Don't skip this!** Many beginners try to jump to Phase 5 and fail because they don't understand backprop. Trust the process.

---

## 🎯 Learning Objectives
- Deeply understand backpropagation (so it's not magic)
- Build a small autograd engine yourself
- Understand the bigram language model

---

## 📚 The Most Important Resource: Karpathy's "Zero to Hero"

This is **the most valuable learning resource in the entire roadmap**. Watch in order:

| # | Video | URL | Length |
|---|---|---|---|
| 1 | The spelled-out intro to neural networks (micrograd) | https://www.youtube.com/watch?v=VMj-3S1tku0 | 2.5h |
| 2 | The spelled-out intro to language modeling (makemore part 1, bigrams) | https://www.youtube.com/watch?v=PaCmpygFfXo | 2h |
| 3 | Building makemore Part 2: MLP | https://www.youtube.com/watch?v=TCH_1BHY58I | 1.5h |
| 4 | Building makemore Part 3: Activations & Gradients, BatchNorm | https://www.youtube.com/watch?v=P6sfmUTpUmc | 1.5h |
| 5 | Building makemore Part 4: Becoming a Backprop Ninja | https://www.youtube.com/watch?v=q8SA3rM6ckI | 2h |
| 6 | Building makemore Part 5: Building a WaveNet | https://www.youtube.com/watch?v=t3YJ5hKiMQ0 | 1h |

**Full playlist:** https://karpathy.ai/zero-to-hero.html

---

## 🛠️ Hands-on Project: Reproduce micrograd

This is the most enlightening exercise in all of machine learning.

- **Repo:** https://github.com/karpathy/micrograd
- **Approach:** Watch Karpathy code it live, **pause the video and type along**.
- **Output:** A tiny autograd engine in ~150 lines of Python.

Save your version in `code/phase-3-micrograd/`

---

## ✅ Phase 3 Milestones

- [ ] You implemented backprop for a simple expression `(a*b + c)` by hand
- [ ] You finished micrograd (~150 lines of Python)
- [ ] You trained a tiny network with your own micrograd
- [ ] You understand cross-entropy loss intuitively (negative log of the probability of the correct answer)
- [ ] You finished all 6 "Zero to Hero" videos

---

[← Phase 2](phase-2-pytorch.md) | [Roadmap](ROADMAP.md) | [Next: Phase 4 — Transformers →](phase-4-transformers.md)
