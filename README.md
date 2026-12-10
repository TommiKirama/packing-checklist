# Packing Checklist

CSCI 4311 Mobile Application Development, Group Project, Topic 24.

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

## Contribution

<!-- M2 fills this in on Monday: one line from each member. -->

| Member | Matric no. | What they built |
|---|---|---|
| MUHAMMAD ZULNAZMI RAFIQI BIN AZHARY | 2311687 | |
| MUHAMMAD QHUDZAIREE BIN ZAINOL ABIDIN | 2311963 | |
| 'ALI KARAMI BIN MAT SUKRI | 2312983 | |
| MUHAMMAD IQBAL BIN ZULFIKRI | 2317077 | |

## Features checklist

<!-- Tick each one only after seeing it work on the emulator. -->

- [ ] 1. Four screens (list, detail, add/edit form, About) connected by bottom nav and Navigator
- [ ] 2. Model class with 5 fields, list of objects held in state
- [ ] 3. Full CRUD, delete with a confirm dialog
- [ ] 4. Data survives a full restart (shared_preferences)
- [ ] 5. Search as you type, plus filter by trip chip
- [ ] 6. Form validation (3 rules)
- [ ] 7. Custom widget reused in 2 places (`TripChip`)
- [ ] Twist: packed count per trip, updating live
- [ ] E2 Sort menu
- [ ] E3 Stats card
- [ ] E4 Swipe to delete + Undo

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
