# Sugarise

Sugarise helps people with diabetes decide if they can drink an instant drink right now, and if not, when. It tracks a 50g daily sugar budget (Permenkes No. 30/2013) over a rolling 24 hours, and uses blood glucose readings to make the verdict more accurate.

## Screenshots

| Budget | Pick a drink | Not yet alert |
|---|---|---|
| ![](screenshots/budget_over_limit.png) | ![](screenshots/budget_add_drink.png) | ![](screenshots/not_yet_alert.png) |

| Drinks | Add drink | Glucose journal |
|---|---|---|
| ![](screenshots/drinks.png) | ![](screenshots/add_drink.png) | ![](screenshots/journal.png) |

## MVVM

MVVM splits the app into three parts so each part only does one job.

- **Model** is the data and the rules. It has no idea any screen exists.
- **View** is what the user sees. It only shows data and passes taps to the ViewModel.
- **ViewModel** sits in the middle. It holds the state for a screen, calls the Model, and tells the View to rebuild when something changes (`ChangeNotifier` + `notifyListeners()`).

The flow is always one way: **View → ViewModel → Repository → SQLite**, and the data comes back the same way. The View never talks to the repository or the database directly.

### Model (`lib/models`, `lib/repositories`)

- Entities: `Drink`, `DrinkLog`, `GlucoseReading`.
- `RiskEngine` holds the logic: glycemic load (GI × carbs ÷ 100), the remaining budget (can go below zero), the verdict (Aman / Batasi / Tunda / Hindari) and the advisory banners.
- Each entity has a repository (`DrinkRepository`, `DrinkLogRepository`, `GlucoseRepository`) with full CRUD on a local SQLite database (`sqflite`).

### ViewModel (`lib/viewmodels`)

- `DrinkViewModel` holds the drink list and add / update / delete drinks.
- `LogViewModel` holds what the user drank (add / change / delete), the remaining budget, the verdict and the advice.
- `JournalViewModel` holds the glucose readings and the latest one.

All three are registered in `main.dart` with `MultiProvider`.

### View (`lib/views`)

- **Budget page** shows the advisory banner, the budget bar and the last 24 hours of drinks, with a dropdown to log a drink. Uses `LogViewModel`, `JournalViewModel` and `DrinkViewModel`.
- **Drinks page** lists the drinks. Tap one for the verdict, or edit it. Uses `DrinkViewModel`.
- **Drink form page** adds, edits and deletes a drink. Uses `DrinkViewModel`.
- **Verdict page** shows the verdict and the reason, and logs the drink. Uses `LogViewModel` and `JournalViewModel`.
- **Journal page** adds, edits and deletes glucose readings (20 to 600 mg/dL). Uses `JournalViewModel`.

Every page that shows data listens with `Consumer`, so it rebuilds by itself when the ViewModel calls `notifyListeners()`.

## How to run

Make sure Flutter is installed first (check with `flutter doctor`).

**Terminal**

1. Open terminal in the project folder
2. Run `flutter pub get`
3. Run `flutter run`, then pick the device

**VS Code**

1. Install the Flutter extension
2. Open the project folder
3. Pick the device at the bottom right
4. Press `F5` (or Run > Start Debugging)

For the unit test, run `flutter test`.

## Testing (AFL 3)

### Chosen functionality: the drink verdict

The core feature of Sugarise is answering "can I drink this now?". All of that logic lives in `RiskEngine` (`lib/models/risk_engine.dart`). It is pure Dart: no database, no widgets, and the current time is passed in as `now`. That makes it a good fit for unit testing, because every rule can be tested in isolation with a fixed clock and the results never depend on when the test runs.

### Logic being tested

In `test/risk_engine_test.dart`:

- `RiskEngine.remaining`: only drinks from the last 24 hours count toward the 50g budget.
- `RiskEngine.check`: all 4 verdicts.
  - **Aman**: low sugar, low glycemic load.
  - **Batasi**: glycemic load is 11 or more.
  - **Tunda**: not enough budget left, and it tells when the user can drink.
  - **Hindari**: the drink alone is over 50g sugar.

In `test/drink_form_test.dart` (widget test):

- Tapping **Save** on an empty drink form shows the "Please fill all field" message.

Every test follows **Arrange → Act → Assert**, with a comment marking each step.

The app comes with 4 sample drinks. Their sugar and carb values are estimates, so check them against the real label. The advice text is general guidance, not medical advice.

## Reflection

This assignment was a good learning experience. I have used MVVM before with Swift, so the structure felt familiar, and moving it to Flutter was mostly about matching the parts: `ChangeNotifier` plays the role of `@Observable`, and `Consumer` updates the view the way SwiftUI does it automatically. What I learned most was how much cleaner the code gets when the View only shows data. The verdict and budget logic lives in the Model, so I could test it without opening any screen, and I could change the UI without breaking the logic.

The challenge was deciding what to cut. My proposal was designed for native iOS, and some parts do not move to Flutter easily. I apologize that I still have not found a way to implement the camera barcode scan and the OCR of the nutrition label, so for now the user picks the drink from a list. I also have not implemented the Foundation Model, which in the proposal explains the verdict in natural language. For now the app shows a simple fixed sentence instead. I hope to add these in the final project.
