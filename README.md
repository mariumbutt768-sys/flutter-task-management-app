# To Do App

A simple and clean task management app built with Flutter as part of my Week 3 internship project. It lets you add tasks, mark them as complete, delete them, and everything stays saved even after you close the app.

This brings together everything from the past few weeks — state management, local storage with SharedPreferences, and a bit of UI polish — into one final working app.

## Features

- Add new tasks through a simple dialog box
- Mark tasks as complete / incomplete (with a satisfying checkmark )
- Delete tasks you no longer need
- All tasks (and their completion status) are saved locally using SharedPreferences, so your list is still there when you reopen the app
- Custom app bar with an add-task action button
- A short animated splash screen on launch (Lottie animation + animated text)
- Clean blue color theme throughout the app

## Built With

- **Flutter** — UI framework
- **Dart** — programming language
- **shared_preferences** — for local data persistence
- **lottie** — for the splash screen animation
- **animated_text_kit** — for animated splash screen text
- **animated_splash_screen** — to handle the splash-to-home transition


## How It Works

- The app opens with an animated splash screen, then moves to the home screen.
- Tap the **+** icon in the app bar to add a new task.
- Tap the circle icon next to a task to mark it complete (it'll get a strikethrough and a light blue background).
- Tap the trash icon to delete a task.
- Everything is saved automatically — no need to manually save anything.

## What I Learned

This project helped me get comfortable with:
- Managing state with `setState`
- Persisting data locally with SharedPreferences (including saving more complex state like completion status, not just plain text)
- Building and styling custom dialogs instead of relying on default widgets
- Debugging real layout issues (like RenderFlex overflow) and UI bugs as they came up

## Author

**Marium**
GitHub: [@mariumbutt768-sys](https://github.com/mariumbutt768-sys)

---
*Part of my Flutter Development Internship — Week 3 Final Project*