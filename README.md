# 🗂️ Task Manager App

A Flutter application to efficiently manage your daily tasks with priority levels. This app allows users to **add**, **view**, **update**, and **delete** tasks, mark them as complete, and view completed tasks separately. It uses **Cubit** (from flutter_bloc) for state management and **Hive** for local storage.

---

## 📌 Description

The Task Manager App helps organize tasks by priority — low, medium, and high — and provides a simple interface to track and complete tasks. The app features:

- Adding tasks with title, description, and priority.
- Viewing all tasks or only completed tasks in separate tabs.
- Marking tasks as completed or incomplete.
- Updating and deleting tasks.
- Dark/light theme toggle (via a theme cubit).
- Persistent local storage using Hive database.
- State management using Cubit for reactive UI updates.

---

## 🚀 Installation Instructions

Follow these steps to set up the project locally:

1. **Clone the repository**
   ```bash
   git clone https://github.com/your-username/task-manager-app.git
   cd task-manager-app

2. **Install dependencies**
   - flutter pub get
     
3. **Install dependencies**
   - flutter pub get

4. **Generate Hive adapters (if applicable)**
   - flutter packages pub run build_runner build

5. **Run the application**
   - flutter run

## 💡 Usage

### 🏠 Home Screen
- View tasks under two tabs: **All** and **Completed**.
- Toggle between light and dark theme using the switch in the app bar.
- Use the **+** floating action button to add a new task.

### 📋 All Tasks Screen
- See a list of all tasks sorted by priority.
- Mark tasks as complete/incomplete with checkboxes.
- Tap a task to edit its details.
- Delete tasks by pressing the delete icon or long pressing the task.

### ✅ Completed Tasks Screen
- View only completed tasks.
- Change completion status or delete tasks from this list.
- Tap a task to edit it.

### ✏️ Edit Task Screen
- Add a new task or edit existing tasks.
- Enter a title and description.
- Select priority from low, medium, or high.
- Save task to update the list.

---

## 🧩 Key Technologies

- **Flutter** — UI toolkit.
- **Cubit** — State management.
- **Hive** — Lightweight and fast key-value database.
- **flutter_bloc** — Bloc/Cubit integration with Flutter.
