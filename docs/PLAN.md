# Team plan: Packing Checklist (Topic 24)

**The full, step-by-step versions are the PDFs in `docs/pdf/`:** the Team
Handout (everyone) and one lab sheet per member. This file is the short form.

The rules come from two files: `topic-24-packing-checklist.pdf` and the
grading sheet (`CSCI 4311 Group Project ... Grading Sheet.docx`).

**Deadline: Tuesday 15 December.** Aim to submit by Tuesday noon, not 4:59 pm.

## Who does what

| | Member | Matric | Role | Task sheet |
|---|---|---|---|---|
| M1 | MUHAMMAD ZULNAZMI RAFIQI BIN AZHARY | 2311687 | List screen, search, trip chips (the twist), E3 Stats card | `docs/tasks/m1-list.md` |
| M2 | MUHAMMAD QHUDZAIREE BIN ZAINOL ABIDIN | 2311963 | Model + JSON, sample data, saving (shared_preferences), TripChip widget, About screen, README | `docs/tasks/m2-data.md` |
| M3 | 'ALI KARAMI BIN MAT SUKRI | 2312983 | Repo owner, add/edit form, validation, E2 Sort menu | `docs/tasks/m3-form.md` |
| M4 | MUHAMMAD IQBAL BIN ZULFIKRI | 2317077 | Bottom nav, detail screen, delete confirm, edit, E4 Swipe + Undo | `docs/tasks/m4-detail-nav.md` |

How the grading sheet is covered:

| Grading item | Owner |
|---|---|
| Core 1: four screens + navigation | M4 (nav + detail), M1 (list), M3 (form), M2 (About) |
| Core 2: model with 5+ fields, list in state | M2 (model), M1 (list in state) |
| Core 3: full CRUD + delete confirm | M3 (create, update form), M4 (read one, delete confirm, edit button), M1 (list) |
| Core 4: survives a full restart | M2 |
| Core 5: search / filter | M1 |
| Core 6: form validation, 2+ rules | M3 |
| Core 7: custom widget used in 2 places | M2 builds `TripChip`; M1 and M4 use it |
| Twist: packed count per trip | M1 (chips row), M4 (progress bar) |
| Extensions (3): E2 Sort, E3 Stats, E4 Swipe + Undo | M3, M1, M4 |
| README (how to run, checklist, contribution table) | M2 collects it; everyone writes their own row |
| 2-minute recording | M2 records, everyone checks it |

## Schedule

| Day | What | Grading sheet item |
|---|---|---|
| **Thu 10 Dec** | M3 pushes the starter project and invites everyone. Everyone clones it and runs it once. | — |
| **Fri 11 Dec** | **Task 1.** M2 goes first: model + sample data merged **by Friday 12 noon**, because everyone uses them. Then M1, M3, M4. | Milestone 1: 4 screens, navigation, dummy data |
| **Sat 12 – Sun 13 Dec** | **Task 2.** Saving, search, the twist, delete, edit, validation. | Milestone 2: CRUD, search, survives restart |
| **Mon 14 Dec** | **Task 3.** Extensions, **in this order**: M1 (E3) → M3 (E2) → M4 (E4). All three edit the list screen file, so each person pulls first. M2 does the README. | Extensions, README |
| **Tue 15 Dec** | Full test on the emulator, record the 2-minute video, rehearse, zip, submit. | Submission check |

## The starter project

Every file in the app already exists as a small **stub** that runs. Each stub
has a comment at the top saying who owns it. You replace the inside of your
own files. Do not change other people's files, except where your task sheet
says so (only the extension steps on Monday do this).

Some constructors are agreed between members and must not change, because
other people's code calls them. They are marked "Agreed contract" in the stub.

```
lib/
  main.dart                      starter (nobody needs to change it)
  shell_screen.dart              M4
  models/pack_item.dart          M2
  data/sample_items.dart         M2
  services/storage.dart          M2
  widgets/trip_chip.dart         M2
  screens/about_screen.dart      M2
  screens/checklist_screen.dart  M1   (M3 and M4 add small parts on Monday)
  screens/item_form_screen.dart  M3
  screens/item_detail_screen.dart M4
  New files on Monday:
  widgets/stats_card.dart        M1   (E3)
  utils/sort_items.dart          M3   (E2)
  widgets/sort_menu_button.dart  M3   (E2)
  widgets/swipe_to_delete.dart   M4   (E4)
```

## Git: how we work

We use one GitHub repo. **Nobody pushes straight to `main`.** You work on
your own branch and open a Pull Request (PR). This keeps `main` always
working, and the commit history shows who built what. The grading sheet
checks both.

### Once (everyone)

