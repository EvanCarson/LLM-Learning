# 🟣 Phase 7 — Fine-tuning & Beyond (Optional)

**Duration:** Open-ended
**Goal:** Take your base model further. Pick whichever path excites you most.

---

## 🎯 Path A: Fine-tune for Instructions (make it "chat-able")

Turn your base GPT into an instruction-following model.

- **Technique:** LoRA / QLoRA for cheap fine-tuning
- **Datasets:** Alpaca, Dolly, or your own custom data
- **Tool:** HuggingFace `peft` library — https://huggingface.co/docs/peft
- **Tutorial:** https://huggingface.co/learn/nlp-course/

---

## 🎯 Path B: Build a Reasoning Model (RLHF-style)

- **Book:** Sebastian Raschka — *Build a Reasoning Model From Scratch* — https://www.manning.com/books/build-a-reasoning-model-from-scratch
- **Code:** https://github.com/rasbt/reasoning-from-scratch
- **Topics:** SFT, DPO, GRPO, chain-of-thought training

---

## 🎯 Path C: Replicate Industry Models

- **nanochat** (Karpathy's $100 ChatGPT clone) — https://github.com/karpathy/nanochat
- **TinyLlama** — https://github.com/jzhang38/TinyLlama
- **OLMo** (open source from AI2) — https://allenai.org/olmo

---

## 🎯 Path D: Go Deep on Production

- **Stanford CS336 — Language Modeling From Scratch** — https://stanford-cs336.github.io/spring2025/
- **HuggingFace Smol Course** — https://huggingface.co/learn/smol-course

---

## 🌟 Other Cool Directions

- Multi-modal (text + image) — start with CLIP, then LLaVA-style
- Speculative decoding (faster inference)
- MoE (Mixture of Experts) architectures
- Distillation (compress a big model into a smaller one)
- Custom tokenizers for non-English languages

---

[← Phase 6](phase-6-ollama-deploy.md) | [Roadmap](ROADMAP.md)
