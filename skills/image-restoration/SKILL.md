---
name: image-restoration
version: 1.0.0
description: One-stop image quality repair - background removal with rembg (danielgatis/rembg) and super-resolution / blur restoration with Real-ESRGAN (xinntao/Real-ESRGAN). CLI-first, local, free.
name_en: Image Restoration (rembg + Real-ESRGAN)
name_zh: 图像修复
description_en: Background removal (rembg) + super-resolution restoration (Real-ESRGAN), merged into one local CLI workflow.
description_zh: 抠图去背景（rembg）+ 模糊画质超分修复（Real-ESRGAN）合并为一站式本地图像修复流程；含模型选择、边缘模式与商用许可注意。
user-invocable: true
argument-hint: Image path + goal (cutout / upscale / both)
argument-hint-en: Image path + goal (cutout / upscale / both)
argument-hint-zh: 图片路径 + 目标（抠图/放大/两者）
---

# 图像修复 · rembg + Real-ESRGAN

两个同类工具合并为一个技能（均已核验真实）：
- **rembg**：`https://github.com/danielgatis/rembg`（MIT，约 26.3k stars）——一键去背景，CLI/Python 库/HTTP 服务。
- **Real-ESRGAN**：`https://github.com/xinntao/Real-ESRGAN`（BSD-3-Clause，约 38.2k stars）——通用图像/视频超分修复，去噪、去 JPEG 压缩伪影。

## 流程路由

| 需求 | 工具 |
|---|---|
| 抠图/去背景/透明 PNG | rembg |
| 模糊小图放大、老照片/截图修复 | Real-ESRGAN |
| 抠图后边缘发虚、主体分辨率低 | 先 Real-ESRGAN 超分，再 rembg（顺序按主体清晰度定，先试小样） |
| 动漫/插画放大 | Real-ESRGAN anime 专用模型 |

## rembg

```bash
pip install "rembg[cpu,cli]"     # 需 Python >=3.12,<3.15
rembg i input.png output.png     # 单图
rembg p in_dir/ out_dir/         # 批量
rembg i -om input.png mask.png   # 只要蒙版
```

边缘模式（互斥，按问题选）：
- 默认：硬边主体（产品/logo/截图）够用
- `-dc`：边缘有背景色晕（绿幕/蓝天拍的人像）——便宜，批量可常开
- `-a`：蒙版形状本身错（切掉发丝）——慢；`-vm`：ViTMatte 网络抠细发丝，更慢但更稳

模型：默认 bria-rmbg 质量最好但**权重商用需 BRIA 付费协议**——对客/商用交付改用 `-m u2net` 或 `-m isnet-general-use` 并核对各模型许可；人像 `-m birefnet-portrait`，动漫 `-m isnet-anime`。模型首次自动下载到 `~/.rembg/models/`。

## Real-ESRGAN

本机（Mac Apple Silicon）优先用 **ncnn-vulkan 便携版**（免 CUDA/PyTorch）：从 `https://github.com/xinntao/Real-ESRGAN-ncnn-vulkan` Releases 下载 macOS 版（直连超时走 gh-proxy 镜像，下载后校验再解压）。

```bash
./realesrgan-ncnn-vulkan -i input.jpg -o output.png -n realesrgan-x4plus -s 4
# 动漫：-n realesrgan-x4plus-anime；动漫视频：-n realesr-animevideov3
```

Python 路线（需要任意倍率 outscale / 人脸增强时）：

```bash
git clone https://gh-proxy.com/https://github.com/xinntao/Real-ESRGAN.git && cd Real-ESRGAN
pip install basicsr facexlib gfpgan && pip install -r requirements.txt && python setup.py develop
python inference_realesrgan.py -n RealESRGAN_x4plus -i inputs --outscale 3.5 --face_enhance
```

模型权重从上游 Releases 下载（RealESRGAN_x4plus.pth / RealESRGAN_x4plus_anime_6B.pth），同样走镜像。

## 规则

1. 批量前先拿 1–2 张小样验证参数，再跑全量。
2. 修复前后并排目检：发丝/文字边缘/色晕/过度平滑；超分不改变内容语义，发现「修出来的细节」失真要告知。
3. 原图不动，输出另存工作区输出目录并走文件交付。
4. 商用交付注意模型权重许可（尤其 bria-rmbg），不确定就换保守模型并说明。