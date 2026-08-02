# HomeEase

A functional, multi-page prototype for **HomeEase**, an on-demand home-services app.
Built as a FlutterFlow candidate assignment — the code here mirrors FlutterFlow's
exported-code conventions so it maps one-to-one onto the visual editor.

**Live demo:** https://nighthawk1704.github.io/homeease-flutterflow/ · **Approach:**
[docs/APPROACH.md](docs/APPROACH.md) · **FlutterFlow steps:**
[docs/FLUTTERFLOW_BUILD_GUIDE.md](docs/FLUTTERFLOW_BUILD_GUIDE.md)

![Service catalog](docs/screenshots/catalog.png)

## What it does

1. **Service Catalog** — browse four services (Cleaning, Plumbing, Electrical,
   Babysitting), each with an icon and price. Tapping a card opens the booking page.
2. **Booking** — see the selected service and price, pick a one-hour slot between
   10:00 AM and 5:00 PM, and get a confirmation with the total to pay.

## Why it is built this way

The interesting part of this brief is not "two screens that work" — it is the
structure behind them. A few deliberate choices:

- **Services are data, not layout.** The four cards are driven by a `ServiceItem`
  list in app state and rendered by a single grid. Adding a fifth service is a
  one-line data change, not a new widget.
- **Slots are generated, not hardcoded.** `generateTimeSlots(10, 17)` produces the
  seven labels. The opening and closing hours are configuration.
- **Price has one source of truth.** `ServiceItem.formattedPrice` derives the
  `INR 100 / service` string from a numeric price and a unit, so it can never drift.
- **The card, the slot tile and the confirmation sheet are reusable components**,
  keeping the page files shallow and readable.

See [`docs/APPROACH.md`](docs/APPROACH.md) for the full write-up and
[`docs/FLUTTERFLOW_BUILD_GUIDE.md`](docs/FLUTTERFLOW_BUILD_GUIDE.md) for how to
reproduce the same app inside the FlutterFlow editor.

## Run it

```bash
flutter pub get
flutter run          # or: flutter run -d chrome
flutter test         # asserts the exact slot labels and price strings
```

## Tech

Flutter · go_router (navigation with typed page parameters) · provider (app state) ·
google_fonts (Plus Jakarta Sans) · intl (currency formatting).
