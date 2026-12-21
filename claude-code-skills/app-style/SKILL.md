---
name: app-style
description: The look and the UI bar shared by Marco's Apple apps (Refrain, Term, Timebound, NeuroCards, and any new SwiftUI app of Marco's). Use whenever building, changing, reviewing or testing UI in one of them — bars and headers, page titles, what scrolls under the bar, toolbar buttons, sheets, motion and polish — and before judging whether a screen is finished.
---

# The look of Marco's apps

Marco's standard for UI is very high: no bugs, nothing that jumps, clips, flashes or lags, and no screen that looks unfinished in any size, orientation, theme or language. Every screen is checked by looking at it, not by reading the code.

When Marco states a new preference about the look that should hold in every app, add it to this file (and say so), not only to the project's memory.

## The bar at the top of a page

Content that scrolls up passes on under the title through a **progressive blur**: Apple's **soft scroll edge effect**. It stays visible, blurring more towards the top.

```swift
.scrollEdgeEffectStyle(.soft, for: .top)   // on the scroll view, or on the TabView for all its pages
```

Set it on a sheet's pages too, since a sheet doesn't take it from the tab view.

Never use these two instead:
- **Gradient scrim:** a fill in the page's colour, solid behind the title and fading out below. Content disappears into colour instead of showing through. Refrain 1.2.2 build 12 shipped one over the soft edge, and Marco saw it at once as "a solid header with a soft edge".
- **Hard scroll edge** (`.hard`, iOS 27's default under a bar in some places): a solid band ending in a line.

On the Mac, the soft edge doesn't draw under a toolbar whose band is hidden. Hide the band (`toolbarBackgroundVisibility(.hidden, for: .windowToolbar)`) and lay a material blur over the top of the page, masked to fade out below the toolbar. Use a material, not the page's colour:

```swift
Rectangle().fill(.regularMaterial)
    .frame(height: toolbarHeight + 28)
    .mask(LinearGradient(stops: [.init(color: .black, location: 0),
                                 .init(color: .black, location: (toolbarHeight - 6) / (toolbarHeight + 28)),
                                 .init(color: .clear, location: 1)],
                         startPoint: .top, endPoint: .bottom))
    .offset(y: -toolbarHeight)
    .allowsHitTesting(false).accessibilityHidden(true)
```

Refrain's `FadesUnderBar` in `Refrain/Design/Components.swift` does this. It fades in as the page leaves its resting place, so nothing at rest is dimmed.

## Page titles

A tab's first page, Settings and a sheet's first page have a **large title on the left**, in the app's title font. It sits in the system's bar, level with the buttons, and stays put as the page scrolls. It never shrinks to a small centred title. A page pushed from another has the small centred title from the start, beside the back button, so it never jumps either.

```swift
content
    .navigationTitle(title)
    .navigationBarTitleDisplayMode(.inline)
    .toolbar(removing: .title)
    .toolbar {
        ToolbarItem(placement: .topBarLeading) {
            Text(title).font(.pageTitle)            // the app's large title font, e.g. Fraunces 34
                .foregroundStyle(Palette.ink)
                .lineLimit(1).fixedSize()
                .dynamicTypeSize(...DynamicTypeSize.xxxLarge)   // shares the bar's line with buttons
                .accessibilityAddTraits(.isHeader)
        }
        .sharedBackgroundVisibility(.hidden)
    }
```

Keep the title in the system's bar. Hiding the bar for a header of your own left a gap behind it when it first appeared, in Term.

On an iPad, a tab page's title goes under the floating tabs instead (`.navigationBarTitleDisplayMode(.large)`), because a long title has no room beside them.

The code is in Timebound `Timebound/Settings/SheetScroll.swift` (`LargeSheetTitle`) and Refrain `Refrain/Design/Components.swift` (`PageTitle`).

## Buttons in the bar

- A single icon button gets its own round glass.
- Two icon buttons share one glass capsule at the system's own width: a plain `ToolbarItemGroup` of the two (about 104 points on iPhone). Don't draw a tighter capsule of your own. Refrain tried an 88-point one (40 points to each icon), and on a real iPhone Marco found it too narrow. See Refrain's `Refrain/Design/BarPair.swift`.
- Don't put a fixed frame or padding on an icon in a shared glass group either: it widens the glass past the system's width and leaves a gap in the middle. See NeuroCards commit 217cf771.
- The Mac keeps its own toolbar buttons.

## Settings and form sheets

Settings, its pages and sheets made of rows (Get Info, an editor) look as Term's and NeuroCards' do:

- **The page** is a shade darker than the system's raised sheet grey: `#141414` in dark, `#F7F7F7` in light. Set it as the sheet's `presentationBackground` too.
- **Cards** are `#1A1A1A` (white in light), with a 1-point hairline edge (`#252525`, `#EBEBEB` in light), corner radius 24. Rows inside are inset 20 points and at least 52 tall, with a hairline between each two, inset 20 points on both sides.
- **A card's label** sits above it at the card's edge (6 points in): DM Sans 11, semibold, tracked 1.5, in capitals, in the faintest ink. Give it its words as its accessibility label, so VoiceOver doesn't spell the capitals.
- **A status chip**, such as iCloud's, is a capsule in a field face a shade below the card (black at 24% in dark, ink at 5% in light), with a coloured dot and a word or two.
- **Build the cards yourself**, in a `ScrollView`. Don't use a grouped `Form` for them. A form draws each row as its own cell, and with DM Sans a row's height falls between pixels, so at some rows the cells don't meet and the page shows through as a faint line across the card. A form also can't draw an edge around a section. On the Mac, give switches `.toggleStyle(.switch)` and `.controlSize(.mini)`, and let their words take the row's width so the switch sits at the end.

The code is in Refrain's `Refrain/Design/Cards.swift` (`CardPage`, `CardSection`, `Card`, `Eyebrow`, the row types), Term's `Term/UI/Forms.swift` (`FormCard`) and NeuroCards' `NeuroCards/Settings/SettingsGroups.swift`.

## The standard every screen is held to

Check each of these by looking, on a simulator or the Mac app:

- **Every shape:** iPhone in portrait and landscape; iPad in portrait, landscape, Split View and small Stage Manager windows; the Mac at small and large window sizes. Nothing clips, overlaps a bar, or leaves a gap.
- **Motion:** nothing jumps, flashes a placeholder, stutters or lands a frame late. Scroll positions hold where they should. Sheets and menus open and close cleanly. A row lifted for its menu looks clean, with nothing behind showing through.
- **Light and dark**, Increase Contrast, **Reduce Motion** (large moves become fades), and the largest **Dynamic Type** sizes, where tiles widen and text wraps whole rather than mid-word.
- **VoiceOver:** every control has a name, decoration is hidden, on/off state is spoken, and rows read as one element.
- **Every language the app has:** new user-visible text goes into all of them, with the words the app already uses. Long translations still fit.
- **Empty, one-item and huge data:** each says what it is, and a large library stays fast.
- **Tap targets** of at least 44 points. Taps respond at once. A second tap never fires a stray action.
- **System parts** (section index, tab bar collapse, form hairlines) are left as the system draws them, unless they're actually broken.
