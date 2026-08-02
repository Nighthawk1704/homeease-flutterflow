# Approach & design rationale

This document explains how I read the brief, broke it down, and made the
implementation decisions — the reasoning behind the code, not just the result.

## 1. Reading the brief

The task is a two-page prototype for **HomeEase**, an on-demand home-services app:

- **Page 1 — Service Catalog:** a header and a grid of four services, each with an
  icon and price. Tapping a card navigates to the booking page, **passing the
  service name and price** so they can be shown contextually.
- **Page 2 — Booking:** a summary banner for the chosen service, a
  "Select a Time Slot (Today)" section, and seven one-hour slots from 10 AM to
  5 PM. Tapping a slot shows a confirmation with the exact message:
  *"Your booking for [Service] at [Slot] is successful! Total amount to pay:
  [Price]."*

The brief states it evaluates **problem-solving approach, logical thinking, and
FlutterFlow fundamentals** — so the goal is a solution whose *structure* shows
the primitives (data types, app state, page parameters, custom functions,
components, action triggers) were each chosen for a reason.

## 2. Decomposition

I split the work into four independent layers, built bottom-up so each was
verifiable before the next depended on it:

1. **Design tokens** — colours, typography, spacing (one source of truth).
2. **Data** — a `ServiceItem` type and the catalog in app state.
3. **Components** — reusable card, slot tile and confirmation sheet.
4. **Pages + navigation** — the two screens, wired with parameterised routes.

## 3. Key decisions (and the alternative I rejected)

| Requirement | The obvious way | What I did instead | Why |
|---|---|---|---|
| Four service cards | Hardcode four `Card` widgets | A `ServiceItem` **data type** + an **app-state list**, rendered by one grid | Adding or repricing a service is a one-line data change, not a layout edit |
| Seven time slots | Hardcode seven rows | A **custom function** `generateTimeSlots(start, end)` | Satisfies "dynamic or statically generated"; the hours are configuration |
| Price strings | Repeat `"INR 100 / service"` in several places | Derive it from a numeric price + a `PriceUnit` enum | One source of truth — the number and the label can never drift apart |
| Card / slot / sheet UI | Inline widgets in each page | Reusable **components** | Keeps page trees shallow; matches how FlutterFlow structures a project |
| Passing the service | One combined string | **Three page parameters** (name, price, unit) | FlutterFlow-idiomatic, and the booking page stays independently previewable |

The theme through all of these is the same: **push variability into data, keep
the layout fixed.** That is what makes the prototype easy to extend and what a
FlutterFlow reviewer is looking for.

## 4. Architecture

```
lib/
├─ flutter_flow/        theme · model + createModel · FFButtonWidget · util · nav
├─ backend/schema/…     ServiceItem data type (with derived price formatting)
├─ app_state.dart       the seeded catalog (FFAppState / provider)
├─ custom_code/         generateTimeSlots()
├─ components/          ServiceCard · TimeSlotTile · BookingSuccessSheet
└─ pages/               ServiceCatalogPage · BookingPage (each: widget + model)
```

The `*_widget.dart` / `*_model.dart` pairing and `createModel(context, …)`
mirror FlutterFlow's own exported structure, so this code maps one-to-one onto
the visual editor — see [`FLUTTERFLOW_BUILD_GUIDE.md`](FLUTTERFLOW_BUILD_GUIDE.md).

## 5. How each requirement is met

- **Header** — "Welcome to HomeEase! 👋" and the subtitle, the single emoji in
  the whole app.
- **Grid** — responsive: 2 columns on phones, 3–4 on wider screens, at a fixed
  card height so cards stay uniform and never overflow.
- **Navigation + parameters** — tapping a card calls
  `context.pushNamed('BookingPage', queryParameters: {name, price, unit})`; the
  route parses them back into typed page parameters.
- **Summary banner** — shows the passed name and formatted price.
- **Slots** — `generateTimeSlots(10, 17)` produces exactly the seven labels in
  the brief; a test locks them to the exact strings.
- **Confirmation** — a modal bottom sheet showing the exact required sentence,
  with **Back to Home** and **Dismiss** actions.

## 6. Verification

- `flutter analyze` — clean, zero warnings (unused imports / dead code are
  promoted to errors).
- `flutter test` — a unit test pins the slot labels to the brief's exact
  strings, and a widget test drives the whole catalog → booking → confirmation
  flow, asserting the passed price and the exact success sentence for both a
  per-service and a per-hour service.
- The screenshots below are captured from the release web build.

## 7. Screens

**Service Catalog**

![Service catalog](screenshots/catalog.png)

**Booking — slot selection**

![Booking page](screenshots/booking.png)

**Confirmation**

![Confirmation sheet](screenshots/confirmation.png)
