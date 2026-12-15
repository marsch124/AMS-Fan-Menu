# AMS Fan Menu 0.7.13 (build 23, 15 Dec 2026) - Specification

## Purpose

macOS has no built-in setting for fan speed. AMS Fan Menu is a Mac-only menu bar app (no Dock icon) that lets the owner choose how the fans run, shows the fan speeds and temperatures live, and always hands the fans back to the Mac when something looks unsafe. The well-known reference app is Macs Fan Control.

It is installed directly on the Mac, not through TestFlight, because a sandboxed app cannot set fans.

## Hardware it is made for

- MacBook Pro 16-inch 2021 (MacBookPro18,2, M1 Max), with two fans. Apple Silicon, macOS 15 or later.
- Measured 24 Nov 2026: in Automatic this Mac stops both fans completely (speed 0, hand-over state 3, target 0) when the chip is cool (seen at about 63°), and runs them at about 1,500 to 1,900 when it is warm (70° to 80°). So the lowest speed the app can set (1,499) is the lowest RUNNING speed. Up to 0.2 this made Automatic quieter than Quiet; from 0.3 Quiet can let the fans rest (see "Quiet lets the fans stop"). The panel and the graph show the true 0.
- The speed ranges are read from the Mac, not fixed. On this Mac the lowest speed is 1,499 turns a minute for both fans. The top speed is 5,348 for the left fan (fan 0) and 5,776 for the right fan (fan 1).

## Menu bar item

- A hand-drawn fan mark only, no figure.
- Black (white at night) means the Mac decides. Blue means your choice is on: AMS Fan Menu runs the fans (any choice except Automatic), also while Quiet lets the fans rest (0.3).
- Hover text: "Fans: the Mac decides" or "Fans: you decide (Cool)" (with the name of the choice in use). From 0.2 a second line gives the figures, for example "Left 1,776 · Right 1,868 · Chip 72°". The mark itself stays without a figure.
- A left click opens the panel. From 0.7 a right click or control-click shows a short menu instead (see "Right-click menu (0.7)"). The panel does not take the keyboard away from the app in front.
- The item has the autosave name "fanMenu". If the Mac moves its saved place to the far left (a value above 1000) and the item is out of sight for 10 seconds, the app puts it back at its home place, 190 points from the right edge.

## Panel

From top to bottom:

1. Header: app tile, name, version, and a gear that opens Settings.
2. Fan speeds, for example "Left 1,776 - Right 1,868", live, updated once a second while the panel is open.
3. Temperatures, for example "Chip 72° · Graphics 64° · Battery 36°" (Celsius).
   - Chip is the average of the processor core sensors Tp01, Tp05, Tp09, Tp0D, Tp0H, Tp0L, Tp0P, Tp0T, Tp0X, Tp0b.
   - Graphics is the average of Tg05, Tg0D, Tg0L, Tg0T.
   - Battery is the average of TB1T, TB2T.
   - Values outside 5 to 130 are ignored.
   - From 0.5 a second line, "Storage 41° · Case 31°": Storage is the average of the sensors TH0a and TH0b (the built-in storage), Case the average of Ts0P and Ts1P (the case under the hands, left and right of the trackpad). Measured 25 Nov 2026: storage 31°, case 30°.
   - From 0.5 a block "Power" (slate since 0.7.13, teal before) with the line "Whole Mac 42 W": the sensor PSTR, what the whole Mac uses now, in watts. Measured 25 Nov 2026 at light work: about 42 W.
   - Good to know: Apple documents none of these sensors (storage, case, power). The names are the ones fan tools commonly use, so the figures are the Mac's own but their meaning is by common use.
4. Status line: "The Mac decides" or "You decide: Cool" (with the choice in use).
5. The six choices. From 0.7.4 the order is: the four buttons (Automatic, Quiet, Cool, Full), then the My speed panel, then the "For" line, then Follow temperature, a slim panel since 0.7.5 (see "The My speed panel (0.7.4)" and "The Follow temperature panel (0.7.5)"). Before 0.7.4 the "For" line stood directly under the four buttons, My speed and its slider came after it, then Follow temperature.
6. The line "For" (0.2; from 0.7.4 under the My speed panel, above Follow temperature): 1m (from 0.7.2), 3m and 5m (from 0.7.9), 10m, 30m, 1h, No end (was "Until I change" before 0.7.9). From 0.7.9 the labels are short and the buttons have 4-point side padding and 3-point gaps so all seven fit on one line.
7. When needed, an amber note (helper approval, too hot, after wake, helper update).
8. At the bottom, the small graph of the last 15 minutes (0.2). From 0.6 a caption under it names the temperature it shows: "Chip, last 15 minutes · tap for the large graph" (before 0.6: "Last 15 minutes · tap for the large graph"); with the setting `smallGraph` on battery or case the first word is "Battery" or "Case".

The choice in use is shown in full colour with white words. The others are pale.

## The six choices

| Choice | Colour | What it does |
|---|---|---|
| Automatic | green | The Mac decides. |
| Quiet | blue | Lowest speed by default; from 0.2 the owner's own Quiet percentage (0 % to 40 %, default 0 % = lowest speed). From 0.3, while the chip is cool, the fans may rest (see below); the Quiet speed is held again as soon as the Mac runs them faster. |
| Cool | blue | Half speed by default (50 % of the way from lowest to top); from 0.2 the owner's own Cool percentage (30 % to 90 %, default 50 %). |
| Full | blue | Top speed. |
| My speed N % | blue | A slim panel with a slider inside (0.7.4; before: a tall button and a slider on a line of its own). 0 % is lowest, 100 % is top. Both fans together, each on its own range. Dragging the slider switches to My speed, and so does a tap on the words. |
| Follow temperature | coral | The speed follows the chip temperature. From 0.7.5 a slim panel, 28 points tall, "Follow 65° to 95°" with one line and two knobs, Start and Full (below, and "The Follow temperature panel (0.7.5)"). Before: a tall button and two slider lines. A tap on the words switches to it; dragging a knob does not. |

Follow temperature in detail:

- Knobs (0.7.5; before: two sliders): Start (default 65, range 40 to 85) and Full (default 95, range 60 to 100), on one line that covers 40 to 100. Steps of 5. They are always at least 10 apart; moving one pushes the other.
- Share = (chip - Start) / (Full - Start), limited to 0 to 1. The speed runs from lowest to top by that share.
- The chip temperature is smoothed over the last 3 readings.
- A new speed is sent only if it differs from the last one by 100 turns or more.

## Your own Quiet and Cool (0.2)

Settings has "Your speeds": Quiet from 0 % to 40 % (default 0 % = lowest speed) and Cool from 30 % to 90 % (default 50 % = half speed), in steps of 5. The percentage is the share of the way from each fan's own lowest to its own top. The words under the two buttons follow: "lowest speed", "half speed", or for example "40 % speed".

## Quiet lets the fans stop (0.3)

Before 0.3 Quiet always held both fans at the Quiet speed (at least the lowest running speed, 1,499 on this Mac), while the Mac in Automatic stops its fans (0 turns) when the chip is cool (about 63°). So Automatic could be quieter than Quiet. From 0.3 the fans may stop while Quiet is on.

