# IVF blastocyst grading demo (research use only)

**Live demo:** https://kishor-tatavarty.github.io/ivf-app/ (served from the `assets` branch)

A small browser app that lets IVF clinicians see how a ConvNeXt CNN grades day-5 blastocysts on the Gardner scale (expansion, ICM, TE), where it looks (Grad-CAM heat map), and try it on their own images. The model runs entirely in the viewer's browser; uploaded images never leave their computer.

**Not a medical device.** The models were trained on one clinic's images (Kromp et al. 2023) with one embryologist's labels. On an expert-panel test set their ICM agreement is moderate (quadratic-weighted kappa 0.34). Results are for research and discussion only.

Based on: *Consistency Is Not Correctness: Benchmarking Grading Agreement and Explanation Grounding in CNNs and Vision–Language Models for Gardner Blastocyst Grading* (V. S. K. Tatavarty, under review). Research code: https://github.com/kishor-tatavarty/pahvp-ivf-vlm

## How it is built

1. `scripts/export_app.py` (run on the training machine, CPU is enough) converts the five arm-B ConvNeXt seeds to ONNX. Each model outputs the 13 grade logits and Grad-CAM maps for every class, computed in closed form inside the graph (checked against autograd). Weights are quantised to int8 and checked for agreement with the full-precision models on the 300 expert-graded test images. It also picks six example embryos and records their panel grades.
2. `scripts/push_app_assets.sh` pushes those files to the `assets` branch of this repo (token placeholder `XXXXX`).
3. `index.html` (the app) loads onnxruntime-web and the five models, averages their temperature-scaled probabilities, flags low-confidence grades for review, and draws the heat map.

```bash
export PAHVP_IVF_ROOT=/workspace/pahvp-ivf
pip install -q onnx onnxruntime pandas
python scripts/export_app.py
bash scripts/push_app_assets.sh   # after replacing XXXXX
```

## Contact

Venkata Siva Kishor Tatavarty, Independent Researcher, Boston, MA · kishortvs@gmail.com · ORCID 0009-0004-3846-1045 · linkedin.com/in/kishor-tvs-326a8a22
