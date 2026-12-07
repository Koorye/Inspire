<h1 align="center">InSpire: Vision-Language-Action Models with Intrinsic Spatial Reasoning</h1>
<p align="center"><strong>ICRA 2026</strong> · Spatial reasoning plugin for VLAs</p>

<p align="center">
  <a href="https://koorye.github.io/Inspire/">Project page</a> ·
  <a href="https://arxiv.org/abs/2505.13888">arXiv</a> ·
  <a href="https://arxiv.org/pdf/2505.13888">PDF</a> ·
  <a href="https://github.com/Koorye/Inspire">Code</a> ·
  <a href="https://github.com/Koorye/Inspire-FAST">Inspire-FAST</a>
</p>

<p align="center"><strong>Co-first author &amp; lead developer:</strong> <a href="https://koorye.github.io/home/">Shihan Wu</a> · <a href="mailto:shihan.wu.koorye@outlook.com">shihan.wu.koorye@outlook.com</a></p>

**TL;DR:** InSpire adds a directional question to any autoregressive VLA and aligns the answer with the action, improving LIBERO seen and unseen tasks by **+6.2%** and **+10%** with no extra data.

## News

- **Feb 1, 2026** — InSpire is accepted to **ICRA 2026**.
- **Sep 29, 2025** — CALVIN evaluation results are available.
- **May 23, 2025** — Updated paper on arXiv.
- **May 21, 2025** — Code released; paper available on arXiv.

## Overview

Existing vision-language-action models can learn spurious correlations between task-irrelevant visual features and actions, which limits their generalization. **InSpire** redirects the model's attention to task-relevant factors by asking a spatial question before the instruction:

> “In which direction is the [object] relative to the robot?”

The VLA answers with one of `right / left / up / down / front / back / grasped`, and both the answer and the predicted action are aligned with the ground truth. InSpire is a **plugin for autoregressive VLAs**: no extra data, no extra large model, and no change to the deployment interface.

<p align="center">
  <img src="examples/method.png" alt="Overview of InSpire" width="92%" />
</p>

### How it works

1. **Ask.** Prepend the directional question to the language instruction.
2. **Answer.** Constrain the answer to the seven spatial directions.
3. **Align.** Align the direction answer and the predicted action with the ground truth; the backbone remains unchanged.

## Results

### Real world

<p align="center">
  <img src="examples/real_results.png" alt="Real-world results with π0-FAST and InSpire" width="92%" />
</p>

With π₀-FAST, InSpire improves success on seen and unseen real-world manipulation tasks and remains a plug-in at inference.

### LIBERO

<p align="center">
  <img src="examples/libero_results.png" alt="LIBERO results with miniVLA-VQ and π0-FAST" width="92%" />
</p>

On LIBERO, InSpire improves both miniVLA-VQ and π₀-FAST: **+6.2%** on seen tasks and **+10%** on unseen tasks.

### CALVIN

<p align="center">
  <img src="examples/calvin1.png" alt="CALVIN results" width="49%" />
  <img src="examples/calvin2.png" alt="CALVIN results" width="49%" />
</p>

InSpire also improves the ABC→D success rate on CALVIN.

### Attention maps

<p align="center">
  <img src="examples/attention.png" alt="Attention maps with and without InSpire" width="72%" />
</p>

The attention maps show the policy moving away from background cues and toward the manipulated object.

## Demos

**Real world · seen tasks**

| Cookies Towel · Baseline | Cookies Towel · +InSpire | Left Bowl · Baseline | Left Bowl · +InSpire |
|:---:|:---:|:---:|:---:|
| <img src="examples/videos/main/real/baseline/cookies_towel.gif" width="100%" /> | <img src="examples/videos/main/real/inspire/cookies_towel.gif" width="100%" /> | <img src="examples/videos/main/real/baseline/left_bowl_on_middle_bowl.gif" width="100%" /> | <img src="examples/videos/main/real/inspire/left_bowl_on_middle_bowl.gif" width="100%" /> |

**LIBERO · seen tasks**

| Butter Drawer · Baseline | Butter Drawer · +InSpire | Moka Stove · Baseline | Moka Stove · +InSpire |
|:---:|:---:|:---:|:---:|
| <img src="examples/videos/main/libero/baseline/90_butter_drawer.gif" width="100%" /> | <img src="examples/videos/main/libero/inspire/90_butter_drawer.gif" width="100%" /> | <img src="examples/videos/main/libero/baseline/90_moka_stove.gif" width="100%" /> | <img src="examples/videos/main/libero/inspire/90_moka_stove.gif" width="100%" /> |

All paired demos, including unseen tasks, are on the [project page](https://koorye.github.io/Inspire/#demos).

## Checkpoints

| Model | Dataset | Checkpoint |
|---|---|---|
| MiniVLA | LIBERO-90 | [Download](https://huggingface.co/InspireVLA/minivla-libero-90) |
| InSpireVLA | LIBERO-90 | [Download](https://huggingface.co/InspireVLA/minivla-inspire-libero-90) |
| InSpireVLA | LIBERO-10 + Goal + Object + Spatial | [Download](https://huggingface.co/InspireVLA/minivla-inspire-libero-union4) |

## Quick start

```bash
git clone https://github.com/Koorye/Inspire.git
cd Inspire

conda create -n inspire python=3.10
conda activate inspire

cd LIBERO
pip install -r requirements.txt
pip install -e .
cd ..

cd vq_bet_official
pip install -r requirements.txt
pip install -e .
cd ..

pip install torch==2.3.1 torchvision==0.18.1 torchaudio==2.3.1 \
  --index-url https://download.pytorch.org/whl/cu118
pip install -r requirements-min.txt
```

Optional Flash Attention:

```bash
pip install packaging ninja
pip install "flash-attn==2.5.5" --no-build-isolation
```

Evaluation with pretrained checkpoints:

```bash
echo "your_huggingface_token" > .hf_token
bash scripts/download_pretrained_weights.sh
bash vla_scripts/eval/eval_baseline_libero90.sh
bash vla_scripts/eval/eval_inspire_libero90.sh
```

Training your own checkpoints: prepare the data with [DATASET.md](DATASET.md), then run:

```bash
bash vla_scripts/train/train_baseline_libero90.sh
bash vla_scripts/train/train_inspire_libero90.sh
```

## Citation

```bibtex
@inproceedings{zhang2026inspire,
  title     = {InSpire: Vision-Language-Action Models with Intrinsic Spatial Reasoning},
  author    = {Zhang, Ji and Wu, Shihan and Luo, Xu and Wu, Hao
               and Gao, Lianli and Shen, Heng Tao and Song, Jingkuan},
  booktitle = {International Conference on Robotics and Automation},
  year      = {2026}
}
```

Project by [Shihan Wu](https://koorye.github.io/home/), a co-first author of this work. He led the motivation, method, experiments, and all figures.

## Acknowledgements

Our work is built upon [CALVIN](https://github.com/mees/calvin), [LIBERO](https://github.com/Lifelong-Robot-Learning/LIBERO), [miniVLA](https://github.com/Stanford-ILIAD/openvla-mini), and [Pi-0](https://github.com/Physical-Intelligence/openpi). We thank the authors for releasing their code.