- The app can never set a fan below its lowest running speed, so a rest is done by giving the fans to the Mac, which stops them when it finds it cool enough. The status line then says "You decide: Quiet · fans resting". The Quiet button stays in full colour and the menu bar mark stays blue (blue = the choice is on, here Quiet including its rest). The choice in use stays Quiet.
- Rest begins: while Quiet is on and held, the chip has been at 60° or less for 30 seconds (`coolBelow` 60, `coolFor` 30 s). The app gives the fans to the Mac.
- Rest ends: the Mac runs a fan more than 150 turns faster than the Quiet speed for 4 seconds (`overBy` 150, `overFor` 4 s). The app then takes the fans again and holds them at the Quiet speed, exactly as before 0.3, so Quiet is never louder than in 0.2.
- After taking the fans again, the app holds them for at least 5 minutes (`holdAtLeast` 300 s) before a rest may begin again, so the fans do not switch back and forth.
- The rule constants are in `Core/Sources/FanMenuCore/More.swift` as `enum QuietRest` (coolBelow 60, coolFor 30 s, overBy 150 turns, overFor 4 s, holdAtLeast 300 s). One new rule test covers it.
- Switch in Settings, in "Your speeds": "Quiet lets the fans stop". On by default. Stored setting name: `quietRest` (true/false in the app's defaults). Off = Quiet behaves as in 0.2: always the Quiet speed, never stopped. Switching it off in the middle of a rest takes the fans again at once and holds the Quiet speed.
- Same with "Quiet during calls" (it switches to Quiet, so the fans may rest then too) and with the owner's own Quiet speed.
- Unchanged: all safety rules (too hot: 100° for 15 s hands back to the Mac), the "For" time still ends Quiet, battery, sleep, quit. The helper is unchanged (version 2); no new password.
- Graphs: a rest shows as the speed line going down to 0 while Quiet is on. This is true, not a fault.
- Check hook: `--pretend-chip <degrees>|real` makes the app use that chip temperature for the rest rule (instead of the real one), so a rest can be tried without waiting for a cool Mac; `real` goes back to the real reading.

## A choice for a limited time (0.2)

- The line "For" under the My speed panel (0.7.4; before, under the four buttons): 1m (from 0.7.2), 3m and 5m (from 0.7.9), 10m, 30m, 1h, No end (was "Until I change" before 0.7.9). From 0.7.9 the labels are short and the buttons have 4-point side padding and 3-point gaps so all seven fit on one line. It applies to every choice except Automatic. The pick in use is drawn in full colour.
- When the time is up the app gives the fans back, switches to Automatic and notes it in What happened ("The time was up: the Mac has the fans again"). The status line counts down, for example "You decide: Cool · 8 min left".
- Tapping a choice, or a time, starts the time afresh.
- The pick is remembered (default No end).
- A time of its own (0.3.1): a wish from another app may carry its own time (see "For other apps"). It applies to that one choice only: the end is set from it instead of from the pick, the pick in UserDefaults is not touched, and the "For" line draws the time that runs in full colour (the one of the four with the same number of seconds; none when it is not one of them) until the choice ends or changes. Rule `OutsideAsk.shown`. A tap on a time in the line while such a time runs takes over at once, also on the pick already stored. The time of its own is dropped when the fans go back to the Mac, when a call switches to Quiet, and when a choice comes back after battery, a call or sleep (those follow the pick).

## Graphs (0.2, 0.4, 0.4.1, 0.5, 0.6)

- Small graph at the bottom of the panel: the last 15 minutes. Coral line = chip temperature. Blue line = fan speed (average of both fans). Dashed line at every moment the choice changed. Unchanged in 0.4 (chip + fan speed, 15 minutes). From 0.6 the coral line may be another temperature (see "Small graph"); the blue line is always the fan speed.
- A tap opens the large graph in its own window, 560 x 768 (0.5; it was 560 x 734 in 0.4.1 and 560 x 690 in 0.4; the Chip graph is 172 points tall, the other temperature graphs 128, Fan speed 118) points (0.4; taller than before): 15 minutes, 1 hour or 6 hours. Six graphs from 0.5, top to bottom: "Chip temperature", "Graphics temperature", "Battery temperature", "Storage temperature", "Case temperature", "Fan speed" (the speed of each fan, Left and Right). At first four are shown (see "Choose which graphs show"). "Done" or Escape closes it. Before 0.4 there were two graphs (chip, fan speed); in 0.4 and 0.4.1 four.
- Each temperature heading shows the figure now right beside its name, then a small grey mark (the same grey as the band) with the usual range, for example "Chip temperature 56°" and "usual here 41° to 78°". The band itself carries no word. While the green line has not been learned, the Chip heading ends with the grey words "fans at full in Automatic: not seen yet".
- Words of a level line: at the right end, above the line, on a faint ground so the temperature line cannot hide them. A level line less than 13 points under the one above has its words below the line, and if that place is taken too, further in from the right.
- The names of the changes (for example "Cool", "Automatic") at the dashed lines are drawn in the Fan speed graph (0.4; before, in the Chip graph), to leave room for the level words. Dashed lines stand upright and mean the moment the choice changed; level lines are solid and flat, so the two cannot be mixed up.
- Scale (0.4, changed in 0.4.1): the Chip graph always reaches up to at least 120° (0.4: 110°; raised to make room for the rough lines), the Graphics graph up to at least 110°, the Battery graph up to at least 50° (the top is raised to fit higher readings), so the level lines are always in view. Before 0.4, the scale fitted the readings only.
- One reading every 5 seconds, also while the panel is closed, of all three temperatures (chip, graphics, battery, from 0.4) and the fan speed. Six hours are kept. The readings are saved to a file on this Mac only (`history.json`) and survive quitting the app. Readings kept before 0.4 have only the chip (`graphics` and `battery` are missing); readings kept before 0.5 lack `storage`, `palm` (case) and `power`; so those graphs start empty and fill from the update on. From 0.5 each reading also carries `storage`, `palm` and `power`. From 0.6 each reading also carries `charging` (`Sample.charging: Bool?`, from the IOKit power source key "Is Charging"; readings kept before 0.6 lack it). While the Mac sleeps or the app is not running there are no readings, and the line has a gap there.

### The figure where you point (0.5)

- Moving the pointer over any graph draws a thin upright solid line at that moment in all graphs shown, with a small dot on each line (`Plot.nearest` finds the reading closest to the moment; `Plot.time` turns the pointer's place into a moment).
- While pointing, each heading shows the figure at that moment instead of the figure now, followed by grey words "at 14:20" (the 15 minutes view adds seconds: "at 14:20:35"). The Fan speed heading reads "Left 1,580 · Right 1,640 at 14:20". Where there is a gap (the Mac slept or the app was not running) the figure is "–"; from 0.6 a gap with a known reason reads "asleep at 14:20" or "not running at 14:20" (see "Gaps say why"). With the pointer away everything is as before.
- New sign: "Thin upright solid line that follows the pointer" (`SignKind.pointerLine`).

### Colour while a choice is on (0.5)

In the Fan speed graph a pale blue stretch covers every stretch of time in which a choice other than Automatic was on (`History.stretches`). The dashed lines and the names of the changes stay. New sign `SignKind.paleBlueStretch`.

### Choose which graphs show (0.5)

- A row under the time pick: the word "Show" and six small buttons: "Chip", "Graphics", "Battery", "Storage", "Case", "Fan speed". A shown graph's button is in full colour (coral for temperatures, blue for Fan speed), a hidden one is pale. A tap shows or hides the graph. The last shown graph cannot be hidden (rule `GraphPick`).
- At first Chip, Graphics, Battery and Fan speed are shown; Storage and Case are hidden. The window keeps its size; the shown graphs share the room (fewer graphs = taller graphs). The pick is remembered (setting `shownGraphs`, `ShownGraphs`).
- Storage and Case graphs: heading "Storage temperature" and "Case temperature", the grey "usual" band, no level lines, no rough lines.

### Level lines (0.4, rough lines 0.4.1)

Thin solid flat lines across a temperature graph, each with its words at the right end.

| Graph | Colour | Words | Where the figure comes from |
|---|---|---|---|
| Chip | amber | "Heat notice 90°" (0.5: the level picked, for example "Heat notice 85°"; not drawn while the Heat notice switch is off, before 0.5 always drawn) | The app's own heat notice: from that level the notice counts its 5 minutes. |
| Chip | red | "Too hot 100°" | The app's own safety rule 1: hottest core at 100° for 15 seconds, not in Full, gives the fans back to the Mac. |
| Chip | green | "Fans at full in Automatic · seen at N°" | Learned on this Mac (below). |
| Battery | amber | "Apple's limit for the room 35°" | Apple Support, "Mac laptops operating temperature": use a Mac laptop where the surrounding air is 10 to 35 degrees. That is the room, not the battery itself, but it is the only figure Apple gives. |
| Battery | red | "Charging may stop about 44°" | Charging stopped at 44 degrees on the battery sensor in one test by Howard Oakley (eclecticlight.co, Jan 2021) on an M1 MacBook Air. An independent measurement on another Apple laptop, not an Apple figure, hence "about". |
| Chip | grey, dotted | "Reports: fans speed up at about 95°" (drawn at 95) | Rough, 0.4.1. See "Rough lines" below. |
| Chip | grey, dotted | "Reports: chip slows itself at about 100° to 110°" (drawn at 105, the middle) | Rough, 0.4.1. See "Rough lines" below. |
| Graphics, Storage, Case | none | | Apple gives no figures and the app has no rule for them. |

- The learned green line: "full" = the average fan speed (both fans) is at or above 90 % of the average top speed. The app notes the chip temperature on the reading where that first becomes true while the MAC has the fans (Automatic, or Quiet while it lets the fans rest), not while the app holds a speed. Each new time replaces the old figure. It is kept in the setting `fullSeenAt` (degrees, absent until it has happened). Until then there is no green line, and grey words beside the Chip heading say "fans at full in Automatic: not seen yet".
- The "usual" band, in all five temperature graphs (0.5): a soft grey band from the 10th to the 90th percentile of all readings kept (up to six hours), that is the range that holds the middle 80 %. It needs 360 readings (30 minutes at one every 5 seconds); before that there is no band and no "usual here" words.
- Colours: amber = a temperature that needs your eye; red = too hot, from here something protects itself (the app gives the fans back, or the battery may stop charging), used nowhere else in the app; green = the Mac decides, here the Mac itself took the fans to full; coral = temperature, the line of all five temperature graphs; the grey band = the usual range on this Mac.
- Rough lines (0.4.1): in the Chip graph only, `Level.Kind` has a third kind `report` (besides the true kinds); the figures are the constants 95 and 105 in `Levels`. They are drawn dotted and grey (`Color.secondary`, dash 1.5 / 3), and their words are grey and at the LEFT end of the line, so they cannot be mixed up with the true lines (solid, coloured, words at the right end). Words at the left have their own crowding rule, the same as on the right but mirrored: a line less than 13 points under the one above has its words below the line, and if that place is taken too, further in from the left. Source: forum posts by other owners of this kind of Mac (MacRumors forums); low confidence; not from Apple and not measured on this Mac, so they may be wrong for this Mac. For comparison, measured on this Mac on 25 Nov 2026: in Automatic the fans were still at about 1,590 turns a minute with the chip at 90° to 93°. When the green line has been learned on this Mac, it is the one to trust over the reports. Graphics and Battery have no rough lines. New sign in the guide: "Dotted grey line in a graph" (`SignKind.dottedLine`; Settings draws it in `swatch`).
- Honest limits: Apple publishes no figure for the temperature at which the chip slows itself, at which the Mac takes the fans to full, or at which the Mac turns itself off. The rough lines are only owners' reports. There is still no line for "the Mac turns itself off": not even a report gives a figure. The line at the bottom of the window (0.4.1; before: "Apple gives no figure for when the Mac turns itself off, so there is no line for it.") now reads: "Dotted grey = owners' reports, not Apple · no figure for when the Mac turns itself off".
- The helper did not change (version 2); no new password.

## Heat notice (0.2, level 0.5)

While the Mac decides (Automatic): when the chip has been at the level or more for 5 minutes, a notification says so, with the button "Switch to Cool". At most once every 30 minutes. Switch in Settings "Heat notice", on by default.

From 0.7 the notice also names the app working hardest (see "The app working hardest (0.7)").

From 0.5 a row "From" under the switch picks the level: 80°, 85°, 90° or 95° (default 90°, as before; `HeatNotice.levels`; setting `heatLevel`). The 5 minutes count from that level, and the amber line in the Chip graph moves with it ("Heat notice 85°"). With the switch off there is no amber line in the Chip graph.

## Battery heat notice (0.5)

- Switch in Settings, section "By itself": "Battery heat notice" (setting `batteryNotice`), on by default.
- Rule `BatteryNotice`: limit 35°, patience 600 s, pause 3600 s. When the battery temperature has been above 35° for 10 minutes, a notification says "The battery has been above 35° for 10 minutes (now 37°)." At most once an hour. While the Mac decides it has the button "Switch to Cool".
- What happened: "Battery heat notice: the battery was above 35° for 10 minutes". 35° is the amber line in the Battery graph.
- Check hook: `--pretend-battery-temp 37|real`.

## Quiet hours (0.5)

- Switch in Settings, section "By itself": "Quiet hours" (setting `quietHours`), off by default, with two times, "From 22:00" and "To 07:00" (settings `quietFrom`, `quietTo`, minutes since midnight: 1320 and 420). The same time twice means no quiet hours.
- Rule `QuietHours` (`inside`, `step`). Between the two times Quiet comes on by itself. Afterwards the choice from before comes back (or the Mac gets the fans again if it had them). Status line: "You decide: Quiet (quiet hours)".
- What happened: "Quiet hours began: Quiet" and "Quiet hours ended: Cool again" or "Quiet hours ended: the Mac has the fans again".
- Fine print: it lasts as long as the hours, whatever the "For" line says; the owner's own tap during the hours wins until they are over; if it gets too hot (100°, safety rule 1) the Mac gets the fans and the hours leave them alone for that night; on battery (with "On battery: the Mac decides" on) the Mac keeps the fans; during a call's Quiet nothing changes and the hours take over when the call ends; after sleep inside the hours Quiet comes on again; it needs the fan control helper to be in place.
- Check hook: `--pretend-clock 22:30|real`.

### Charging in the Battery graph (0.6)

- A pale slate stretch (teal before 0.7.13; `History.chargingStretches`: every run of readings with `charging` true) covers every time in which the battery was charging. Before 0.6 the Battery graph showed the temperature, the grey usual band and two level lines.
- Beside the Battery heading a small slate mark (teal before 0.7.13) and the grey word "charging" say what the slate means; "charging now" while the latest reading says it charges. A reading without `charging` is not a charging reading, so the stretch starts with 0.6.
- New sign `SignKind.paleSlateStretch` (named paleTealStretch before 0.7.13): "Pale slate stretch in the Battery graph: the battery was charging then." The sign Teal now reads "Electric power: what the whole Mac uses (panel), and, pale in the Battery graph, the time the battery was charging."

### Gaps say why (0.6)

- `History.pauses`: a list of `Pause` (`from`, `to`, `why` = "asleep" or "not running"), stored in `history.json` under `pauseList`. A pause shorter than 15 seconds is not kept.
- "asleep" is noted from the Mac's sleep and wake notices. "not running" is noted at start, from the last kept reading to now (the app was quit, updated, or the Mac restarted).
- In every graph the gap carries the grey word when it is at least 56 points wide; in the 6 hours view a short sleep is narrower and stays empty.
- Pointing into a gap, the headings say "asleep at 14:20" or "not running at 14:20" instead of "–". Gaps without a known reason (older than 0.6, or a sleep the Mac did not announce) stay empty and read "–". No new sign: the words say it themselves.

## Small graph (0.6)

- A new Settings section "Small graph" (coral heading) with the row "Shows" and three picks: "Chip", "Battery", "Case" (setting `smallGraph`: `chip`, `battery`, `palm`; at first chip, as before). It sets the temperature of the coral line in the small graph of the panel and the first word of its caption. The blue line is always the fan speed. The large graph is not affected.

## A word when a timed choice ends (0.6)

- A new switch in Settings, section "By itself": "A word when a timed choice ends" (setting `timedWord`, off at first). When a timed choice ends (the time of the "For" line, or a time another app asked for; the Cool and Full keys of AMS Deck Mate last 10 minutes) a notification says "Cool is over: chip 78° down to 61°. The Mac has the fans again." A choice shorter than 2 minutes says only "Cool is over. The Mac has the fans again." The figures come from `Worth.change`, the words from `Worth.overWords`; the 2 minutes are the same as for "Was the choice worth it". Before 0.6 there was no notification.

## Was the choice worth it (0.5)

When a choice of the owner ends after 2 minutes or more (rule `Worth`, at least 120 s), What happened gets a line such as "Cool for 10 min: chip 78° down to 61°", "Quiet for 1 h 5 min: chip 60° up to 71°" or "Full for 2 h: chip stayed at 70°". It stands just before the line that says why the choice ended.

## The last 7 days (0.5)

- At the top of the What happened tab, a block "The last 7 days" with four rows: "Hottest 93° · Tue 14:20", "At 90° or more 12 min", "Fans turning 5 h 10 min", "A choice of yours on 1 h 5 min". Until seven days have figures, a grey line says "Counted since 25 Nov". Counting starts with 0.5.
- Rules `Week` and `DayTally`. Kept on this Mac only, in the file `week.json` (today and the 7 days before).

## Quiet during calls (0.2)

- Switch in Settings, off by default.
- When an app has used the microphone for 15 seconds (a video call; a short dictation does not count), the app switches to Quiet. Status line: "You decide: Quiet (during a call)".
- When the microphone has been free for 30 seconds, the choice from before comes back (Automatic too).
- If the owner taps a choice during the call, the tap wins and nothing is put back.
- From 0.3 the fans may rest during the call too (the call switches to Quiet; see "Quiet lets the fans stop").
- A video call warms the Mac; with the fans at their lowest it may reach the too-hot limit (safety rule 1), and then the Mac gets the fans back as always.

## On battery: the Mac decides (0.2)

Switch in Settings, on by default. When the power cable is pulled while a choice is on, the fans go back to the Mac (status line "The Mac decides (on battery)"). When the cable is back in, the choice comes back. If the owner taps a choice while on battery, the tap wins.

## What happened (0.2)

The fourth Settings tab lists the last 20 things the app did, newest first, each with its time, in plain words, for example "Cool for 10 minutes", "The time was up: the Mac has the fans again", "Too hot (101°): the Mac has the fans again", "A call began: Quiet", "On battery: the Mac has the fans again". From 0.5 also the lines of the battery heat notice, quiet hours and "was the choice worth it", and the block "The last 7 days" above the list. Kept on this Mac only.

## Choice back after sleep (0.2)

Switch in Settings, off by default. Sleep still hands the fans to the Mac. With the switch on, the app puts the choice back about 5 seconds after the Mac wakes. Restart and quit always hand the fans to the Mac.

## First use and the helper

Setting fans needs administrator rights, so a small helper tool runs in the background.

- The first tap on any choice other than Automatic shows an amber note "Setting the fans needs your OK once" with the button "Allow fan control...".
- The app then shows the Mac's own password dialog. Once approved, the helper is installed and loaded. This happens once.
- If the helper is older or newer than the app expects (helper version 2 is expected from 0.1.1), the amber note "The fan helper is from an older version. It needs your OK once more." offers "Update the helper..." (the password is asked once more).
- Settings can remove the helper again (the password is asked again).

## Safety rules

1. Too hot: if the hottest processor core is at 100 degrees or more for 15 seconds while Quiet (also while it rests the fans, from 0.3), Cool, My speed or Follow is on, the app gives the fans back, switches to Automatic, shows the amber note "Too hot (101 deg). The Mac has the fans again." (with the real value) and sends a notification. Full is exempt.
2. Quit, sleep, restart: on Quit (also a polite stop signal), sleep or restart, the fans are given back. After wake the app stays on Automatic with an amber note, unless the switch "Choice back after sleep" is on (then the choice returns about 5 seconds after wake). Quit and restart always leave the app on Automatic. The choice in use is never stored.
3. Dead man's switch: the app repeats its choice every 3 seconds. If the helper hears nothing for 20 seconds it gives the fans back. With nothing to do for 60 seconds the helper ends, and the Mac starts it again when needed. From 0.2 the app also asks the helper to give the fans back the moment it starts, so after an unexpected stop the screen ("The Mac decides") and the fans agree (before, the helper could hold the old speed for up to 20 seconds).
4. Speeds are limited twice: in the app and again in the helper, each fan to its own lowest and top speed.

## What is remembered

Stored on the Mac (UserDefaults): the My speed percentage, Start, Full, the wish for Open at login, the time picked in the "For" line, the Quiet and Cool percentages, the switch `quietRest` (Quiet lets the fans stop, 0.3, default on), and the four switches (Heat notice, Quiet during calls, On battery: the Mac decides, Choice back after sleep), and from 0.4 `fullSeenAt` (the chip temperature at which the Mac last took the fans to full in Automatic; absent until it has happened). From 0.5 also: `heatLevel` (80, 85, 90 or 95, default 90), `batteryNotice` (default on), `quietHours` (default off), `quietFrom` and `quietTo` (minutes since midnight, default 1320 and 420), `shownGraphs` (which graphs show). From 0.6 also: `smallGraph` (chip, battery or palm, default chip) and `timedWord` (default off). Also on this Mac only: the file `week.json` with the figures of the last 7 days (0.5), the history file `history.json` with the graph readings (six hours; from 0.4 each reading carries the chip, `graphics` and `battery` temperatures, the fan speeds and the choice; from 0.5 also `storage`, `palm` and `power`; from 0.6 also `charging`, and the list `pauseList` of gaps with their reason) and the What happened list (last 20). The file `now.json` (0.6, see "For other apps") holds only the newest figures. The choice in use is never stored, so the app always starts on Automatic.

## Settings window

440 x 560 points, with four drawn tabs: Settings (green), What happened, How it works (blue), What's new (coral).

- Settings: Open at login, "Your speeds" (Quiet and Cool, and from 0.3 the switch "Quiet lets the fans stop"), and from 0.5 the section "By itself": Heat notice with its row "From" (80°, 85°, 90°, 95°), Battery heat notice, Quiet during calls, Quiet hours with "From" and "To" times, On battery: the Mac decides, Choice back after sleep, and from 0.6 "A word when a timed choice ends"; from 0.6 also the section "Small graph" (row "Shows": Chip, Battery, Case); the helper state with "Remove the helper...", the version, "Quit AMS Fan Menu", and "Done" (Escape closes the window).
- What happened: the block "The last 7 days" and the last 20 things the app did (see above).
- Open at login uses the "keeper": a LaunchAgent, `com.schabbauer.AMSFanMenu.keeper`, that opens the app at login and after an unexpected stop, but not after Quit.
- How it works: a picture guide (22 parts, 11 pictures with numbered circles, a click shows a picture bigger) and the section "Signs in this app" (every mark and colour with its meaning).
- What's new: every version, newest first.

Only one copy of the app runs: the copy that started first stays.

## Diary and check hooks

- Diary: `~/Library/Logs/AMS Fan Menu/diary.log`. It keeps the newest 300 lines: starts, choices, speeds sent, notes. Nothing personal.
- Helper log: `/Library/Logs/AMS Fan Menu/helper.log`.
- Command line checks:
  - `--snapshots <folder>`: pictures of the panel, settings and menu bar states, day and night, with sample data.
  - `--graph-pictures <folder>` (0.4): pictures of the large graph with the readings really kept on this Mac, for 15 minutes, 1 hour and 6 hours, day and night. It only reads.
  - `--read`: prints the fans and temperatures, then quits.
  - `--helper-script` prints the exact steps that run with the Mac's deepest rights when fan control is allowed, then quits. It changes nothing.
  - `--choose <automatic|quiet|cool|full|mySpeed|follow>`: tells the running copy to switch, waits a moment so the message really arrives, then quits.
  - `--give-back`: asks the helper to give every fan back to the Mac, whatever the app believes, then quits.
  - `--try-speeds 3000,3000 --seconds 6`: asks the helper for these speeds once a second for that many seconds, prints each answer, gives the fans back, then quits.
  - `--open-at-login on|off|status`.
  - `--pretend-chip <degrees>|real` (0.3): makes the app use that chip temperature for the Quiet rest rule, or the real reading with `real`. For tests.
  - `--pretend-clock 22:30|real` (0.5): makes the app use that time of day for quiet hours, or the real clock with `real`. For tests.
  - `--pretend-battery-temp 37|real` (0.5): makes the app use that battery temperature for the battery heat notice, or the real reading with `real`. For tests.
  - `--pretend-wake`, `--pretend-battery on|off`, `--pretend-call on|off` (0.2): send a distributed notification to the running copy that acts as if the Mac woke, the power cable was pulled or put back, or a call began or ended. For tests.
  - Distributed notifications: `com.schabbauer.AMSFanMenu.togglePanel` and `com.schabbauer.AMSFanMenu.openSettings`.
  - From 0.7: `--busiest`, `--right-menu-items`, and the distributed notification `com.schabbauer.AMSFanMenu.checkFans` (see "0.7: notices, fan check-up, dots, right-click menu").

## For other apps (0.2)

On every change the app writes its state to `~/Library/Application Support/AMS Fan Menu/state.json` (the choice, its title, whether the app decides, when it began, when it ends, and from 0.3 `resting`, true or false: true while Quiet lets the fans rest; `choice` stays "quiet" during a rest) and posts the distributed notification `com.schabbauer.AMSFanMenu.changed`. `--choose <choice>` switches. AMS Deck Mate's fan keys use this.

The wish itself (0.3.1): the distributed notification `com.schabbauer.AMSFanMenu.choose` with the choice word as its object, `cool`, or the word, a colon and a number of seconds, `cool:600` = Cool for 600 seconds, then Automatic. Rule `OutsideAsk.parse`: the seconds are kept between 60 and 14,400 (four hours); Automatic never has a time; anything else (an unknown word, no number, zero or less, a second colon) is ignored. A wish without a time follows the pick in the "For" line, as before 0.3.1. `--choose cool:600` passes the same wish on. The diary notes "Asked from outside to switch to Cool for 10 minutes" and What happened lists "Cool for 10 minutes". AMS Deck Mate 0.19 asks for `cool:600` and `full:600`.

The newest figures (0.6): with every kept reading (every 5 seconds) the app writes `~/Library/Application Support/AMS Fan Menu/now.json`, a flat object: `time` (seconds since 1970), `chip`, `hottest`, `graphics`, `battery`, `storage`, `case`, `power` (one decimal; any of them may be missing), `fans` (turns a minute, one per fan) and `version`. No notification is sent for it. A reader should treat a `time` older than 30 seconds as "no figure". AMS Deck Mate 0.21 reads this file for the key "Chip 56°", so these names must not change without changing Deck Mate. The file stays on this Mac. Before 0.6 Deck Mate could only ask for a choice and read `state.json`.

The notification `com.schabbauer.AMSFanMenu.openGraph` opens the large graph window. It existed before 0.6; the Deck Mate key with the chip temperature now uses it when pressed.

## How it is built

- XcodeGen (`project.yml`) generates the Xcode project. Signed with an Apple Development certificate. macOS 15 or later.
- AppKit status item with a SwiftUI popover.
- `Core/`: a Swift package, `FanMenuCore`, with the rules that need no hardware (Cool, My speed, Follow, smoothing, safety, and from 0.3 the Quiet rest rule `QuietRest`). Tested with `swift test --package-path Core`.
- `Shared/`: reading the Mac's sensors and fans, and the helper's protocol. Compiled into both the app and the helper.
- `Helper/`: the root helper tool.
- Install by the app: the Mac's password dialog (osascript, "with administrator privileges") copies the helper from `Contents/Library/HelperTools/com.schabbauer.AMSFanMenu.helper` to `/Library/PrivilegedHelperTools/`, writes `/Library/LaunchDaemons/com.schabbauer.AMSFanMenu.helper.plist` (started on demand through its Mach service) and loads it.
- The helper accepts connections only from the app (code-signing requirement: identifier com.schabbauer.AMSFanMenu, Apple-anchored, team D24ENP83QQ).
- The helper offers three calls: version, set speeds (one per fan, limited to each fan's own lowest and top), give back. Helper version: "2".
- To set fans the helper first hands over ALL fans (writes F<n>Md = 1, forced), and only then writes F<n>Tg = speed (a 4-byte float) for each. The Mac hands a fan over a few hundredths of a second after it is asked, so the helper waits for the hand-over: it looks every 0.01 s for up to 1.5 s and asks again every 0.3 s. If the mode write is still refused it may write the unlock key Ftst = 1 (this Mac has no Ftst key and needs none).
- If the Mac takes a fan back by itself, the helper notices on the next order, takes it over again and notes it in its log.
- Giving back is thorough: it writes F<n>Md = 0 for every fan (and Ftst = 0 if it was used), keeps looking for 1 more second, and gives back again any fan that turned up as held late.
- Icons: all drawn as shapes in the app (no emoji, no stock icons). App icon: a flat calm blue tile with a white hand-drawn three-blade fan.

## 0.7: notices, fan check-up, dots, right-click menu

### The app working hardest (0.7)
- The heat notice reads "The chip has been at 90° or more for 5 minutes. Working hardest: Xcode." (`BusiestApp.words`). The "Too hot (101°). The Mac has the fans again." notice and its What happened line ("Too hot (101°): the Mac has the fans again. Working hardest: Xcode") name it too; the heat notice line in What happened ends the same way.
- Source: `ps -Ao pcpu=,comm=` (share of one core, then the program's path), read at the moment of the notice (`AppModel.busiestNow`). An app's name is the first "….app" in the path, otherwise the last part of the path; so Chrome's helpers inside "Google Chrome.app" count with Chrome (shares are summed per app, `BusiestApp.appName`, `BusiestApp.busiest`).
- Never named: `kernel_task` (the Mac's own cooling work), "AMS Fan Menu", `ps`, `launchd` (`BusiestApp.skipped`). Below 20 % of one core (`BusiestApp.atLeast` = 20.0) nothing is named and the text is as in 0.6. A tie goes to the name that comes first in the alphabet.
- Before 0.7 the notices named no app.

### Fan check-up (0.7)
- Settings, section "Fan check-up" (blue heading), button "Check the fans" (id `checkFansButton`; while it runs it reads "Checking the fans…" with a small spinner and is disabled). Each fan is asked for its own top for 10 seconds (`FanCheck.seconds`); the ask is repeated every 3 seconds (`DeadMan.repeatEvery`) so the helper does not give the fans back. The highest speed of each fan in that time is noted; the app reads once a second while it runs.
- A fan that reaches 90 % of its top (`FanCheck.fineShare`) is fine (`FanCheck.fine`). Result line, for example "18:52: Both fans fine · Left 5,310 of 5,348 · Right 5,750 of 5,776" (id `checkFansResult`); the same words, "Fan check-up: …", go to What happened and the diary. If a fan falls short: "Left fan fell short · Left 3,900 of 5,348 · Right 5,750 of 5,776"; both: "Both fans fell short"; with one fan: "The fan is fine" / "The fan fell short"; with no fan: "No fans to check" (`FanCheck.words`).
- Afterwards the fans do what they did before: in Automatic the helper is asked to give them back (`giveBack`); with a choice the app runs (yours, or any other) the choice is sent again and carries on, and the Quiet rest and fall-short clocks start afresh.
- Stops early (result line "The check-up stopped early: …", fans handed back as above): a new choice (`choose`), sleep, quitting (the helper is asked to give the fans back and the app waits for its word), or the helper refusing. Starting needs the helper to be ready; otherwise the helper note shows, as for a choice.
- Hook: the distributed notification `com.schabbauer.AMSFanMenu.checkFans` starts the check-up in the running app.

### A fan falling short (0.7)
- Only while the app runs the fans (a choice other than Automatic is on) and not during a rest of "Quiet lets the fans stop". Rule `FanShort`: a fan is short when it turns below 80 % (`share`) of the speed asked for (the last speeds sent). If some fan stays short for 30 seconds (`patience`) the app sends a notification, for example "The Right fan turned at 2,100 though 3,600 was asked, for 30 seconds. Dust or wear can do that; the fan check-up in Settings tells more.", writes the line "Right fan fell short: 2,100 of 3,600 asked" to What happened, and notes an amber dot in the Fan speed graph. At most one notice in 6 hours (`pause`).
- A new ask (the speeds sent change) gives the fans their time afresh: the 30 seconds count from there. A fan without a reading, or asked for 0, is never short.

### Amber dots in the graphs (0.7)
- Every notice sent is kept as `NoticeMark(time, sensor, words)` in the history file (`noticeList`; missing in files kept before 0.7, so earlier notices have no dot). Heat notice and "Too hot" → Chip graph (`sensor` chip); battery heat notice → Battery graph; a fan falling short → Fan speed graph (`sensor` nil). Kept 6 hours like the readings (`trim`).
- Drawn in the large window as a 7-point circle in the warning amber (`Palette.warn`) at the moment of the notice, on the line (the highest line at that time; at the top when there is no reading).
- Pointing at a dot (within the usual reach of the pointer) shows the notice's words in that graph's heading in place of the clock time (id `notice-<sensor>`; the Fan speed heading shows them after the fan figures). Example: "· Heat notice: chip 90° or more for 5 min · Xcode".
- Sign: "Amber dot in a graph - a notice was sent here; point at it to read it". Amber keeps its one meaning, a note. The swatch is the existing amber circle (`SignKind.amber`); no new sign kind.

### Right-click menu (0.7)
- A right click or control-click on the fan mark shows: "Automatic", from 0.7.3 "Cool for 1 min", "Cool for 10 min", a line, "Graphs…", "Settings…", and from 0.7.1 a line and "Quit AMS Fan Menu" (`StatusItemController.rightMenuTitles`; ids `fanMenuRightAutomatic`, `fanMenuRightCoolMinute` (0.7.3), `fanMenuRightCool`, `fanMenuRightGraphs`, `fanMenuRightSettings`, `fanMenuRightQuit`). Quit calls `NSApp.terminate`, the same path as Settings' Quit button (fans handed back, clean exit, the keeper does not reopen it). A tick stands beside Automatic while the Mac decides. An open panel is closed first. A left click opens the panel as before.
- "Cool for 1 min" (0.7.3) is Cool for 60 seconds and "Cool for 10 min" is Cool for 600 seconds, both asked as from outside: the "For" pick stays as it was. "Automatic" is the same as the Automatic button.

### A 1 min pick in the "For" line (0.7.2)
- The line "For" has a new first pick "1 min" (`Lasting.oneMinute`, 60 s). Before: four picks (10 min, 30 min, 1 hour, Until I change); now five. In sentences it reads "1 minute" (for example "Cool for 1 minute"); the countdown follows the existing rule ("1 min left", then "under a minute left"). Useful to hear or test a choice quickly.
- A 1 min choice is shorter than 2 minutes (rule `Worth`, at least 120 s), so "Was the choice worth it" adds no line, and "A word when a timed choice ends" says only "Cool is over. The Mac has the fans again."

### Cool for 1 min in the right-click menu (0.7.3)
- New entry "Cool for 1 min" (selector `rightCoolMinute`, id `fanMenuRightCoolMinute`): Cool for 60 seconds, asked as from outside like "Cool for 10 min", so the "For" pick stays as it was. While it runs the "For" line shows "1 min" in full colour.
- Before (0.7.1/0.7.2): 5 entries (Automatic, Cool for 10 min, Graphs…, Settings…, Quit AMS Fan Menu, lines not counted). Now 6: Automatic, Cool for 1 min, Cool for 10 min, line, Graphs…, Settings…, line, Quit AMS Fan Menu (`StatusItemController.rightMenuTitles`).
- A 1 min choice is under 120 s (rule `Worth`), so no "worth it" line.

### The My speed panel (0.7.4)
- Before (0.7.3): order in the panel = four buttons (Automatic, Quiet, Cool, Full, two by two), the "For" line, a tall "My speed N %" button with a second line "the speed you set", the My speed slider on a line of its own under that button, Follow temperature with its two sliders, the small graph. The button and the slider took 63 points of height together.
- Now: order = four buttons, the My speed panel, the "For" line, Follow temperature with its two sliders, the small graph.
- The My speed panel is one slim panel, 28 points tall (before: 63 points for button and slider). On one line: the words "My speed 86 %" on the left, the slider to the right of them, inside the same panel. The words "the speed you set" no longer show.
- While My speed is on, the panel is full blue with white words and a white slider. While it is not on, it is pale blue with blue words and a blue slider (the same full/pale rule as the choice buttons; blue still means a speed the owner set).
- A tap on the words switches to My speed. Dragging the slider switches to My speed too (as before). Slider range, steps and the rule (0 % lowest, 100 % top, both fans together, each on its own range) are unchanged.
- The four buttons Automatic, Quiet, Cool and Full are less tall: the room above and below their words went from 5 to 2 points, so each button is about 32 points tall (before about 38).
- Follow temperature, its two sliders, the "For" line itself, every rule, every setting and the helper are unchanged. No password is needed for the update (the helper did not change). The change is in `App/Sources/PanelView.swift` only; words in `Guide.swift`, this file and the tour.

### The Follow temperature panel (0.7.5)
- Before (0.7.4): Follow temperature was a tall coral button with two lines ("Follow temperature" and "faster as it gets warmer"), and under it two separate slider lines, "Start 65°" with its slider and "Full 95°" with its slider. Together 92 points tall.
- Now: one slim coral panel, 28 points tall, in the same look as the My speed panel above it.
- On the left it says "Follow 65° to 95°"; the two figures are the Start and Full temperatures. The words "faster as it gets warmer", "Start" and "Full" no longer show in the panel.
- Inside the panel, to the right of the words, is ONE line with TWO knobs. The left knob is Start (at or below it the fans run at their lowest). The right knob is Full (at or above it the fans run at their top). The stretch between the knobs is drawn stronger: there the speed rises evenly.
- A drag moves the knob nearer to the pointer. The one line covers 40° to 100°. Unchanged rules: Start 40° to 85°, Full 60° to 100°, steps of 5°, at least 10° apart, moving one pushes the other.
- Resting the pointer on the line shows the help text: "Left knob: Start, the fans speed up from here. Right knob: Full, the fans are at their top from here."
- While Follow temperature is on, the panel is full coral with white words and a white line and knobs. While it is not on, it is pale coral with coral words, line and knobs.
- A tap on the words switches to Follow temperature. Dragging a knob does NOT switch (as before: the sliders only set the two temperatures).
- The whole panel is 473 points tall; in 0.7.4 it was 533 (582 in 0.7.3).
- Nothing else changed: no rule, no setting, no helper change. No password is needed for the update. The change is in `App/Sources/PanelView.swift`; words in `Guide.swift` and this file.

### For other apps (0.7)
- AMS Deck Mate 0.22 has a second live key, "Fans 1,650" ("Fans off" when the fans are stopped), read from the `fans` figures of `now.json`; a press opens the graphs (`openGraph`). Fan Menu did not change for this: `now.json` is unchanged.

### Tour
- A tour of the app (the course) is in `Docs/intro`, published separately.

### Check hooks (0.7)
- `--busiest`: prints the app working hardest, or "nothing stands out", then quits.
- `--right-menu-items`: prints the titles of the right-click menu, then quits.
- Distributed notification `com.schabbauer.AMSFanMenu.checkFans`: starts the fan check-up in the running app.

### Proven / not proven (0.7)
- Proven: the rule tests (59), among them `BusiestApp` (helpers summed, kernel_task skipped, 20 % floor), `FanCheck` (90 % rule, words), `FanShort` (80 %, 30 seconds, 6 hours) and the notice marks in the history.
- Seen on the real Mac (25 Nov 2026, 18:57–19:00): the check-up on the real fans twice (both at their top within about 5 s: "Both fans fine · Left 5,355 of 5,348 · Right 5,809 of 5,776" and "Left 5,372 of 5,348 · Right 5,809 of 5,776"; afterwards the Mac had the fans again, 1,516 / 1,635); the real Settings window with the result line (by night); the real right-click menu with the tick beside Automatic (by night, through the check hook `showRightMenu`, which closes it after 4 s); `--busiest` on the real Mac; Deck Mate 0.22's "Fans off" key on a copy of his keys while the fans really stood still at chip 50°, and its press opening the Graph window.
- Not proven: a heat notice, too-hot notice or fan-short notice for real (none was due); the amber dots on real readings (seen only in `--snapshots` sample pictures); a real right-click with the mouse; the screens by day.
- Check hooks added during the release check: distributed notification `com.schabbauer.AMSFanMenu.showRightMenu` (the right-click menu for 4 s) and `openSettings` with the object `checkUp` (Settings scrolled to the Fan check-up).
- Helper unchanged (version 2): no new password.

## What is proven and what is not yet

Proven on this Mac on 24 Nov 2026 (0.1.1): a fan takes a forced speed directly, with no unlock key (this Mac has no Ftst key). Test: the left fan took 3,000 and went from about 1,520 to about 2,360 turns a minute within two seconds.

Not proven yet:

- A full choice held for minutes with both fans.
- What happens across a real sleep.
- Open at login across a real restart.
- The too-hot hand-back.
- The rough lines (0.4.1) are hearsay from forum posts and have not been checked against this Mac.
- 0.6, proven on his Mac on 25 Nov 2026: `now.json` is written (chip, hottest, graphics, battery, storage, case, power, fans, time, version); AMS Deck Mate 0.21 on a copy of his keys showed "Chip 69°" on the new key while the file said 68.9; with `timedWord` switched on for the check, a two-minute Cool (`--choose cool:125`) ended with the diary line "Told: Cool is over: chip 90° down to 75°. The Mac has the fans again." (the setting was switched off again afterwards); the real graph window and the real panel were photographed by day (the caption reads "Chip, last 15 minutes · tap for the large graph").
- 0.6, not proven: the charging stretch on real readings (his battery stood at 95 %, not charging, so rightly nothing was drawn; pictures with sample data and the rule tests only); the words "asleep" and "not running" on real readings (no sleep and no stop of 15 seconds or more since the update; pictures with sample data and the rule tests only); the small graph showing Battery or Case in the real panel (pictures only); the notification itself on screen (only the diary line says it was sent); a press on Deck Mate's key on the real Stream Deck.
- 0.5, proven on his Mac on 25 Nov 2026: `--read` gives storage, case and power (32°, 30°, 26 W); a two-minute Cool (`--choose cool:125`) ended by itself and "What happened" got "Cool for 2 min: chip 66° down to 46°" just before "The time was up: the Mac has the fans again"; quiet hours with `--pretend-clock 23:00` switched to Quiet (state file `reason` "quiet hours", status line "You decide: Quiet (quiet hours)") and with `--pretend-clock 12:00` back to Automatic, with both lines in "What happened"; the real Settings window (both ends, and the "What happened" tab with "The last 7 days"), the real panel and the real graph window were photographed by day; in the last picture the real pointer happened to rest on the Chip graph, and the upright line, the dot and "49° at 15:59" were there (Graphics and Battery showed "–" for that moment, rightly: nothing was kept for them before 0.4).
- 0.5, found by those pictures and fixed before release: the week's figures were lost when the app quit (now saved on quit too); the graphics sensors answer about 9° while that part of the chip sleeps (now no reading below 15°: the panel keeps the last true figure, the graph has a gap, and kept readings are tidied when the app starts).
- 0.5, not proven: the battery heat notice for real (needs 10 minutes above 35°; rule test only); quiet hours over a real night, with sleep, a call or the cable pulled in between (rule tests and the pretend clock only); the real windows by night (pictures with sample data only); the week block after more than one day.
- The green line "Fans at full in Automatic" has never been seen for real: the Mac has not taken the fans to full since 0.4. Only its rule test has run.

## Version history

- 0.1 (build 1, 24 Nov 2026): first version. Menu bar fan mark, panel with live fan speeds and temperatures, six choices, one-time helper approval, safety rules, Settings with guide and What's new, diary, check hooks, rule tests.

- 0.1.1 (build 2, 24 Nov 2026): fix. Cause: in 0.1 no choice could be switched on ("the Mac refused to hand over fan 1 (answer 0)"), because the Mac hands a fan over a few hundredths of a second after the helper asks and the helper looked at once and gave up; the fan it had asked for was then left held at its last speed without the app knowing (the right fan stayed at about 1,643 turns a minute for about a minute until given back by hand). Fix: helper version 2 waits for the hand-over (every 0.01 s up to 1.5 s, asks again every 0.3 s), hands over all fans before setting speeds, gives back thoroughly (every fan, 1 more second of looking, again for any late one) and takes a fan over again if the Mac took it back. New hooks `--give-back` and `--try-speeds`; `--choose` now waits a moment before quitting. The app asks once more for the Mac's password (helper update).

- 0.2 (build 3, 24 Nov 2026): graphs (small in the panel, large in its own window with 15 minutes / 1 hour / 6 hours, readings every 5 seconds, six hours kept, saved on this Mac); a choice for a limited time ("For" line); figures on hover; own Quiet (0 to 40 %) and Cool (30 to 90 %); heat notice (90 degrees for 5 minutes, at most every 30 minutes); Quiet during calls (microphone 15 seconds on, 30 seconds off); on battery the Mac decides; What happened tab (last 20); choice back after sleep (about 5 seconds after wake); four settings tabs; new sign (dashed line); state.json and the `changed` notification for other apps; hooks `--pretend-wake`, `--pretend-battery`, `--pretend-call`. Fixed: after an unexpected stop the app said "The Mac decides" while the helper held the old speed for up to 20 seconds; the app now asks the helper to give the fans back at start. The helper did not change (version 2), so no password is needed.

- 0.3 (build 4, 24 Nov 2026): Quiet lets the fans stop. While Quiet is on and the chip has been at 60° or less for 30 seconds, the app gives the fans to the Mac, which stops them; if the Mac runs a fan more than 150 turns above the Quiet speed for 4 seconds, the app takes them again at the Quiet speed and holds them at least 5 minutes before another rest. Status line "You decide: Quiet · fans resting"; button and menu bar mark stay in full colour / blue. New switch "Quiet lets the fans stop" in "Your speeds" (setting `quietRest`, on by default; off = as in 0.2, switching off during a rest brings the Quiet speed back at once). `enum QuietRest` in `Core/Sources/FanMenuCore/More.swift`, one new rule test, `resting` key in state.json, hook `--pretend-chip <degrees>|real`. The helper did not change (version 2), so no password is needed.

- 0.3.1 (build 5, 25 Nov 2026): a wish from another app may carry a time of its own (`cool:600`), for the Cool and Full keys of AMS Deck Mate 0.19 that last 10 minutes; the "For" line shows the time that runs; the pick is never changed by it; rule `OutsideAsk` with one data test (26 rule tests). The helper did not change (version 2), so no password is needed.
- 0.4 (build 6, 25 Nov 2026): graphs for all three temperatures. History keeps chip, graphics and battery (six hours, every 5 seconds). The large graph window has four graphs (Chip, Graphics, Battery temperature, Fan speed), 560 x 690 points. Level lines: chip amber 90° and red 100°, battery amber 35° and red about 44°, a green chip line learned where the Mac itself takes the fans to full (setting `fullSeenAt`); a grey "usual" band (10th to 90th percentile, after 360 readings); scale tops 110° and 50°; choice names moved to the Fan speed graph; one line saying there is no line for when the Mac turns itself off. New signs: red line, grey band. The helper did not change (version 2), so no password is needed.

- 0.4.1 (build 7, 25 Nov 2026): two rough lines in the Chip graph, dotted grey with grey words at the left end: "Reports: fans speed up at about 95°" (at 95) and "Reports: chip slows itself at about 100° to 110°" (at 105), from owners' forum posts, not Apple, not measured here; Chip scale now tops 120° (was 110°); new bottom line "Dotted grey = owners' reports, not Apple · no figure for when the Mac turns itself off"; new sign "Dotted grey line in a graph". Graphics and Battery unchanged. The helper did not change (version 2), so no password is needed.

- 0.5 (build 8, 25 Nov 2026): ten things from the owner's list. Graphs: the figure where you point (upright line, dot per line, heading shows the figure at that moment, "–" at gaps); a pale blue stretch in the Fan speed graph while a choice was on; a "Show" row picks which of six graphs show (Storage and Case hidden at first, setting `shownGraphs`); the window is 560 x 768. Learning: "was the choice worth it" lines in What happened (`Worth`, at least 120 s); "The last 7 days" block (`Week`/`DayTally`, `week.json`); a "Power" block ("Whole Mac 42 W", sensor PSTR); a second temperature line "Storage 41° · Case 31°" (TH0a/TH0b, Ts0P/Ts1P) with a graph each. Rules that act by themselves: battery heat notice (`BatteryNotice`, setting `batteryNotice`); heat notice level 80° to 95° (`HeatNotice.levels`, `heatLevel`, no amber line with the switch off); quiet hours (`QuietHours`, `quietHours`, `quietFrom`, `quietTo`). New hooks `--pretend-clock`, `--pretend-battery-temp`. History readings carry `storage`, `palm`, `power`. New signs: Teal, pale blue stretch, pointer line. The helper did not change (version 2), so no password is needed.

- 0.6 (build 9, 25 Nov 2026): five things from the owner's second list. Charging shown in the Battery graph (`Sample.charging`, `History.chargingStretches`, pale teal stretch and the words "charging" / "charging now", sign `paleTealStretch`). A gap says why (`History.pauses`, `Pause`, `pauseList`; "asleep" / "not running"; pointing into a gap says "asleep at 14:20"). The small graph may show Chip, Battery or Case (setting `smallGraph`, section "Small graph", caption names it). A word when a timed choice ends (setting `timedWord`, off at first; `Worth.change`, `Worth.overWords`). The file `now.json` with the newest figures every 5 seconds for AMS Deck Mate 0.21 (key "Chip 56°"; a press opens the large graphs through `openGraph`). The helper did not change (version 2), so no password is needed.

- 0.7 (build 10, 25 Nov 2026): the heat notice and the "Too hot" notice name the app working hardest (`BusiestApp`); a fan check-up in Settings (`FanCheck`, "Check the fans", 10 seconds, 90 %); a fan falling short brings a notice, a What happened line and a dot (`FanShort`, 80 %, 30 seconds, once in 6 hours); amber dots in the large graphs where a notice was sent (`NoticeMark`, `History.notice`, kept 6 hours, words on pointing); a right-click menu on the fan mark; check hooks `--busiest`, `--right-menu-items`, `checkFans`. AMS Deck Mate 0.22 shows "Fans 1,650" from the unchanged `now.json`. The helper did not change (version 2), so no password is needed. 59 rule tests.

- 0.7.2 (30 Nov 2026): the "For" line gets a first pick "1 min" (`Lasting.oneMinute`, 60 s), five picks in all; no "worth it" line and only the short ending word for it (under 2 minutes).

- 0.7.3 (30 Nov 2026): the right-click menu gets "Cool for 1 min" (`rightCoolMinute`, `fanMenuRightCoolMinute`, 60 s, asked as from outside); 6 entries instead of 5.


- 0.7.4 (build 14, 30 Nov 2026): the panel is re-ordered and tighter: the four buttons, the My speed panel (one slim panel, 28 points tall, with "My speed N %" and its slider on one line; full blue with white words while on, pale blue with blue words while off; a tap on the words or a drag of the slider switches to it; "the speed you set" gone; before 63 points for a tall button plus a slider line), the "For" line, Follow temperature, the small graph. The four buttons lose room above and below their words, 5 to 2 points (about 38 to 32 points tall). No rule, setting or helper change.
- 0.7.5 (build 15, 30 Nov 2026): Follow temperature becomes one slim panel, 28 points tall, in the My speed look: "Follow 65° to 95°" on the left, one line with two knobs (Start left, Full right, the stretch between drawn stronger) to the right; full coral with white words while on, pale coral with coral words while off; a tap on the words switches to it, a drag of a knob does not; help text on the line. Before: a tall button plus two slider lines, 92 points. Whole panel 473 points (0.7.4: 533; 0.7.3: 582). No rule, setting or helper change.

## Icon files

The fan is drawn once as numbers (three blades around a hub on a 24-point grid) and used in three places: `App/Sources/Icons.swift` (panel, menu bar, signs), `Tools/make-icon.py` with `Tools/fan-outline.swift` (the app icon; the line is turned into a filled outline because the Mac's layered icon fills whatever it is given), and the mark `fan` in the AMS Icon Library.
- 0.7.6 (build 16, 3 Dec 2026): a random show for the fan mark when you switch the fans on yourself (`Flourish`, `FlourishPlayer`, `FanTileView` in Flourish.swift). Trigger: `AppModel.choose` with cause you or outside, the choice really changes, not Automatic; not for rules (call, power, wake, hours); not when the Mac's Reduce motion is on. Seven shows (spinUp, windUp, wobble, breathe, shake, flip, twirl), 1.8 s, picked at random, never the same twice in a row; each ends at pose 0. The menu bar mark redraws at 30 frames a second while it runs (`StatusItemController.image(appDecides:pose:)`); the panel header tile draws the white fan in a Canvas (`TimelineView`). No rule, setting or helper change.
- 0.7.7 (build 17, 8 Dec 2026): the first line of How it works (id `guide-course`) says "Course: learn it with a practice screen" and opens the course, https://claude.ai/artifact/FH8QwsJ4gmEbdHAjwTppRs, in the browser. Nothing else changed.


## 0.7.10 (10 Dec 2026)
- Status line hidden when it would say only "The Mac decides" (repeats the Automatic button). Shown for every other text (your choice, countdown, reason, resting).
- `Dashed` overlay (PanelView.swift): buttons not on get a 1-point dashed frame (dash 3, gap 2.5) in their own colour at 60 % strength; the four choice buttons, My speed, Follow and the For times. The one on: full colour, no frame.

## 0.7.11 (10 Dec 2026)
- Status line shown only while the app decides (choice.appDecides). Automatic: no line, with or without a reason.

## 0.7.12 (15 Dec 2026): How it works as a picture guide
- No behaviour change. How it works (Settings tab) is 22 parts, 11 with one picture of the real screen, each with 3 to 9 one-sentence lines; Signs in this app has 20 signs (new: numbered circle, grey word in a graph gap, purple).
- Pictures: `Tools/guide-pictures.py` runs the app with `--guide-pictures <folder>` (invented values, 3 pixels a point, day and night, never the helper), cuts the parts by point boxes and writes `App/Resources/Guide/guide-<name>-day|night.png` (3.3 MB for 22 files). The menu bar picture is drawn by the script from the two menu bar marks. Run `xcodegen generate` after new pictures, or the build leaves them out.
- Code: `GuideKit.swift` (`GuideNumber`, `GuidePicture`, `GuideLines`, `GuideViewerView`, `GuideViewer`, `GuideTint`), `GuideSection` / `GuideMark` / `GuideLine` in Guide.swift, `GuideZoom` in the Core package (1.5 times, smaller on a small screen, never under half; lines beside a tall picture). A click on a picture opens it in its own window; Done and Escape close it. Ids: `guidePicture-<name>`, `guidePart-<name>`, `guideViewer`, `guideViewerDone`.
- Check hook: `--check-guide` prints "guide fine: 22 parts, 11 pictures" or what is wrong (picture missing, circle outside its picture, numbered line without its circle or the other way round, more than 9 lines).
- Fixed: the panel header and the Settings footer read the version from Info.plist (`CFBundleShortVersionString`), which `project.yml` still set to 0.7.8; both places are now 0.7.12 (build 22).
- Heading colours per part: blue, coral, green, amber, purple, red (never teal). The old teal for Power and the charging stretch was unchanged in 0.7.12 (slate from 0.7.13).

## 0.7.13 (15 Dec 2026): slate instead of teal
- His yes 15 Dec 2026: Power and the charging stretch no longer teal (his rule: no teal anywhere).
- `Palette.power`: day RGB 0.31/0.37/0.49 (was teal 0.03/0.44/0.47), night 0.68/0.73/0.84 (was 0.36/0.80/0.80). One source; used by the Power heading in the panel, the pale charging stretch and the small mark beside "charging" in the Battery graph heading, and the two signs.
- Charging stretch = `Palette.chargingFill` (slate at 28 % by day, 38 % by night; was `pale`, 13 %/20 %), so it no longer reads as the grey usual band; the mark beside "charging" in the heading is slate at 75 % (was 35 %), clearly unlike the grey "usual here" mark.
- Signs: `SignKind.slate` "Slate (blue-grey)" = electric power (panel) and, pale in the Battery graph, the time the battery was charging; `SignKind.paleSlateStretch` "Pale slate stretch in the Battery graph". Still 20 signs; slate means only electric power.
- Guide pictures taken again (the panel shows the Power heading). No behaviour change.

## Appendix: the paragraphs of How it works up to 0.7.11, word for word
These are the details the short lines of 0.7.12 no longer carry.

### What this app is for

The Mac has no setting of its own for how fast its fans turn. AMS Fan Menu gives you one. It lives in the menu bar at the top of the screen and has no Dock icon.

It is made for a MacBook Pro 16-inch (2021, M1 Max). That Mac has two fans, Left and Right.

### The menu bar

You see a small hand-drawn fan mark and no figure. The mark is black (white at night) while the Mac decides how fast the fans turn. It is blue while AMS Fan Menu runs the fans, which is true for every choice except Automatic.

Hover over the mark and it says who decides. Under that line it also gives the figures, for example "Left 1,776 · Right 1,868 · Chip 72°". A click opens the panel.

If the Mac ever moves the mark out of sight, to the far left, the app puts it back after 10 seconds.

A right click (or a control-click) on the mark (0.7) shows a short menu: "Automatic", "Cool for 1 min", "Cool for 10 min", then "Graphs…" and "Settings…", and last "Quit AMS Fan Menu" (0.7.1), which ends the app. While the Mac decides, a tick stands beside Automatic. "Cool for 1 min" (0.7.3) gives Cool for 1 minute and "Cool for 10 min" gives Cool for 10 minutes; then the fans go back to the Mac. Neither does change your own pick in the "For" line. A left click still opens the panel.

When you switch the fans on yourself, the mark (and the little fan in the panel’s header) plays a short random show of about two seconds: it spins up, winds up, wobbles, breathes, shakes, flips or twirls, then rests again. It stays away when you go back to Automatic, when a rule switches the fans, and when the Mac’s Reduce motion is on.

### The panel

At the top is the header: the small app tile, the name, the version number and the gear button for Settings.

Below it, a line such as "Left 1,776 · Right 1,868" shows how fast each fan turns now, in turns a minute. It is fresh every second while the panel is open.

The next line, such as "Chip 72° · Graphics 64° · Battery 36°", shows the temperatures in degrees Celsius. Chip is the average of the processor cores.

A second line, such as "Storage 41° · Case 31°", shows the Mac's built-in storage and the case under your hands, left and right of the trackpad.

A block "Power" (teal) says, for example, "Whole Mac 42 W": what the whole Mac uses right now, in watts. Measured on 25 Nov 2026 at light work: about 42 W.

A status line says "The Mac decides" or, for example, "You decide: Cool". Under the four buttons is the slim My speed panel (0.7.4), and under that the line "For", then the slim Follow temperature panel (0.7.5). The whole panel is 473 points tall; in 0.7.4 it was 533 and in 0.7.3 it was 582. At the bottom is a small graph of the last 15 minutes. Under it a caption says what it shows, for example "Chip, last 15 minutes · tap for the large graph". Before 0.6 it said "Last 15 minutes · tap for the large graph". In Settings you can pick another temperature for it.

### The six choices: the first four

Under the status line you find six choices. The one in use is drawn in full colour with white words. The others are pale.

Automatic (green): the Mac decides, as if the app were not there. When the Mac is cool it often stops the fans completely, and the panel then shows 0.

Quiet (blue): both fans are held at their lowest running speed, unless you changed it in Settings. This helps when the Mac is warm and would speed the fans up. The Mac gets warmer and may slow itself down.

When the chip is cool, Quiet lets the fans stop, as Automatic does. The status line then says "You decide: Quiet · fans resting". If the Mac needs the fans again, Quiet takes them back at your Quiet speed. You can turn this off in Settings.

Cool (blue): half speed, unless you changed it in Settings.

Full (blue): the top speed.

### The six choices: My speed and Follow temperature

My speed (blue) is one slim panel (0.7.4) directly under the four buttons, above the "For" line. On one line it has the words "My speed 86 %" on the left and the slider to the right of them. 0 % is the lowest speed, 100 % is the top. Both fans move together, each within its own range. While My speed is on, the panel is full blue with white words and a white slider. While it is not on, it is pale blue with blue words and a blue slider. A tap on the words switches to My speed. Dragging the slider switches to My speed too. Before 0.7.4 it was a tall button with the words "the speed you set" and the slider on a line of its own under it.

Follow temperature (coral) is one slim panel (0.7.5), 28 points tall, in the same look as the My speed panel above it. On the left it says, for example, "Follow 65° to 95°": your Start and Full temperatures (first 65° and 95°). To the right of the words is one line with two knobs. The left knob is Start: at or below it the fans run at their lowest. The right knob is Full: at or above it the fans run at their top. The stretch between the knobs is drawn stronger: there the speed rises evenly.

You drag a knob and the knob nearer to the pointer moves. The one line covers 40° to 100°. Rest the pointer on the line and it says: "Left knob: Start, at or below it the fans run at their lowest. Right knob: Full, at or above it the fans run at their top. In between, the speed rises evenly." While Follow temperature is on, the panel is full coral with white words and a white line and knobs. While it is not on, it is pale coral with coral words, line and knobs. A tap on the words switches to Follow temperature. Dragging a knob does not switch: the knobs only set the two temperatures. Before 0.7.5 it was a tall button ("Follow temperature" and "faster as it gets warmer") with two slider lines under it, "Start 65°" and "Full 95°", 92 points in all.

It follows the Chip temperature, averaged over three readings. It changes the speed only when the change is at least 100 turns, so the fans do not keep hunting.

Start can be 40° to 85° and Full 60° to 100°, in steps of 5°. They stay at least 10° apart: moving one pushes the other.

### Your own Quiet and Cool

Quiet and Cool no longer have to be the speeds the app first picked. In Settings, under "Your speeds", you set them yourself.

Quiet can be 0 % to 40 %. At first it is 0 %, which means the lowest speed.

Cool can be 30 % to 90 %. At first it is 50 %, which means half speed. Both go in steps of 5.

The words under the two buttons follow your pick: "lowest speed", "half speed", or for example "40 % speed".

The switch "Quiet lets the fans stop" is in the same place. At first it is on. While it is on, Quiet lets the fans rest when the chip is cool: after 30 seconds at 60° or less the app gives the fans to the Mac, which then stops them when it finds it cool enough. When the Mac runs a fan more than 150 turns faster than your Quiet speed for 4 seconds, the app takes the fans again and holds them at your Quiet speed. After that it holds them for at least 5 minutes before they may rest again, so they do not switch back and forth. This works the same with your own Quiet speed. With the switch off, Quiet always holds your Quiet speed and never stops the fans. If you switch it off during a rest, your Quiet speed comes back at once.

### Each fan's own range

The app asks the Mac for each fan's own lowest and top speed. On this Mac the lowest is 1,499 for both fans. The top is 5,348 for the left fan and 5,776 for the right fan, in turns a minute.

"Lowest" and "top" in every choice mean those figures, fan by fan. A speed is never below a fan's lowest or above its top.

Only the Mac itself can stop a fan completely. The app never asks for less than a fan's lowest running speed. When Quiet lets the fans rest, the app gives them to the Mac and the Mac stops them.

### A choice for a limited time

Under the My speed panel is a line "For" with seven picks (0.7.9): 1m, 3m, 5m, 10m, 30m, 1h and No end (m = minutes, h = hour; No end = stays until you pick another). A 1 min choice (0.7.2) is shorter than 2 minutes, so it adds no "worth it" line and its ending word is only the short one. It works with every choice except Automatic. The pick in use is in full colour; the others have a dashed frame (0.7.10).

When the time is up, the Mac gets the fans back by itself and the choice goes to Automatic. The status line counts down, for example "You decide: Cool · 8 min left".

Tapping a choice, or a time, starts the time afresh. The app remembers your pick. At first it is "No end".

Another app can ask for a time of its own. The Cool and Full keys of AMS Deck Mate ask for 10 minutes. While such a time runs, the line shows it in full colour (10m) and the status line counts down. When it is up, the choice goes to Automatic and the line shows your own pick again. Your pick is never changed by this. A tap on a time in the line takes over at once.

A word when it ends (0.6): in Settings, the switch "A word when a timed choice ends" gives a notification when such a time is up. At first it is off. It counts for the times of the "For" line and for a time another app asked for. For example: "Cool is over: chip 78° down to 61°. The Mac has the fans again." A choice shorter than 2 minutes says only "Cool is over. The Mac has the fans again."

### The graphs

At the bottom of the panel a small graph shows the last 15 minutes. A coral line is the chip temperature. The coral line is the chip temperature at first. In Settings, the section "Small graph" can show the battery or the case instead (see Settings). A blue line is always the fan speed, the average of both fans. A dashed line marks every moment the choice changed. While Quiet lets the fans rest, the blue line goes down to 0. That is true, not a fault.

Tap the small graph and the large graph opens in its own window. You can look at 15 minutes, 1 hour or 6 hours. It has six graphs, from top to bottom: Chip temperature, Graphics temperature, Battery temperature, Storage temperature, Case temperature and Fan speed. At first the last two temperatures (Storage and Case) are hidden, so you see four. Each temperature heading shows the figure right beside its name, then a small grey mark with the usual range, for example "Chip temperature 56°" and "usual here 41° to 78°". "Done" or Escape closes the window. The window is 560 x 768 points (before: 560 x 734).

A row under the time pick says "Show" and has six small buttons: "Chip", "Graphics", "Battery", "Storage", "Case" and "Fan speed". A graph that is shown has its button in full colour (coral for temperatures, blue for Fan speed). A hidden one is pale. A tap shows or hides the graph. The last graph shown cannot be hidden. The window keeps its size: the graphs shown share the room, so fewer graphs are taller graphs. The app remembers your pick.

The Fan speed graph shows the speed of each fan, Left and Right. At each dashed line it names the change, for example "Cool". A pale blue stretch covers every time in which a choice other than Automatic was on. The dashed lines and the names stay. A pale teal stretch in the Battery graph covers every time in which the battery was charging, so you see why it warms. Beside the heading a small teal mark and the grey word "charging" say what the teal means. While the battery charges at this moment, the word is "charging now". Before 0.6 the Battery graph showed only the temperature, the grey usual band and the two level lines. The app notes whether the battery charges with every reading, so the stretch starts with the update to 0.6. Readings kept before 0.6 do not have it.

Where the Mac slept or the app was not running, the line has a gap. In every graph the gap now carries a grey word, "asleep" or "not running", when it is wide enough for the word. In the 6 hours view a short sleep is too narrow, and the gap stays empty. "Not running" means the app was quit, updated, or the Mac was restarted. The app knows the reason only from 0.6 on. Older gaps, and a sleep the Mac did not announce, stay empty.

The scale of the Chip graph reaches up to at least 120°, the Graphics graph up to at least 110°, and the Battery graph up to at least 50°, so the level lines are always in view.

The app notes one reading of the temperatures (chip, graphics, battery, storage and case), the power and the fan speed every 5 seconds, also while the panel is closed. It keeps six hours, and they survive quitting the app. They are saved on this Mac only. Readings kept before 0.4 have only the chip, and readings kept before 0.5 lack storage, case and power, so those graphs start empty and fill from the update on. Storage and Case have the grey "usual" band but no level lines. Each reading also notes whether the battery charges (from 0.6). While the Mac sleeps or the app is not running there are no readings, and the line has a gap there.

Amber dots (0.7): in the large window a small amber dot marks each moment a notice was sent. The heat notice and "Too hot" stand in the Chip graph, the battery heat notice in the Battery graph, and a fan falling short in the Fan speed graph. The dots are kept for 6 hours, like the readings. Notices sent before 0.7 have no dot.

### The level lines

In the large graph, thin flat lines cross a temperature graph. Each has its words at the right end. They are solid, so they cannot be mixed up with the upright dashed lines.

Chip graph:
Amber, "Heat notice 90°" (or the level you picked in Settings, for example "Heat notice 85°"): from here the heat notice counts its 5 minutes. With the switch "Heat notice" off, this line is not drawn.
Red, "Too hot 100°": the app's own safety rule. When the hottest core is at 100° for 15 seconds and Full is not on, the app gives the fans back to the Mac.
Green, "Fans at full in Automatic · seen at N°": this one the app learns on this Mac. It notes the chip temperature at the moment the Mac itself takes the fans to full (90 % of the top speed or more). That is in Automatic, or while Quiet lets the fans rest. Each new time replaces the old figure. Until it has happened there is no green line, and grey words beside the heading say "fans at full in Automatic: not seen yet".

Two more lines in the Chip graph are only rough. They are dotted and grey, and their words are grey and at the LEFT end, so they cannot be mixed up with the solid coloured lines:
Grey dotted, "Reports: fans speed up at about 95°"
Grey dotted, "Reports: chip slows itself at about 100° to 110°" (the line is drawn at 105°, the middle)
These come from what other owners of this kind of Mac have written on the web. They are not from Apple and not measured on this Mac. They may be wrong for this Mac. For comparison, measured on this Mac on 25 Nov 2026: in Automatic the fans were still at about 1,590 turns a minute with the chip at 90° to 93°. When the app has learned the green line on this Mac, trust the green line over the reports.

Battery graph:
Amber, "Apple's limit for the room 35°": Apple says to use a Mac laptop where it is 10° to 35°. That is the room, not the battery itself, but it is the only figure Apple gives.
Red, "Charging may stop about 44°": an independent tester measured this once, on another Apple laptop. It is not an Apple figure, so it says "about".

Graphics, Storage and Case graphs: no level lines and no rough lines. Apple gives no figures and the app has no rule for them.

All five temperature graphs have a soft grey band: the usual range on this Mac. The small grey mark beside the heading, with words such as "usual here 41° to 78°", says what it is. It is the range that holds the middle 80 % of all readings kept, up to six hours. It appears after 30 minutes of readings.

The honest limits: Apple publishes no figure for the temperature at which the chip slows itself, at which the Mac takes the fans to full, or at which the Mac turns itself off. The rough lines are only what owners report. There is still no line for "the Mac turns itself off": not even a report gives a figure. The window says what the lines mean in one line at the bottom: "Dotted grey = owners' reports, not Apple · no figure for when the Mac turns itself off".

### Pointing at a graph

Move the pointer over any graph in the large window. A thin upright solid line marks that moment in all graphs shown, with a small dot on each line.

While you point, each heading shows the figure at that moment instead of the figure now, followed by grey words such as "at 14:20" (with seconds in the 15 minutes view, "at 14:20:35"). The Fan speed heading then says, for example, "Left 1,580 · Right 1,640 at 14:20".

Where there is a gap (the Mac slept or the app was not running) the figure is "–". From 0.6, when the app knows why, the headings say it instead, for example "asleep at 14:20" or "not running at 14:20". Where it does not know, the figure is still "–".

Move the pointer away and everything is as before.

Point at an amber dot (0.7) and the heading of that graph shows the words of the notice, for example "Heat notice: chip 90° or more for 5 min · Xcode", instead of the time.

### First use and the helper

Setting the fans needs the Mac's deepest rights. The first time you tap a choice other than Automatic, an amber note says "Setting the fans needs your OK once", with a button "Allow fan control…".

The Mac then asks for your Mac password. That is the Mac's own dialog. The app never sees the password.

This puts a small helper on the Mac. The helper takes orders only from AMS Fan Menu, and only fan speeds inside each fan's own range.

After an app update the note may ask once more ("Update the helper…"). In Settings, "Remove the helper…" takes it away again. The updates to 0.2, 0.3, 0.3.1 and 0.4 need no password, because the helper did not change.

### While a choice is on

The Mac would otherwise take the fans back, so while a choice is on the app repeats it to the Mac every 3 seconds.

If you switch to Automatic, the app hands the fans straight back and the Mac decides again.

### The heat notice

While the Mac decides, the app also keeps an eye on the chip. When it has been at your level or more for 5 minutes, a notification says so. It has a button "Switch to Cool".

You get this notice at most once every 30 minutes.

In Settings, the switch "Heat notice" turns it off. At first it is on. Under it a row "From" has four picks: 80°, 85°, 90° and 95°. At first it is 90°, as before. The notice counts its 5 minutes from that level. The amber line in the Chip graph moves with it ("Heat notice 85°"). With the switch off there is no amber line in the Chip graph. Before 0.5 the line was always there.

The notice names the app working hardest at that moment (0.7), for example: "The chip has been at 90° or more for 5 minutes. Working hardest: Xcode." An app's helpers count with the app, so Chrome's many helpers count as one, Chrome. Two things are never named: the Mac's own cooling work (it is called kernel_task) and Fan Menu itself. If no app uses at least 20 % of one processor core, nothing is named and the notice reads as before. The "Too hot" notice and its line in What happened name the app too.

### Fan check-up

A button in Settings (0.7), in the section "Fan check-up" (blue heading): "Check the fans". Each fan is asked for its top speed for 10 seconds. A fan that reaches 90 % of its top is fine.

The result stands under the button, for example "18:52: Both fans fine · Left 5,310 of 5,348 · Right 5,750 of 5,776". The same line is in What happened. If a fan falls short, the line says which one, for example "Left fan fell short".

Afterwards the fans do what they did before. In Automatic the app gives them back to the Mac. If a choice of yours was on, it carries on.

The check stops early, and the fans go back at once, when you tap a new choice, when the Mac goes to sleep, or when you quit the app. The line then says why it stopped. The fans are loud for those 10 seconds. That is the point.

### A fan falling short

While the app runs the fans (not while Quiet lets the fans rest), it watches that they do what was asked (0.7). If a fan stays below 80 % of the speed asked for, for 30 seconds, three things happen: a notification, for example "The Right fan turned at 2,100 though 3,600 was asked, for 30 seconds. Dust or wear can do that; the fan check-up in Settings tells more.", a line in What happened, and an amber dot in the Fan speed graph. At most one such notification in 6 hours.

A new ask gives the fans their time afresh: the 30 seconds count from the moment the speed asked for changed.

### Battery heat notice

While the Mac decides, the app also watches the battery. When it has been above 35° for 10 minutes, a notification says, for example, "The battery has been above 35° for 10 minutes (now 37°)." You get it at most once an hour. While the Mac decides it has the button "Switch to Cool".

In Settings, the switch "Battery heat notice" turns it off. At first it is on. 35° is the amber line in the Battery graph. "What happened" notes "Battery heat notice: the battery was above 35° for 10 minutes".

### Quiet during calls

A switch in Settings. At first it is off. When an app has used the microphone for 15 seconds, such as a video call, the app switches to Quiet. A short dictation does not count. The status line says "You decide: Quiet (during a call)".

When the microphone has been free for 30 seconds, the choice you had before comes back. That includes Automatic.

If you tap a choice yourself during the call, your tap wins and nothing is put back.

The fans may rest then too, if "Quiet lets the fans stop" is on and the chip is cool.

A video call makes the Mac warm. With the fans at their lowest it may reach the too-hot limit. Then the Mac gets the fans back, as always.

### Quiet hours

A switch in Settings, "Quiet hours". At first it is off. It has two times, "From 22:00" and "To 07:00" at first. Between the two times Quiet comes on by itself. Afterwards the choice from before comes back, or the Mac gets the fans again if it had them. The status line says "You decide: Quiet (quiet hours)". The same time twice means no quiet hours.

The fine print:
It lasts as long as the hours, whatever the "For" line says.
Your own tap during the hours wins until they are over.
If the Mac gets too hot (100°), it gets the fans and the hours leave them alone for that night.
On battery, with "On battery: the Mac decides" on, the Mac keeps the fans.
During a call's Quiet nothing changes, and the hours take over when the call ends.
After sleep inside the hours, Quiet comes on again.
It needs the fan control helper to be in place.

"What happened" notes "Quiet hours began: Quiet" and "Quiet hours ended: Cool again", or "Quiet hours ended: the Mac has the fans again".

### On battery: the Mac decides

A switch in Settings. At first it is on. When you pull the power cable while a choice is on, the fans go back to the Mac. The status line says "The Mac decides (on battery)".

When the cable is back in, your choice comes back.

If you tap a choice yourself while on battery, your tap wins.

### Choice back after sleep

A switch in Settings. At first it is off. Sleep still hands the fans to the Mac, always.

With the switch on, the app puts your choice back about 5 seconds after the Mac wakes.

With the switch off, the app stays on Automatic after waking, and an amber note says so.

### Safety: four rules

1. Too hot. If the hottest processor core is at 100° or more for 15 seconds while Quiet, Cool, My speed or Follow temperature is on, the app gives the fans back to the Mac and switches to Automatic. An amber note says, for example, "Too hot (101°). The Mac has the fans again." and you get a notification. Full is left alone, because it is already the top speed.

2. Quit, sleep and restart hand the fans back to the Mac. Quit and restart always leave the app on Automatic. After sleep the app stays on Automatic too, unless you turned on "Choice back after sleep".

3. If the app ever stops unexpectedly, the helper gives the fans back by itself after 20 seconds. When the app comes back, it asks the helper at once to give the fans back, so the screen and the fans agree.

4. A speed is never below a fan's lowest or above its top.

From 0.7 the "Too hot" notice, and its line in "What happened", also name the app working hardest, in the same way as the heat notice.

### What the app remembers

It remembers your My speed percentage and your Start and Full temperatures. It remembers your own Quiet and Cool speeds and the time you picked in the "For" line. It remembers the switches in Settings: the heat notice and its level (80°, 85°, 90° or 95°), the battery heat notice, quiet hours with their two times, "A word when a timed choice ends", and the others. It also remembers which graphs you show in the large window and which temperature the small graph shows.

It does not remember which choice was in use. After every start the Mac decides.

It keeps the graph readings (the temperatures, the power, whether the battery charges and the fan speed) for six hours, and the times in which the Mac slept or the app was not running (with the reason), the chip temperature where the Mac last took the fans to full in Automatic, and the list "What happened". It keeps the figures of "The last 7 days" (today and the 7 days before). All of this stays on this Mac only.

The app also keeps a diary of what it did: times, choices and speeds, nothing personal. The diary stays on this Mac only.

From 0.7 it also keeps the notices that were sent, for the amber dots, for six hours, and the last result of the fan check-up while the app runs.

### What happened

The fourth tab in Settings, "What happened", starts with the block "The last 7 days" (see below). Under it is the list of the last 20 things the app did. The newest is first, and each has its time, in plain words.

For example: "Cool for 10 minutes", "The time was up: the Mac has the fans again", "Too hot (101°): the Mac has the fans again", "A call began: Quiet", "On battery: the Mac has the fans again", "Battery heat notice: the battery was above 35° for 10 minutes", "Quiet hours began: Quiet" and "Quiet hours ended: Cool again".

Was the choice worth it? When a choice of yours ends after 2 minutes or more, the list gets a line such as "Cool for 10 min: chip 78° down to 61°", "Quiet for 1 h 5 min: chip 60° up to 71°" or "Full for 2 h: chip stayed at 70°". It stands just before the line that says why the choice ended.

The list stays on this Mac only. The notification for a timed choice (see "A choice for a limited time") is not a line in this list.

From 0.7 it also lists the heat notice with the app named, the result of the fan check-up, and a fan falling short.

### The last 7 days

At the top of the "What happened" tab a block "The last 7 days" has four rows, for example:
Hottest 93° · Tue 14:20
At 90° or more 12 min
Fans turning 5 h 10 min
A choice of yours on 1 h 5 min

Until seven days have figures, a grey line says "Counted since 25 Nov". Counting starts with the update to 0.5, so earlier days are not in it.

The figures are kept on this Mac only, for today and the 7 days before.

### Settings

Open Settings with the gear button in the panel. It has four tabs: "Settings", "What happened", "How it works" and "What's new".

The "Settings" tab has "Open at login". While it is on, the app also comes back by itself if it ever stops unexpectedly. It has "Your speeds" for Quiet and Cool.

Under "Your speeds" it has the switch "Quiet lets the fans stop". The section "Small graph" (coral heading) has the row "Shows" with three picks: "Chip", "Battery" and "Case". At first it is Chip, as before. The section "By itself" has the rules that act by themselves: "Heat notice" with its row "From" (80°, 85°, 90° or 95°), "Battery heat notice", "Quiet during calls", "Quiet hours" with its two times "From" and "To", "On battery: the Mac decides" and "Choice back after sleep" and "A word when a timed choice ends" (off at first). It shows the state of the fan control helper, with "Remove the helper…". It has "Quit AMS Fan Menu" and "Done". Escape also closes the window. The version number is shown too.

From 0.7 the Settings tab has the section "Fan check-up" (blue heading) with the button "Check the fans" (see "Fan check-up"). The heat notice has one more line of words: it names the app working hardest.

### For AMS Deck Mate

AMS Deck Mate can ask for a choice, and it can read which choice is on. From 0.6 there is one more thing. Fan Menu writes its newest figures into a small file every 5 seconds. The file stays on this Mac. So AMS Deck Mate from version 0.21 can show "Chip 56°" live on a key of the AMS Deck. A press on that key opens Fan Menu's large graphs.

There is nothing to set in Fan Menu.

If the figures are older than 30 seconds, for example while the Mac sleeps, the key shows no figure.

From 0.7 there is a second live key: AMS Deck Mate 0.22 can show "Fans 1,650" (the speed of the fans in turns a minute), or "Fans off" when they are stopped. It reads the same file, the figures for the fans. A press on that key opens the large graphs. Fan Menu itself did not change for this, so there is again nothing to set.

### Good to know: the limits

The app can never set a fan below its lowest running speed, 1,499 on this Mac. Only the Mac itself can stop a fan.

Since 0.3, Quiet is never louder than Automatic. When the chip is cool, Quiet gives the fans to the Mac, which stops them (the fans are resting). When the Mac runs them faster, Quiet takes them back and holds them at your Quiet speed, at least 1,499. With "Quiet lets the fans stop" off, Quiet always holds your Quiet speed, and Automatic can be quieter, because the Mac stops the fans when it is cool. Quiet is for a warm Mac whose fans would otherwise speed up.

Quiet makes the Mac warmer, and the Mac may slow itself down to cool off.

The Mac still protects itself. If it gets too hot, it can act on its own, whatever you chose.

While the Mac sleeps or the app is not running, nothing is noted, so the graph has a gap. From 0.6 the gap says "asleep" or "not running" when the app knows and the gap is wide enough.

The app does not know whether a battery was charging before 0.6, so the pale teal stretch starts with the update.

Apple documents none of the sensors behind Storage, Case and Power. The names are the ones fan tools commonly use (storage TH0a and TH0b, case Ts0P and Ts1P, power PSTR). The figures are the Mac's own, but what they mean is by common use. Measured on 25 Nov 2026: storage 31°, case 30°, whole Mac about 42 W at light work.

The app is installed straight on the Mac, not through TestFlight.
