# 🟢 Phase 1 — Python & Math Foundations

**Duration:** Weeks 2–4
**Goal:** Comfortable with Python + the minimum math needed for ML.

---

## 🎯 Learning Objectives
- Comfortable writing Python (functions, classes, NumPy, list comprehensions)
- Understand vectors, matrices, dot products, and basic calculus
- Grasp probability basics (distributions, softmax, cross-entropy)

---

## 📚 Core Resources

| Resource | Type | URL |
|---|---|---|
| Python for Everybody | Course | https://www.py4e.com/ |
| Automate the Boring Stuff | Free book | https://automatetheboringstuff.com/ |
| 3Blue1Brown — Linear Algebra | YouTube | https://www.3blue1brown.com/topics/linear-algebra |
| 3Blue1Brown — Calculus | YouTube | https://www.3blue1brown.com/topics/calculus |
| 3Blue1Brown — Neural Networks | YouTube | https://www.3blue1brown.com/topics/neural-networks |
| Khan Academy — Probability | Free course | https://www.khanacademy.org/math/statistics-probability |
| NumPy Quickstart | Docs | https://numpy.org/doc/stable/user/quickstart.html |

---

## 📝 Math Topics You Need (and ONLY these)

### Linear Algebra
- Vectors and matrices
- Matrix multiplication
- Transposes and dot products

### Calculus
- Derivatives
- Partial derivatives
- **Chain rule** (this powers backpropagation!)

### Probability
- Softmax function
- Cross-entropy loss
- Sampling from distributions

> 💡 You **don't** need: advanced calculus, measure theory, real analysis.

---

## 🛠️ Hands-on Projects

### Project 1: NumPy from Scratch
Implement these in pure NumPy (no PyTorch yet!):
- Matrix multiplication
- Dot product
- Softmax function
- Cross-entropy loss

Save in `code/phase-1/numpy_basics.py`

### Project 2: A "Neuron" by Hand
1. Compute `y = wx + b` in NumPy
2. Take the derivative on paper
3. Implement gradient descent in NumPy

Save in `code/phase-1/single_neuron.py`

---

## ✅ Phase 1 Milestones

- [ ] You can write a Python class with `__init__` and methods
- [ ] You can explain backpropagation in your own words
- [ ] You wrote softmax from scratch in NumPy
- [ ] You wrote a single-neuron gradient descent loop

---

[← Phase 0](phase-0-setup.md) | [Roadmap](ROADMAP.md) | [Next: Phase 2 — PyTorch →](phase-2-pytorch.md)
