# 🛡️ ShelfGuard AI — Food Freshness & Shelf-Life Predictor

<p align="left">
  <img src="https://shields.io" alt="Flutter" />
  <img src="https://shields.io" alt="TensorFlow Lite" />
  <img src="https://shields.io" alt="Domain" />
</p>



**ShelfGuard AI** is an offline mobile decision-support app built with **Flutter**, **TensorFlow Lite**, and **Q₁₀ spoilage kinetics** to reduce household food waste, prevent unsafe consumption, and track carbon footprint savings.

---

## 🎯 FIPDes Alignment & Core Features
* **Food Safety Inspection:** Detects microbial and enzymatic spoilage on produce using an offline MobileNetV2 image classifier.
* **Cold-Chain Shelf-Life Modeling:** Estimates remaining shelf life under ambient (25°C) versus refrigerated (4°C) storage using the Q₁₀ temperature coefficient.
* **Sustainability Tracking:** Logs prevented produce waste and estimated CO₂e savings while recommending composting for spoiled items.

---

## 🧪 Food Science Model: Q₁₀ Spoilage Kinetics
Remaining shelf life is adjusted dynamically based on storage temperature:

$$\text{Shelf Life}_{T_2} = \text{Shelf Life}_{T_1} \times Q_{10}^{\left(\frac{T_1 - T_2}{10}\right)}$$

* **T₁ (Reference Temp):** 25°C
* **T₂ (Storage Temp):** 4°C (Fridge) or 25°C (Ambient)
* **Q₁₀ Coefficient:** 2.2 (biological spoilage acceleration factor)

---

## 📊 Deep Learning Evaluation
* **Dataset & Architecture:** MobileNetV2 transfer learning trained on 13,000+ images across 6 fresh/rotten produce classes and exported to `.tflite`.
* **Test Accuracy:** **97.92%** across 2,698 unseen test images, with high recall on spoiled classes (`rottenbanana`: 100%, `rottenapples`: 98.17%, `rottenoranges`: 96.77%).

<p align="center">
  <img src="shelfguard_confusion_matrix.png" alt="Confusion Matrix" width="600"/>
</p>

📓 **[Open Google Colab Training Notebook](shelf_guard_food.ipynb)**

---

## 📱 App Screenshots
<p align="center">
  <img src="fresh_scan.jpg" alt="Fresh Produce Scan" width="260"/>
  &nbsp;&nbsp;&nbsp;
  <img src="rotten_scan.jpg" alt="Spoiled Produce Scan" width="260"/>
</p>

---

## 🚀 Setup & Installation
```bash
git clone https://github.com/muhmmadFaheem/Shelf_Guard_-food_safety-.git
cd Shelf_Guard_-food_safety-
flutter pub get
flutter run