1. Accept the GitHub invite email from M3.
2. Tell git who you are (use the email of your GitHub account):
   ```
   git config --global user.name "Your Name"
   git config --global user.email "you@example.com"
   ```
3. Clone and run:
   ```
   git clone https://github.com/TommiKirama/packing-checklist.git
   cd packing-checklist
   flutter pub get
   flutter run
   ```
   You should see "List screen: Member 1". That means the starter works.

### For every task

```
git checkout main
git pull                         # get everyone's latest work first
git checkout -b m1-task1         # a NEW branch for each task
```

Write your code. Run the app. Then save your work often, in small steps:

```
git add .
git commit -m "Group items by trip on list screen"
git push -u origin m1-task1      # first push of this branch
git push                         # later pushes
```

When the task works, open GitHub, click **Compare & pull request**, then
**Create pull request**.

### Reviewing a PR

Each PR is checked by the next member: M1 → M2 → M3 → M4 → M1.
The reviewer opens the PR and looks at the **Files changed** tab:

- Did they only change their own files (or what their sheet says)?
- No leftover `print(...)` lines or commented-out old code?

If both look fine, click **Merge pull request**. If the reviewer is not
available within a few hours, M3 can merge.

### Rules

- **Always `git pull` on `main` before starting a new branch.**
- **Commit small and often**, at least once per step in your sheet. One huge
  commit the night before looks bad on the grading sheet.
- **Run `flutter analyze` before you push.** It should say "No issues found".
- **Never commit the `build/` folder.** The `.gitignore` already stops this.

### If git shows a conflict

This mostly happens on Monday, when three people edit `checklist_screen.dart`.

1. `git checkout main` and `git pull`
2. `git checkout your-branch` and `git merge main`
3. Open the file. Look for `<<<<<<<`, `=======`, `>>>>>>>`. Keep both
   people's lines (usually you want both), delete the markers.
4. `flutter analyze`, run the app, then `git add .`, `git commit`, `git push`.

If you're stuck, don't force anything. Ask the group or paste the error to
Claude.

## The viva: everyone must know the whole app

The grading sheet says: *"Any part of the core spec is fair game, whoever
wrote it"* and *"if a student cannot explain a line, they cannot keep its
marks"*. So:

- **Write your own code yourself.** Your task sheet gives the code. Type it
  (or paste it), but read every comment and make sure you can explain each
  line.
- **On Tuesday, each member explains their files to the other three.**

Example questions from the grading sheet, and where the answer is:

| Question | File | What to point at |
|---|---|---|
| Where does validation happen? | `screens/item_form_screen.dart` | the `validator:` on each field, and `_formKey.currentState!.validate()` in `_submit()` |
| Where is an item saved? | `services/storage.dart` | `Storage.save()`: `jsonEncode` then `prefs.setString` |
| Where is the list filtered? | `screens/checklist_screen.dart` | `final visible = _items.where(...)` in `build` |
| Where is delete confirmation shown? | `screens/item_detail_screen.dart` | `_delete()`: `showDialog` with Cancel / Delete |
| Where does the model convert to/from JSON? | `models/pack_item.dart` | `toJson()` and `PackItem.fromJson()` |
| Which widget is reused, and where? | `widgets/trip_chip.dart` | used in `checklist_screen.dart` (chips row) and `item_detail_screen.dart` (with `showBar: true`) |
| Where is the twist count worked out? | `screens/checklist_screen.dart` | inside `itemBuilder` of the chips row: two `.where(...).length` |

## Presentation (Week 11): 8-minute live demo + 2 minutes questions

Boot the emulator **before** your turn. Everyone speaks about their own part.

| Time | Who | Shows |
|---|---|---|
| 0:00–1:30 | M2 | What the app is, the model, the About screen |
| 1:30–3:30 | M1 | List grouped by trip, search, trip chips updating live, stats card |
| 3:30–5:30 | M3 | Add an item with wrong input (validation), edit an item, sort menu |
| 5:30–7:30 | M4 | Detail screen with progress bar, delete with confirm, swipe + Undo |
| 7:30–8:00 | M2 | Stop the app fully, restart it: everything is still there |

## Submission checklist (Tue 15 Dec)

- [ ] `flutter analyze` says no issues, and `flutter test` passes
- [ ] Full test on the emulator: add, edit, delete, tick, search, sort, swipe + undo, restart
- [ ] README complete: how to run, features checklist ticked, contribution table
- [ ] 2-minute screen recording
- [ ] Zip **without** `build/` (run `flutter clean` first), or a repo link with the lecturer added
- [ ] Grading sheet section 1 (Group Details) filled in: extensions E2, E3, E4
- [ ] Submitted on iTaleem
