# App Store copy

Every string on the Zip Flip App Store product page, and the answers the App Store Connect record asks for. This is the source of truth: App Store Connect is where it is entered, but this is where it is written and reviewed. English (U.S.) only for 1.0.

Character limits are hard caps enforced by App Store Connect. Counts below were measured with `wc -m`, not estimated. **Paragraphs are single lines on purpose**: App Store Connect preserves line breaks, so hard-wrapped text would show ragged breaks on the store page. Paste each block as-is.

| Field | Limit | Notes |
|---|---|---|
| Name | 30 | Highest search weight |
| Subtitle | 30 | Second highest |
| Keywords | 100 | Comma-separated, no spaces between items |
| Promotional text | 170 | Editable without review |
| Description | 4000 | Barely indexed; does the selling |

**No emoji in Description or What's New.** **Never repeat a word between name, subtitle and keywords**: Apple indexes each term once. **No "Google" in the name, subtitle or keywords** (Apple guideline 2.3.7 on trademarked terms in metadata, 4.1(c) on other brands in app names, and Google's own rule against Google marks in product names). The description names Google Sheets in plain, informational text only, as "a Google Sheet", which Google's brand guidance allows when nothing implies endorsement.

---

## English (source), `en-US`

**Name** (26/30)

```
Zip Flip: Wrist Flashcards
```

**Subtitle** (27/30)

```
Spaced repetition on the go
```

**Keywords** (98/100)

```
flash,cards,spreadsheet,sheets,vocabulary,spanish,times,tables,study,learn,memorize,kids,quiz,exam
```

**Promotional text** (165/170)

```
Flip a card, check the answer. Missed cards come back, known ones wait longer. Write the cards in a sheet and send the link once. No iPhone needed. Pay once, no ads.
```

**Description** (2042/4000)

```
Flashcards on your Apple Watch.

Read the card, tap to flip, check the answer. Missed cards come back until they stick. Spanish words, times tables, capitals, anything worth learning, a few minutes at a time, wherever you are.

WHY IT STICKS
• Missed cards come back. Tap Again and the card returns later in the same round, and keeps returning until you get it.
• Known cards wait longer. Each Got it doubles the wait: tomorrow, then two days, four, eight, up to four months. A round holds only what is due today, plus up to five new cards a day in each deck.
• A minute is enough. A round is at most twenty cards. Flip, check, tap Got it or Again, and get on with the day.
• Practice before a test. Practice shows a deck in random order and leaves the schedule alone.

ON THE WATCH ALONE
Zip Flip runs on Apple Watch by itself and keeps working offline: on the bus, in the back seat, in a waiting room. It is made for watches set up through Apple Watch For Your Kids, which have no iPhone of their own, and works just as well on your own watch.

HOW IT WORKS
1. Write the cards in a Google Sheet. One tab per deck, column A for the front, column B for the back.
2. Share the sheet so anyone with the link can view it.
3. Make a Zip Flip link at zip-flip.app and send it to the watch in Messages, just once. One tap opens the app and every tab shows up as a deck.
4. Update the sheet anytime. The watch picks up new and changed cards within a few hours, or straight away with Refresh. No new link needed.

NOTHING IN BETWEEN
No account, no sign-in, no ads, no analytics. The watch reads the sheet straight from Google and keeps a copy on the wrist, together with your progress. Nothing passes through us, and no data is collected.

PAY ONCE
One purchase, no subscription, nothing to unlock later.

REQUIRES
Apple Watch with watchOS 10 or later. There is no iPhone app to install. Making the cards needs a Google account and a browser, on any computer, tablet or phone.

The source code is public at github.com/jakublipinski/Zip-Flip.
```

**What's New**: not shown for a first version.

---

## Screenshots

Six screenshots at **422 × 514** (Apple Watch Ultra 4 / Ultra 3, the size Silent Bell uses), PNG, no alpha. One size is enough; App Store Connect scales it for the other watches. Files: `screenshots/en-US/`. Content is the public demo sheet "Zip Flip demo" (tabs Spanish and Times tables). Upload in this order, which follows the story: flipping first, setup last.

1. `1-front.png`: card front, "the dog", Tap to flip
2. `2-back.png`: card back, "el perro", Again and Got it
3. `3-times-tables.png`: card back, 7 × 8 = 56
4. `4-decks.png`: deck list, one deck per tab of the sheet
5. `5-deck.png`: the Spanish deck, Start and Practice
6. `6-first-run.png`: first launch, "Open a Zip Flip link on this watch" and the Try the demo sheet button

