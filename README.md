<<<<<<< HEAD
# CareerLens
**CareerLens** is a Flutter-based tool using a custom-trained **ML &amp; NLP pipeline** to analyze resumes. It features automated PDF parsing, category classification, and ATS scoring via a model trained on Scikit-learn/TensorFlow. Optimized for mobile, it offers intelligent skill-gap insights, bridging the gap between candidates and recruiters.
=======
# careerlens
A new Flutter project.

=======
# CareerLens - Custom ML-Driven Resume Analytics Engine

CareerLens is a high-performance Flutter application designed to automate resume screening using a custom-trained Machine Learning & NLP pipeline. Unlike generic wrappers, it utilizes a proprietary model trained on diverse datasets to provide precise ATS scoring, category classification, and skill-gap analysis.

## 🚀 Key Features
* **Automated PDF Parsing:** Extracts and cleans text from resumes instantly.
* **Category Classification:** Identifies job roles based on resume content.
* **ATS Scoring:** Evaluates documents using a custom-trained ML pipeline.

## 🛠 Technical Architecture

### 📊 Dataset & Pre-processing
* **Source:** Curated a diverse dataset of 5,000+ resumes from Kaggle and Mendeley.
* **Cleaning:** Used Python with NLTK for text normalization, removing stopwords, and noise reduction.
* **Conversion:** Developed a custom pipeline to convert raw PDF/JSON data into structured CSV format for training.

### 🧠 Model Architecture & Training
* **Core Engine:** Built using a Custom Convolutional Neural Network (CNN) tailored for NLP tasks.
* **Framework:** Developed and trained using TensorFlow and Keras.
* **Optimization:** Converted the trained model to TensorFlow Lite (TFLite) for high-performance on-device inference.

### ☁️ Backend & Cloud Integration
* **Authentication:** Implemented secure user sign-in/up using Firebase Auth.
* **Database:** Utilized Cloud Firestore for real-time storage of user profiles and scan history.
* **Hosting:** The TFLite model is hosted via Firebase ML to ensure the app remains lightweight and receives dynamic updates.
