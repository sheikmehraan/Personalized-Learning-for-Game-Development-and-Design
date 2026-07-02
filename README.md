# Personalized Learning Path Recommendation System
## For Game Development and Design

![Python](https://img.shields.io/badge/Python-3.14-blue) ![FastAPI](https://img.shields.io/badge/FastAPI-0.138-green) ![React](https://img.shields.io/badge/React-18-blue) ![scikit-learn](https://img.shields.io/badge/scikit--learn-1.9-orange) ![SQLite](https://img.shields.io/badge/SQLite-Embedded-lightgrey)

---

## Problem Statement

The game development industry is growing rapidly, yet aspiring developers face a challenge: **they don't know where to start or how to progress efficiently**. Learners have varying backgrounds in programming, math, design, and creativity — meaning a one-size-fits-all curriculum often fails them.

This project builds an **intelligent, ML-powered recommendation system** that:
1. Evaluates a learner's current skill level across multiple dimensions
2. Predicts whether they are a **Beginner**, **Intermediate**, or **Advanced** game developer
3. Generates a **personalized, genre-specific learning roadmap** with curated modules, topics, and resources

---

## Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                        User Browser                             │
│                   React.js + Tailwind CSS                       │
│    Home Page │ Assessment Form │ Results & Roadmap Dashboard    │
└───────────────────────────┬─────────────────────────────────────┘
                            │ HTTP REST (Axios)
                            ▼
┌─────────────────────────────────────────────────────────────────┐
│                     FastAPI Backend                             │
│              POST /predict │ GET /model-info                    │
│         Input Validation (Pydantic) │ Static File Serving       │
└───────────────────────────┬─────────────────────────────────────┘
                            │
              ┌─────────────┴──────────────┐
              ▼                            ▼
┌─────────────────────────┐  ┌─────────────────────────────────┐
│   Preprocessing Module  │  │   Recommendation Engine         │
│  - StandardScaler       │  │  - Skill-level path mapping     │
│  - LabelEncoder         │  │  - Genre-specific modules       │
│  - Feature Alignment    │  │  - Resource links               │
└─────────────────────────┘  └─────────────────────────────────┘
              │
              ▼
┌─────────────────────────────────────────────────────────────────┐
│                   Machine Learning Models                       │
│   Logistic Regression | Random Forest | SVM (Best: 85.5%)      │
│              model.pkl │ preprocessor.pkl                       │
└─────────────────────────────────────────────────────────────────┘
              │
              ▼
┌─────────────────────────────────────────────────────────────────┐
│               Dataset: student_learning_dataset.csv             │
│   1000 synthetic student profiles with 12 features             │
└─────────────────────────────────────────────────────────────────┘
```

---

## Dataset Explanation

**File:** `ml/student_learning_dataset.csv`  
**Rows:** 1000 student profiles  
**Target:** `target_skill_level` (Beginner / Intermediate / Advanced)

| Column | Description | Type |
|--------|-------------|------|
| `student_id` | Unique identifier (STU0001…STU1000) | String |
| `age` | Student age (15–45) | Integer |
| `programming_experience_years` | Years of general programming experience | Float |
| `python_skill` | Self-assessed Python skill (1–10) | Integer |
| `csharp_skill` | Self-assessed C# skill (1–10) | Integer |
| `unity_experience` | Self-assessed Unity skill (1–10) | Integer |
| `game_design_score` | Game design test score (0–100) | Integer |
| `math_score` | Mathematics test score (0–100) | Integer |
| `previous_projects` | Number of past projects completed | Integer |
| `learning_hours_per_week` | Weekly study hours | Integer |
| `preferred_genre` | Favourite game genre (RPG, Action, etc.) | String |
| `problem_solving_score` | Problem solving test score (0–100) | Integer |
| `creativity_score` | Creativity test score (0–100) | Integer |
| `target_skill_level` | **Target:** Beginner / Intermediate / Advanced | String |

**Target Distribution:**
- Intermediate: 629 (62.9%)
- Beginner: 323 (32.3%)
- Advanced: 48 (4.8%)

---

## ML Pipeline

```
Raw Data → Missing Value Check → Duplicate Removal
    ↓
Label Encoding (preferred_genre)
    ↓
StandardScaler (all numeric features)
    ↓
Train/Test Split (80/20, stratified)
    ↓
GridSearchCV with Cross-Validation (5-fold)
    ↓
Model Training: LogReg | Random Forest | SVM
    ↓
Evaluation: Accuracy, Precision, Recall, F1, ROC AUC
    ↓
Best Model Selection → Saved to model.pkl
```

---

## Model Comparison

| Model | Accuracy | Precision | Recall | F1 Score |
|-------|----------|-----------|--------|----------|
| Logistic Regression | 84.00% | — | — | — |
| Random Forest | 79.00% | — | — | — |
| **SVM (Selected)** | **85.50%** | **~0.86** | **~0.86** | **~0.86** |

**Best Model:** Support Vector Machine (SVM)  
**Best Hyperparameters:** `C=0.1`, `kernel=linear`

---

## Screenshots Section

*(Add screenshots of dashboard, assessment form, and results page here after running the application)*

---

## Project Structure

```
DS Project/
│
├── backend/
│   ├── main.py              # FastAPI application
│   ├── preprocessing.py     # Input preprocessing module
│   ├── model.pkl            # Trained SVM model
│   ├── preprocessor.pkl     # Scaler and encoder state
│   ├── model_info.pkl       # Model metrics and feature importances
│   └── static/
│       └── plots/           # Generated evaluation charts
│
├── ml/
│   ├── train.py             # Full ML pipeline (dataset + training + evaluation)
│   ├── generate_notebook.py # EDA notebook generator
│   ├── eda.ipynb            # Exploratory Data Analysis notebook
│   ├── student_learning_dataset.csv
│   └── model.pkl            # Backup model copy
│
├── frontend/                # React.js + Tailwind CSS dashboard
│   ├── src/
│   │   ├── components/      # Reusable UI components
│   │   ├── pages/           # Home, Assessment, Results pages
│   │   └── App.jsx
│   └── package.json
│
├── install_node.ps1         # Portable Node.js setup script
└── README.md                # This file
```

---

## Installation Steps

### Prerequisites
- Python 3.10+
- pip
- Node.js v20+ (or run `install_node.ps1` for portable setup)

### 1. Clone / Download the Project

```bash
cd "DS Project"
```

### 2. Install Python Dependencies

```bash
pip install fastapi uvicorn scikit-learn pandas numpy matplotlib seaborn
```

### 3. Run the ML Training Pipeline

```bash
python ml/train.py
```
This will:
- Generate `ml/student_learning_dataset.csv`
- Train models and select the best (SVM)
- Save `backend/model.pkl` and `backend/preprocessor.pkl`
- Generate evaluation plots in `backend/static/plots/`

### 4. Start the FastAPI Backend

```bash
python -m uvicorn backend.main:app --reload --host 127.0.0.1 --port 8000
```

API Docs available at: `http://127.0.0.1:8000/docs`

### 5. Install & Run the Frontend

```bash
cd frontend
npm install
npm run dev
```

Dashboard available at: `http://localhost:5173`

---

## API Endpoints

### `POST /predict`
**Input:**
```json
{
  "age": 22,
  "programming_experience_years": 2.5,
  "python_skill": 7,
  "csharp_skill": 5,
  "unity_experience": 4,
  "game_design_score": 70,
  "math_score": 75,
  "previous_projects": 3,
  "learning_hours_per_week": 15,
  "preferred_genre": "RPG",
  "problem_solving_score": 80,
  "creativity_score": 65
}
```
**Output:**
```json
{
  "predicted_skill_level": "Intermediate",
  "confidence_score": 0.8721,
  "roadmap": { ... }
}
```

### `GET /model-info`
Returns model accuracy, feature importances, and plot URLs.

---

## Evaluation Criteria Coverage

| Criterion | Status |
|-----------|--------|
| Problem Understanding | ✅ Detailed problem statement, architecture |
| Data Preprocessing | ✅ Missing value check, encoding, scaling, stratified split |
| Model Training | ✅ 3 models, GridSearchCV, 5-fold CV, hyperparameter tuning |
| Evaluation | ✅ Accuracy, Precision, Recall, F1, Confusion Matrix, ROC Curves |
| Documentation | ✅ This README, inline code comments, EDA notebook |