Screens 1 to 5 come from a Debug simulator build with `-spreadsheetID 1cNZXcCzeZ38MeHd65XQtlXPENi-okP4WxD9e1AhPNMA` and `-zfScreen session:0`, `session:0 -zfFlip YES`, `session:1 -zfFlip YES`, (none), `deck:0`; screen 6 from a Release build after a fresh install, because Debug shows a "Last link" line there. The simulator's clock cannot be overridden on watchOS (`simctl status_bar` answers "not supported on this platform"), so the time is whatever it was.

---

## App Store Connect record

**Platform**: iOS (the watch app ships inside the iOS container; App Store Connect has no watchOS platform).

**Bundle ID**: app.zip-flip.ZipFlip. **SKU**: ZIPFLIP1 (any unique string; never shown).

**Primary language**: English (U.S.).

**Category**: primary **Education**, secondary **Productivity**. Not the Kids category: it is optional, it is a one-way choice for the app, and the app is not built around it.

**Price**: USD 4.99, all countries and regions. No in-app purchases.

**Copyright**: `2026 Jakub Lipiński`

**URLs**
- Support URL: https://zip-flip.app/support.html
- Marketing URL: https://zip-flip.app/
- Privacy Policy URL: https://zip-flip.app/privacy.html

**Age rating**: every content question None or No, which gives **4+**. Notes on the questions that need a thought:
- Unrestricted web access: No. The app talks to Google Sheets only, for the sheet in its link.
- User-generated content: No. The cards are the user's own sheet, shown only on their own watch; nothing is shared between users.
- Messaging, advertising, gambling, parental controls, age assurance: No.

**Content rights** ("Does your app contain, show, or access third-party content?"): **No**. The app ships no third-party content; it shows the user's own spreadsheet.

**Export compliance**: answered by `ITSAppUsesNonExemptEncryption = false` in the watch app's Info.plist (HTTPS only).

**App Privacy**: **Data Not Collected**. Checked against the code: the only network calls go to `docs.google.com` (`htmlview` for the tab list and `export?format=csv` per tab, ZipFlipCore Links.swift and Transport.swift), for the sheet the user chose. There is no server of ours, no analytics SDK, no crash reporter. Apple defines collecting as sending data off the device in a way that the developer or its partners can access, and neither applies. Privacy policy URL as above.

**Sign-in required**: No.

## App Review notes

Paste into "Notes" under App Review Information (limit 4000 characters). Contact details are entered there separately. No demo account is needed: turn off "Sign-in required".

```
Zip Flip is a watch-only app. Everything runs on Apple Watch and there is no iPhone app; the iOS app in the package is only the container that delivers the watch app. It is made for watches set up through Apple Watch For Your Kids, which have no iPhone of their own, so it has no account and no sign-in.

QUICKEST WAY TO TRY IT
1. Open Zip Flip on the watch. The first screen says "No cards yet".
2. Tap "Try the demo sheet" (scroll down a little on a small watch). The app loads our public demo sheet and shows two decks, Spanish and Times tables.
3. Tap Spanish, then Start. Tap the card to flip it, then tap Again (the card comes back later in the round) or Got it (the card waits until a later day).
4. Practice on the deck screen goes through the deck in random order and changes nothing.
5. About, at the bottom of the deck list, has Refresh and "Forget this sheet", which returns to the first screen.

HOW CUSTOMERS ADD THEIR OWN CARDS
The cards come from a Google Sheet that the customer shares as "Anyone with the link can view". On zip-flip.app they turn the sheet's address into a Zip Flip link (a Universal Link on zip-flip.app) and send it to the watch in Messages. Tapping the link on the watch opens Zip Flip with that sheet; each tab of the sheet becomes a deck. To try this path, send this link in Messages to the Apple Account used on the review watch and tap it on the watch:
https://zip-flip.app/s/?id=1cNZXcCzeZ38MeHd65XQtlXPENi-okP4WxD9e1AhPNMA
It opens the same demo sheet as the button. The sheet itself, readable by anyone: https://docs.google.com/spreadsheets/d/1cNZXcCzeZ38MeHd65XQtlXPENi-okP4WxD9e1AhPNMA

NETWORK AND PRIVACY
The app only contacts docs.google.com, to read the sheet. There is no server of ours, no analytics and no tracking; cards and progress stay on the watch, and the app keeps working offline with the cards it saved. The source code is public: https://github.com/jakublipinski/Zip-Flip
```
