---
size: small
kind: feature
work_item: n/a
tracker_spec_url: n/a
run: until ready to build
progress: archived
schema_version: 4
---

# See a photo of the desk before you book

**What changes:** The booking page shows a photo of the desk. Today you only see its number.
**Why:** New colleagues book a desk and then cannot find it.

**Done when**
- [x] Choosing a desk shows its photo next to the map.
- [x] A desk without a photo looks the same as today.
- [x] The page still fits on a phone.

**Not included:** uploading photos from the booking page. Administrators already do that elsewhere.
**Decided for you:** the photo is small and opens larger when you choose it, like the room photos.
**Files:** `src/bookings/DeskDetails.tsx` and its test.
**Needs you:** no

**Result:** The photo is there, and desks without one are unchanged. All tests pass, with two new ones. An agent checked the page at phone width.
