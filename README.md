# Learn with Jiji – Flutter UI Assignment

This project is a Flutter implementation of the **“Learn with Jiji”** landing screen provided by VeidaLabs as part of their Flutter Hiring Assignment.

The goal of this assignment is to recreate the given design in Flutter while demonstrating clean UI implementation, proper state management, and professional coding practices.

---

## 📱 About the Screen

This screen represents the landing page of **Learn with Jiji**, an AI-powered learning companion.  
Users can interact with Jiji by entering learning-related questions and viewing AI-generated explanations along with supporting learning resources.

The screen includes:
- App title and subtitle (Jiji – Your AI Friend)
- AI avatar (Jiji)
- Search input for learning queries
- AI-generated response section
- Supporting learning resources such as presentations and videos

This screen simulates how users will interact with the AI assistant for personalized learning.

---

## 🛠️ Tech Stack

- **Flutter** – UI framework
- **GetX** – State management
- **Material UI** – UI components

### Architecture
The project follows a clean separation of concerns:

- `screens/` → UI layer
- `controller/` → State management and business logic

GetX is used to manage the search query and AI response so that the UI updates reactively when the data changes.

---

## 🔐 Basic Security Awareness

- No sensitive information or API keys are hard-coded in the project.
- The project structure allows future API integrations to use secure storage or environment variables safely.

---

## 🤖 How I Used AI Tools

I used AI tools (ChatGPT) to:
- Understand the UI layout from the provided design
- Convert the visual design into Flutter widget structure
- Improve code readability and organization
- Speed up development by generating layout and widget boilerplate

AI helped me focus more on design accuracy and clean Flutter implementation within the limited 2-hour timeframe.

---

## 📦 APK

A release APK can be generated using:

```bash
flutter build apk --release
