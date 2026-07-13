"""Run parking-space detection with the trained Mawaqifi YOLOv5 model."""

import argparse
import os
import pathlib
from pathlib import Path

import torch

# YOLOv5 checkpoints trained on Linux store PosixPath objects. This mapping
# allows the same trusted checkpoint to load correctly on Windows.
if os.name == "nt":
    pathlib.PosixPath = pathlib.WindowsPath


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Detect parking spaces in an image or video.")
    parser.add_argument("--source", required=True, help="Path to an image or video.")
    parser.add_argument("--confidence", type=float, default=0.25, help="Confidence threshold.")
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    weights = Path(__file__).parent / "weights" / "best.pt"

    if not weights.exists():
        raise FileNotFoundError(f"Model weights were not found: {weights}")

    model = torch.hub.load("ultralytics/yolov5", "custom", path=str(weights))
    model.conf = args.confidence

    source = Path(args.source)
    if source.is_dir():
        supported_formats = {".jpg", ".jpeg", ".png", ".bmp", ".webp"}
        images = sorted(
            str(image)
            for image in source.iterdir()
            if image.is_file() and image.suffix.lower() in supported_formats
        )
        if not images:
            raise FileNotFoundError(f"No supported images found inside: {source}")
        print(f"Found {len(images)} images in {source}")
        model_input = images
    else:
        if not source.exists():
            raise FileNotFoundError(f"Input was not found: {source}")
        model_input = str(source)

    results = model(model_input)
    output_dir = Path("runs/detect/prediction")
    results.save(save_dir=str(output_dir), exist_ok=True)
    print(f"Saved annotated output to {output_dir.resolve()}")


if __name__ == "__main__":
    main()
