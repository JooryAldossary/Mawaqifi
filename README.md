# Mawaqifi (موقفي)

An award-winning smart parking solution developed during a hackathon to help drivers discover available parking spaces and improve the overall parking experience.

Mawaqifi combines a cross-platform Flutter application with a custom YOLOv5 computer-vision model. The model analyzes parking-lot images and detects parking-space availability, while the mobile application provides the user-facing parking, vehicle, reporting, and settings experiences.

## Highlights

- Real-time parking-space detection using a custom-trained YOLOv5 model
- Cross-platform mobile interface built with Flutter and Dart
- Vehicle registration and parking-related reporting flows
- Responsive Arabic-first interface
- Trained for 100 epochs at 640 px image resolution
- Final validation performance: **96.6% mAP@0.5** and **70.5% mAP@0.5:0.95**

## Model Results

| Precision | Recall | mAP@0.5 | mAP@0.5:0.95 |
|---:|---:|---:|---:|
| 93.6% | 95.1% | 96.6% | 70.5% |

![Training metrics](docs/model-results/training-results.png)

### Detection examples

| Example 1 | Example 2 |
|---|---|
| ![Parking detection example 1](docs/detection-examples/1.jpeg) | ![Parking detection example 2](docs/detection-examples/2.jpeg) |

More detection samples are available in [`docs/detection-examples`](docs/detection-examples).

## UI/UX Design

The mobile application interface was designed and prototyped using Figma, with a focus on a clear Arabic-first parking experience.

[View the interactive Figma design](https://www.figma.com/design/xCLsx5VPu8a0e27iclzuts/%D9%85%D9%88%D9%82%D9%81%D9%8A?node-id=0-1&t=NjddtW1R0lLjZsW5-1)

## Project Structure

```text
Mawaqifi/
├── mobile_app/                 # Flutter mobile application
├── ai_model/
│   ├── input_images/           # Place images to be processed here
│   ├── weights/best.pt         # Trained YOLOv5 weights
│   ├── inference.py            # Image inference example
│   ├── requirements.txt
│   └── training/               # Training configuration and metrics
└── docs/
    ├── detection-examples/
    └── model-results/
```

## Datasets

The model was developed using publicly available parking datasets hosted on Roboflow Universe:

- [Parking Lot](https://universe.roboflow.com/jason-6uze3/parking-lot-q4t7z)
- [Parking Space](https://universe.roboflow.com/ai-g2sr1/parking-space-uqgmz)

The datasets are not redistributed in this repository. Please review their respective licenses and usage terms on Roboflow before downloading or using them.

## Run the Flutter App

### Requirements

- Flutter SDK compatible with Dart `^3.9.0`
- Android Studio or VS Code with Flutter support
- Android SDK, or Xcode for iOS

```bash
cd mobile_app
flutter pub get
flutter run
```

## Run the AI Model

### Requirements

- Python 3.11 (recommended)
- Internet access during the first run so PyTorch can download YOLOv5
- One or more parking-area images in JPG, JPEG, PNG, BMP, or WebP format

### Windows (PowerShell)

From the repository root, open PowerShell or the VS Code terminal and run:

```powershell
cd ai_model
py -3.11 -m venv .venv311
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\.venv311\Scripts\Activate.ps1
python -m pip install --upgrade pip
pip install -r requirements.txt
```

When the environment is active, `(.venv311)` appears at the beginning of the terminal line.

### macOS or Linux

```bash
cd ai_model
python3.11 -m venv .venv311
source .venv311/bin/activate
python -m pip install --upgrade pip
pip install -r requirements.txt
```

### Process All Images in a Folder

Place the images inside:

```text
ai_model/input_images/
```

Then, while the terminal is inside `ai_model` and the virtual environment is active, run:

```bash
python inference.py --source input_images
```

On the first run, PyTorch may ask whether you trust the `ultralytics/yolov5` repository. Enter `y` to continue.

### Process One Image

Place the image inside `ai_model`, then pass its filename:

```bash
python inference.py --source test.jpg
```

### Output

The annotated images are saved automatically in:

```text
ai_model/runs/detect/prediction/
```

Running the command again reuses the same output folder. Existing files with matching names may be replaced.

### Common Issues

- **`can't open file 'inference.py'`**: run `cd ai_model` before starting the model.
- **`No module named 'torch'`**: activate `.venv311` and run `pip install -r requirements.txt`.
- **PowerShell blocks activation**: run `Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass`, then activate the environment again.

## Technologies

- Flutter and Dart
- BLoC state management
- Python
- YOLOv5 and PyTorch
- OpenCV
- Roboflow Universe

## Notes

- The repository includes trained weights for demonstration and reproducibility.
- Virtual environments such as `.venv311` and generated prediction folders should not be committed to GitHub.
- The mobile interface and model are provided as the two main components of the hackathon prototype. Production deployment would require connecting the inference service to live parking cameras and the application backend.

## Contributors

Developed collaboratively as part of a hackathon project.

- Joory Ali Aldossary
- Kholod Alattas
- Ruaa Alghamdi
- Ameera Alrashdi
- Najah Alajaji

## Acknowledgments

- [Ultralytics YOLOv5](https://github.com/ultralytics/yolov5)
- [Roboflow Universe](https://universe.roboflow.com/)
