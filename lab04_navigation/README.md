# Lab L4: Task navigation

COE67-332 · Student ID 67115980

A Flutter task app with three screens. Home holds the task list, Add returns a new Task with Navigator.pop, and Detail receives a Task and returns true when Mark done is pressed. Back returns null without changing the list. Detail logs initState, app pause, and dispose.

## Run

```sh
flutter pub get
flutter run
flutter test
```

The Android and web platform files are included. See `navigation_design.md` for the story-to-route mapping. Submission files are in the sibling directory `L4_submission_67115980`.

The starter widget tests were enabled and passed (7 tests). The lifecycle flow was also observed on the Android emulator; the actual log and manual test results are in the submission answers file. Screenshots S1–S3 were captured from the running Flutter app on Chrome.
