# Packing Checklist

CSCI 4311 Mobile Application Development, Group Project.

**Section 2 · Team Pemuda Pixel · Topic 24 — Packing Checklist**

An app for remembering what to pack for each trip, so the laptop charger
doesn't get left at the hostel again. You keep a list of items per trip and
tick them off as they go into the bag. Each trip chip shows how many of its
items are packed, for example "2 of 3 packed".

**Team members:** read the handout [docs/pdf/00-Team-Handout.pdf](docs/pdf/00-Team-Handout.pdf),
then follow your own lab sheet in [docs/pdf/](docs/pdf/) step by step.
(`docs/PLAN.md` and `docs/tasks/` hold the same plan in short form.)

## How to run

```
flutter pub get
flutter run
```

Tests: `flutter test`

If the Android build fails with "Could not close incremental caches", the
project and Flutter's package cache are on different drives. The line
`kotlin.incremental=false` in `android/gradle.properties` fixes it (already
added).

## Demo video

Full demo, all four members (unlisted): https://youtu.be/wYx6tsl9Bjk

## Contribution

| Member | Matric no. | What they built |
|---|---|---|
| MUHAMMAD ZULNAZMI RAFIQI BIN AZHARY | 2311687 | List screen grouped by trip, tick to pack, search, trip-chips row with live packed count and tap-to-filter (twist), E3 Stats card |
| MUHAMMAD QHUDZAIREE BIN ZAINOL ABIDIN | 2311963 | `PackItem` model with JSON, sample data, saving with shared_preferences, `TripChip` custom widget, About screen, README and recording |
| 'ALI KARAMI BIN MAT SUKRI | 2312983 | Repo setup and starter project, add/edit form with validation (3 rules), E2 Sort menu |
| MUHAMMAD IQBAL BIN ZULFIKRI | 2317077 | Bottom nav, item detail screen, delete with confirm dialog, edit button, trip progress bar, E4 Swipe to delete + Undo |

## Features checklist

- [x] 1. Four screens (list, detail, add/edit form, About) connected by bottom nav and Navigator
- [x] 2. Model class with 5 fields, list of objects held in state
- [x] 3. Full CRUD, delete with a confirm dialog
- [x] 4. Data survives a full restart (shared_preferences)
- [x] 5. Search as you type, plus filter by trip chip
- [x] 6. Form validation (3 rules)
- [x] 7. Custom widget reused in 2 places (`TripChip`)
- [x] Twist: packed count per trip, updating live
- [x] E2 Sort menu
- [x] E3 Stats card
- [x] E4 Swipe to delete + Undo

## The model

`PackItem` in `lib/models/pack_item.dart`:

| Field | Type | Example |
|---|---|---|
| item | String | Laptop charger |
| trip | String | Balik kampung, Dec |
| qty | int | 1 |
| packed | bool | false |
| essential | bool | true |

## How to check it survives a restart

1. Tick an item, add one, delete one.
2. Stop the app fully (press `q` in the terminal, or swipe it away on the phone).
3. Run it again. The changes and the chip counts are still there.

## AI use

We used Claude (Anthropic) to help plan the work and to write starter code,
lab sheets and documentation. Every member built, tested and can explain
their own part. Each member's signed AI declaration form is in
[docs/declarations](docs/declarations/):

- ['Ali Karami Bin Mat Sukri](docs/declarations/AI-Declaration-Ali-2312983.pdf)
- [Muhammad Qhudzairee Bin Zainol Abidin](docs/declarations/AI-Declaration-Qhudzairee-2311963.pdf)
- [Muhammad Zulnazmi Rafiqi Bin Azhary](docs/declarations/AI-Declaration-Zulnazmi-2311687.pdf)
- [Muhammad Iqbal Bin Zulfikri](docs/declarations/AI-Declaration-Iqbal-2317077.pdf)
