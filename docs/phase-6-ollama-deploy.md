# 🔴 Phase 6 — Train, Quantize & Deploy on Ollama

**Duration:** Weeks 19–22
**Goal:** Get YOUR trained model running locally in Ollama. The victory lap! 🎉

---

## 🎯 Learning Objectives
- Convert your PyTorch model to GGUF format
- Write a Modelfile and load your custom model into Ollama
- Run your own model locally on Mac and Desktop

---

## 📚 Core Resources

| Resource | Type | URL |
|---|---|---|
| Ollama Official Docs — Importing a Model | Docs | https://docs.ollama.com/import |
| Ollama Modelfile Reference | Docs | https://github.com/ollama/ollama/blob/main/docs/modelfile.md |
| llama.cpp (conversion tool) | GitHub | https://github.com/ggerganov/llama.cpp |
| HuggingFace + Ollama integration | Docs | https://huggingface.co/docs/hub/ollama |
| GGUF format spec | Docs | https://github.com/ggerganov/ggml/blob/master/docs/gguf.md |

---

## 🚀 Step-by-Step: Get Your Model Into Ollama

### Step 1: Save your model in HuggingFace format

After training in PyTorch, wrap your model so `transformers` can read it.

```python
from transformers import GPT2Config, GPT2LMHeadModel

config = GPT2Config(
    vocab_size=50257,
    n_layer=6,
    n_head=6,
    n_embd=384,
    n_positions=256,
)
hf_model = GPT2LMHeadModel(config)
hf_model.load_state_dict(your_state_dict_with_renamed_keys)
hf_model.save_pretrained("./my-gpt-hf")
tokenizer.save_pretrained("./my-gpt-hf")
```

> ⚠️ Mapping nanoGPT keys → HuggingFace keys takes some work. See nanoGPT's `model.py` `from_pretrained` method (run it in reverse).

### Step 2: Convert HF → GGUF using llama.cpp

```bash
git clone https://github.com/ggerganov/llama.cpp
cd llama.cpp
pip install -r requirements.txt

# Convert HF model to GGUF (FP16)
python convert_hf_to_gguf.py ../my-gpt-hf --outfile my-gpt-f16.gguf

# Optional: Quantize to 4-bit for smaller file
./build/bin/llama-quantize my-gpt-f16.gguf my-gpt-q4_K_M.gguf Q4_K_M
```

### Step 3: Write a Modelfile

Create `Modelfile` (no extension):

```
FROM ./my-gpt-q4_K_M.gguf

PARAMETER temperature 0.8
PARAMETER top_p 0.9
PARAMETER num_ctx 256
PARAMETER stop "<|endoftext|>"

SYSTEM """
You are MyGPT, a small language model trained from scratch by [your name].
"""
```

### Step 4: Create the Ollama model

```bash
ollama create my-gpt -f Modelfile
ollama list                 # confirm it's there
ollama run my-gpt           # chat with your own LLM!
```

### Step 5: Run on Mac too

- Push your GGUF to a USB drive or network share, copy to Mac
- Same `ollama create` works on Mac (Apple Metal acceleration is automatic)

---

## 📊 Quantization Cheat Sheet

| Format | Size (vs FP16) | Quality | Use Case |
|---|---|---|---|
| FP16 | 100% | Best | Reference / GPU with VRAM |
| Q8_0 | ~50% | Near-perfect | Slight savings |
| Q5_K_M | ~35% | Very good | "I want quality" |
| **Q4_K_M** | **~28%** | **Good** | **Recommended default** |
| Q3_K_M | ~22% | OK | Tight memory |
| Q2_K | ~17% | Lossy | Last resort |

---

## 🛠️ Final Project: Host & Demo Your LLM

- [ ] Your model runs in Ollama on **both Desktop and Mac**
- [ ] You wrote a Modelfile with a custom system prompt
- [ ] You can call your model via Ollama's API:
  ```bash
  curl http://localhost:11434/api/generate -d '{
    "model": "my-gpt",
    "prompt": "Once upon a time"
  }'
  ```
- [ ] **Bonus:** Connect to **Open WebUI** for a ChatGPT-like UI
  - https://github.com/open-webui/open-webui

---

## ✅ Phase 6 Milestones

- [ ] You converted PyTorch → GGUF successfully
- [ ] `ollama run my-gpt` produces output (even if silly)
- [ ] You shared a screenshot with friends saying "I built this!" 🎉

---

[← Phase 5](phase-5-build-gpt.md) | [Roadmap](ROADMAP.md) | [Next: Phase 7 — Beyond →](phase-7-beyond.md)
