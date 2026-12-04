---
name: build-screen-from-figma
description: Implement the UI of a screen from a Figma design for "ختمة" using Riverpod, THEME_EXTENSION, and shared core widgets. Use when the task includes a Figma link or exported images.
---

Follow `PROJECT_RULES.md`. This skill covers **UI only**.

- **State:** Use `ConsumerWidget` and `ref.watch()`. Do NOT use BlocBuilder.
- Get the design from the Figma link. If inaccessible, ask.
- Map colors to `THEME_EXTENSION` (AppColors). No hardcoded colors.
- Reuse widgets from `lib/core/widgets/`.
- Use `flutter_screenutil` for sizes. RTL layout, force LTR for numbers/Juz.
- Keep files under **150 lines**.
- Build the **Loading (Skeleton), Empty, Error, and Offline** views using Riverpod's `AsyncValue.when()`.
- Do not implement any Quranic text display.
- Run `dart format .` and `flutter analyze`. Push branch and open PR (do not merge).