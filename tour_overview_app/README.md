# Tour Overview Flutter App

This project is a submission for the Flutter UI Internship screening task.

## Screen Chosen
I chose to build the **Tour Overview** screen (`reference/02_tour_overview.png`).

## How to run the project
Since it's a standard Flutter project, you can run it using:
```bash
flutter pub get
flutter run
```

## Design Decisions
1. **Responsive Layout:** The layout adjusts between a 3-column `Row` on desktop widths (>900px) and a stacked `Column` on mobile widths.
2. **Architecture:** Instead of dealing with async reading from `rootBundle`, I parsed the `tour_overview.json` directly into a static Dart Map in `lib/data/tour_data.dart`. This keeps the UI fully synchronous and easy to read, as there is no async state requirement.
3. **Glassmorphism:** The glassmorphism effect is created simply using a `BoxDecoration` with a `surface.withOpacity(0.7)` and a shadow, as specified in the `design_tokens.md` to avoid the expensive `BackdropFilter`.
4. **Theme Setup:** The whole theme leverages `GoogleFonts` natively inside a `ThemeData` block in `app_theme.dart`, making token usage robust and reusable across the screen.

## Packages Used
- `google_fonts`
- `intl`
- `flutter_riverpod` (Included in `pubspec.yaml`, though it wasn't necessary for this static screen)
