# Building HomeEase in FlutterFlow

This is a step-by-step guide to reproduce the app inside the FlutterFlow editor.
The code in this repo is the blueprint; every piece below maps to a file in
`lib/`. It works on the **free plan** (visual builder, app state, custom code
expressions and web publishing are all included).

> Tip: build in this order — theme → data → app state → custom function →
> components → pages. Each step only depends on the ones above it.

---

## 1. Create the project

New Project → Blank → name it **HomeEase**.

## 2. Theme (Theme Settings)

Set the colours (Theme Settings → Colors) to match `flutter_flow_theme.dart`:

| Token | Hex |
|---|---|
| Primary | `#12695F` |
| Secondary | `#F4A340` |
| Primary Background | `#F7F6F3` |
| Secondary Background | `#FFFFFF` |
| Primary Text | `#14181B` |
| Secondary Text | `#57636C` |
| Alternate | `#E6E4E0` |
| Error | `#E5484D` |

Typography (Theme Settings → Typography): set the font to **Plus Jakarta Sans**
and the sizes/weights: Display Small 28/600, Headline Medium 22/600, Title
Medium 16/600, Body Medium 14/400, Label Medium 12/500.

## 3. Custom Data Type — `ServiceItem`

Data Types → Create. Add fields:

- `name` — String
- `price` — Integer
- `unit` — String (values `service` or `hour`)
- `icon` — String (icon name, optional; you can also fix icons in the card)

## 4. App State — the catalog

App State → Add State Variable `services`, type **List<ServiceItem>**, persisted
off. Set its default value to four entries:

| name | price | unit |
|---|---|---|
| Cleaning | 100 | service |
| Plumbing | 250 | service |
| Electrical | 300 | service |
| Babysitting | 100 | hour |

## 5. Custom Function — `generateTimeSlots`

Custom Code → Custom Functions → Add. Arguments `startHour` (int),
`endHour` (int); return type **List<String>**. Paste the body from
`lib/custom_code/functions.dart`. This returns the seven slot labels.

*Free-plan fallback:* if you'd rather avoid custom code, add another App State
list `timeSlots` seeded with the seven labels directly — the brief allows a
"dynamic **or statically generated**" list, so either is acceptable.

## 6. Components

Create three Components (Components → New).

**ServiceCard** — a Container (rounded 14, border, soft shadow) → Column of:
a tinted icon chip, a Spacer, the service `name`, the price label. Add a
component parameter `service` (ServiceItem) and an **On Tap** action (set later).
Build the price label `INR {price} / {unit}` from the parameter.

**TimeSlotTile** — a full-width Container (rounded 12, border, height ~60) → Row
of: a clock icon chip, the slot `label` (parameter, String), an "Available"
label, a chevron. Add an **On Tap** action (set later).

**BookingSuccessSheet** — a Column (rounded top) with a success check, the title
"Booking confirmed", the message text, and two buttons ("Back to Home",
"Dismiss"). Parameters: `serviceName`, `timeSlot`, `priceAmount` (all String).
Message: `Your booking for {serviceName} at {timeSlot} is successful! Total
amount to pay: {priceAmount}.`

## 7. Page — ServiceCatalogPage (set as the entry page)

- Column: header Text "Welcome to HomeEase! 👋", subtitle "What help do you need
  today?".
- **GridView** → *Generate Dynamic Children* from App State `services`; child is
  the **ServiceCard** component, its `service` bound to the grid item.
- ServiceCard **On Tap** → **Navigate To** BookingPage, passing parameters
  `serviceName = item.name`, `servicePrice = item.price`, `priceUnit = item.unit`.

## 8. Page — BookingPage

Add three **page parameters**: `serviceName` (String), `servicePrice` (Integer),
`priceUnit` (String).

- **Summary banner** — a primary-coloured Container showing `serviceName` and
  the price label built from `servicePrice` + `priceUnit`.
- Section header Text "Select a Time Slot (Today)".
- **ListView / Column** → *Generate Dynamic Children* from the custom function
  `generateTimeSlots(10, 17)` (or the App State fallback); child is
  **TimeSlotTile** with `label` bound to the item.
- TimeSlotTile **On Tap** → **Bottom Sheet** → show **BookingSuccessSheet**,
  passing `serviceName`, `timeSlot = item`, `priceAmount = "INR {servicePrice}"`.
- In the sheet, **Back to Home** → Navigate To ServiceCatalogPage (clear stack);
  **Dismiss** → close the bottom sheet.

## 9. Test & publish

- Run **Test Mode** and walk: tap Cleaning → banner shows Cleaning / INR 100 →
  tap "2:00 PM - 3:00 PM" → the sheet shows the exact success sentence →
  Back to Home returns to the dashboard.
- **Publish** (Free plan → free subdomain) and share the URL.

---

Cross-reference: the exact strings, colours and layout are all in this repo —
compare against `lib/` whenever a step is ambiguous.
