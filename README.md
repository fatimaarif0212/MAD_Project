# Smart Study Planner

CS 442 Mobile Application Development - Fall 2026 - Lab: Events and Layout Polish

Flutter app: plan tasks, focus timer (design only for now), stats, streak, private journal.
The task list lives in **one** Riverpod Notifier (in memory, resets on restart; Drift/Firebase come in later labs).

## Run
```bash
flutter pub add flutter_riverpod go_router
flutter run -d chrome
```

## Structure
| Folder | What |
|---|---|
| `lib/app/` | router, theme, `Gap` spacing (8 / 16 / 24) |
| `lib/data/` | `Task` model, `TasksNotifier` (the ONE place that changes the list), sample data |
| `lib/presentation/screens/` | one file per screen |
| `lib/presentation/widgets/` | shared widgets: `AppCard`, `PrimaryButton`, `SectionTitle`, `ScreenBody` |

## Events (Event Map)

| Screen | What the user does | What the app does | Done |
|---|---|---|---|
| Welcome | Taps Login / Sign up | Goes to Login / Sign up | ☐ |
| Login | Taps Login with an email without "@" | Shows "Email must contain @", stays | ☐ |
| Login | Taps Login with password under 6 characters | Shows "Password must be at least 6 characters", stays | ☐ |
| Login | Taps Login with valid data | Goes to Home (fake login) | ☐ |
| Sign up | Empty name / bad email / short password / passwords differ | Shows the error under that field | ☐ |
| Sign up | Taps Create account with valid data | Goes to Home (fake) | ☐ |
| Home | Taps a task card | Opens Detail for THAT task (`/task/:id`) | ☐ |
| Home | Taps the circle icon on a card | Toggles done; icon, strike-through and progress bar update | ☐ |
| Home | Taps the + button | Opens Add Task | ☐ |
| Home | Types in "Search tasks" | List filters by title; "No matching tasks" if none | ☐ |
| Home | Deletes all tasks | Shows "No tasks yet!" with + Add Task button | ☐ |
| Add Task | Taps Save with empty title | Shows "Please enter a title", stays | ☐ |
| Add Task | Taps Save without course or deadline | Shows the error, stays | ☐ |
| Add Task | Taps Save with valid data | Adds the task, "Saved", goes back, Home shows it | ☐ |
| Add Task | Taps Cancel | Goes back without saving | ☐ |
| Detail | Opens an id that does not exist | Shows "Item not found" | ☐ |
| Detail | Taps the delete icon | Asks "Delete this item?" | ☐ |
| Detail | Cancel / Delete in the dialog | Closes dialog / goes back and removes the task | ☐ |
| Detail | Taps Mark done / Mark pending | Toggles status; Home updates at once | ☐ |
| Detail | Taps Start Timer | Opens Timer | ☐ |
| Courses | Taps + | Opens Add Course popup (saving courses comes later) | ☐ |
| More | Taps Streak / Journal / Settings | Opens that screen | ☐ |
| More | Taps Log out | `context.go('/welcome')` | ☐ |
| Journal | Taps Use fingerprint | Unlocks the entries (real fingerprint later) | ☐ |
| Settings | Changes focus/break time, switches | Value changes on screen | ☐ |
| Timer | Taps Start / Pause / Reset | SnackBar "Timer will work in a later lab" (countdown comes later) | ☐ |

## Layout (checklist on every screen; tested at 360, 600 and 1000 px)
Spacing only 8/16/24 (`Gap`), theme text styles, no overflow, forms scroll, empty states, same widget for the same job, every body wrapped in `ScreenBody`.

| Screen | Passes | Screen | Passes |
|---|---|---|---|
| Home | ☐ | Add Task | ☐ |
| Task Detail | ☐ | Login | ☐ |
| Sign up | ☐ | Courses | ☐ |

## Data

**Path:** A (Drift, local database)

| Screen | Data it shows or changes | Source | Read, Add, Update, Delete |
|---|---|---|---|
| Home | List of tasks, progress, search | Drift | Read |
| Add Task | New task (title, course, due, notes) | Drift | Add |
| Task Detail | One task, toggle done, delete | Drift | Read, Update, Delete |
| Courses | Task count per course | Drift | Read |
| Streak, Journal, Stats, Timer, Settings | - | home | home |

### Not done yet (home)
- Courses stored in the database
- Stats, Streak and Journal on real data

### Screenshots (360 px and 1000 px)
`docs/home_360.png`, `docs/home_1000.png`, `docs/add_360.png`, `docs/add_1000.png`

## Commit
```bash
git add .
git commit -m "lab-events"
git push
```
