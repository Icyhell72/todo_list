# To-Do List Mobile App 🚀

Welcome to my first Flutter project! This is a beautifully animated, fully functional To-Do List application. It is designed to be simple, beginner-friendly, and very robust.

## 🌟 Features
- **Task Management**: Create, Read, Update, and Delete tasks effortlessly.
- **Data Persistence**: Your tasks are saved locally on your device! If you close the app, your data remains safely stored.
- **Animated Progress Dashboard**: A sleek circular chart tracks your completion percentage in real-time.
- **Celebration Mode**: Hit 100% completion to trigger a fun confetti explosion! 🎉
- **Dark Mode**: Fully supports Light and Dark modes.
- **Search System**: A built-in search bar to quickly find specific tasks.

---

## 🛠️ Prerequisites & Installation

If it's your first time working with Flutter like me, you'll need to set up your environment first.

1. **Install Flutter**: Follow the official guide to install the Flutter SDK for your operating system:
   [Flutter Installation Guide](https://docs.flutter.dev/get-started/install)
2. **Setup your Editor**: Install Visual Studio Code or Android Studio, and make sure to install the official Flutter and Dart plugins.
3. **Verify Setup**: Open your terminal and run:
   ```bash
   flutter doctor
   ```

### Running this project

1. **Clone or Download** the project to your local machine.
2. Open the terminal inside the project directory: `cd todo_list`
3. **Install Dependencies**:
   ```bash
   flutter pub get
   ```
4. **Run the App**:
   You can run this on an emulator, a physical phone, or directly on Windows/Web.
   ```bash
   flutter run
   ```
   *Note for Web Users: To ensure your local storage doesn't wipe randomly on browser reloads due to changing dev ports, run it on a specific port, for me i used the 8080 one:*
   ```bash
   flutter run -d edge --web-port 8080
   ```

---

## 🏗️ Project Architecture

As a beginner, it helps to understand how the code is organized. Here is how I structured this project:

- **`lib/main.dart`**: The entry point of the application. It initializes the app, connects the State Provider, and checks your system's theme.
- **`lib/models/task.dart`**: This is the blueprint for a "Task". It defines what properties a task has (ID, title, description, and completion status) and how to convert it to JSON to be saved in storage.
- **`lib/providers/todo_provider.dart`**: This is the "Brain" of the app. It manages the list of tasks, handles the logic (calculating percentages), and talks to the device database (`shared_preferences`) to save and load data.
- **`lib/screens/home_screen.dart`**: The main user interface. It contains the dashboard, the search bar, the list of tasks, and the cool Confetti overlay!
- **`lib/widgets/todo_item.dart`**: A reusable visual component that represents a single task card in the list.

---

## 📚 Resources & Useful Documentation

While building this, I relied on some incredible resources. If you want to learn more about the techniques used here, check these out:

- [Official Flutter Documentation](https://flutter.dev/docs)
- [Provider State Management - Flutter Docs](https://docs.flutter.dev/data-and-backend/state-mgmt/simple)
- [SharedPreferences Package (Local Storage)](https://pub.dev/packages/shared_preferences)
- [Confetti Package](https://pub.dev/packages/confetti)
- [Flutter Crash Course for Beginners (YouTube)](https://www.youtube.com/watch?v=VPvVD8t02U8)
- [Understanding Animations in Flutter (YouTube)](https://www.youtube.com/watch?v=OtrWXLfGtqE&list=PL4cUxeGkcC9gP1qg8yj-Jokef29VRCLt1)

---
