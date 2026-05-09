# 🛠️ Troubleshooting & Hardware Tips

---

## 💻 Hardware Notes

### RTX 5080 (16GB VRAM)
- ✅ **Excellent for:** training models up to ~100M parameters
- ⚠️ **OK for:** GPT-2 124M with gradient checkpointing
- ❌ **Not enough for:** training Llama-7B from scratch (need ~80GB+ VRAM)
- 🔧 **Optimization:** always enable `bfloat16` mixed precision; use `torch.compile()`

### M5 Mac (48GB unified memory)
- ✅ **Excellent for:** running and developing code, inference of GGUF models up to ~30B with quantization
- ⚠️ **OK for:** small training runs with MPS, but ~3-5x slower than 5080 for training
- 💡 **Workflow tip:** develop and prototype on Mac → push to Desktop for serious training runs

---

## 🐛 Common Errors

| Error | Fix |
|---|---|
| `CUDA out of memory` | Reduce `batch_size`, use gradient checkpointing, switch to `bfloat16` |
| `Expected device cuda but got cpu` | Add `.to(device)` everywhere |
| `RuntimeError: shape mismatch` | Print shapes in forward pass; usually a transpose missing |
| Loss is NaN | Lower learning rate, check for divides-by-zero, enable gradient clipping (`torch.nn.utils.clip_grad_norm_`) |
| Ollama `ollama create` hangs | Check Modelfile syntax, ensure GGUF path is absolute |
| `RuntimeError: MPS backend out of memory` | Mac MPS has stricter memory limits; reduce batch size |
| Training is slow | Enable `torch.compile()` and `bfloat16` autocast |

---

## ⏱️ Pacing Reality Check

The default timeline assumes ~10 hours/week:

| Available time | Adjusted timeline |
|---|---|
| 20 hrs/week | ~3 months (halved) |
| 10 hrs/week | ~5–6 months (default) |
| 5 hrs/week | ~10 months (doubled) |

> ⚠️ **Don't skip phases.** Beginners who jump to Phase 5 always struggle. Trust the process.

---

## 💡 Three Pieces of Advice

1. **Type along** with Karpathy. Don't just watch. Type every character.
2. **Embrace failure.** Your first 5 training runs will diverge or NaN. That's part of the craft.
3. **Build in public.** Share your progress on Reddit/Discord. The community is welcoming.

---

[← Back to README](../README.md) | [Roadmap](ROADMAP.md)
