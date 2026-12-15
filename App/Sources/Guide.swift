import Foundation

/// A part of How it works: a picture of the real screen (invented values) with numbered circles and a few short lines.
struct GuideSection: Identifiable {
    let id = UUID()
    let title: String
    /// Each part has its own colour for its heading.
    var tint: GuideTint = .fan
    /// "panel" shows guide-panel-day.png by day and guide-panel-night.png by night.
    var picture: String? = nil
    /// Numbered circles on the picture, at a place in the picture's own points.
    var marks: [GuideMark] = []
    let lines: [GuideLine]
}
struct GuideMark { let n: Int; let x: CGFloat; let y: CGFloat; init(_ n: Int, _ x: CGFloat, _ y: CGFloat) { self.n = n; self.x = x; self.y = y } }
/// One line of a part; with a number when it belongs to a numbered circle on the picture.
struct GuideLine: Identifiable { let id = UUID(); let n: Int?; let text: String }
private func N(_ n: Int, _ text: String) -> GuideLine { GuideLine(n: n, text: text) }
private func L(_ text: String) -> GuideLine { GuideLine(n: nil, text: text) }
struct Release: Identifiable { let id = UUID(); let version: String; let date: String; let items: [String] }
/// What is drawn next to a sign's meaning.
enum SignKind { case markBlack, markBlue, buttonFull, buttonPale, green, blue, coral, amber, dashedLine, redLine, dottedLine, greyBand, slate, paleBlueStretch, paleSlateStretch, pointerLine, purple, guideNumber, gapWord }
struct GuideSign: Identifiable { let id = UUID(); let kind: SignKind; let name: String; let meaning: String }

enum Guide {
    /// 0.7.12: How it works as pictures and short lines. The old paragraphs are kept, word for word, in Docs/SPEC.md (appendix).
    static let howItWorks: [GuideSection] = [
        GuideSection(title: "What this app is for", tint: .fan, lines: [
            L("The Mac has no setting of its own for how fast its fans turn; this app gives you one."),
            L("It lives in the menu bar at the top of the screen and has no Dock icon."),
            L("It is made for a MacBook Pro 16-inch (2021, M1 Max), which has two fans, Left and Right."),
        ]),
        GuideSection(title: "The menu bar", tint: .mac, picture: "menubar", lines: [
            L("A small fan mark, black (white at night) while the Mac decides how fast the fans turn."),
            L("The mark is blue while AMS Fan Menu runs the fans, which is every choice except Automatic."),
            L("Hover over it to see who decides and the figures, for example \"Left 1,776 \u{00B7} Right 1,868 \u{00B7} Chip 72\u{00B0}\"."),
            L("A click opens the panel; a right click shows Automatic, Cool for 1 min, Cool for 10 min, Graphs, Settings and Quit."),
            L("If the Mac moves the mark out of sight, the app puts it back after 10 seconds."),
            L("When you switch the fans on yourself the mark plays a short random show of about two seconds."),
        ]),
        GuideSection(title: "The panel", tint: .fan, picture: "panel",
                     marks: [GuideMark(1, 258, 24), GuideMark(2, 2, 60), GuideMark(3, 2, 100), GuideMark(4, 2, 170), GuideMark(5, 2, 220),
                             GuideMark(6, 2, 275), GuideMark(7, 2, 307), GuideMark(8, 2, 340), GuideMark(9, 2, 392)], lines: [
            N(1, "The gear opens Settings; the version number stands beside the name."),
            N(2, "How fast each fan turns now, in turns a minute, fresh every second."),
            N(3, "Temperatures in degrees Celsius (chip, graphics, battery, storage, case) and the power the whole Mac uses."),
            N(4, "A status line shows only while you decide, for example how many minutes are left."),
            N(5, "The four choices: Automatic, Quiet, Cool and Full."),
            N(6, "My speed, one slim panel with its slider."),
            N(7, "The \"For\" line: how long your choice lasts."),
            N(8, "Follow temperature, one slim panel with two knobs."),
            N(9, "A small graph of the last 15 minutes; a click opens the large graph."),
        ]),
        GuideSection(title: "The four choices", tint: .mac, picture: "choices",
                     marks: [GuideMark(1, 4, 20), GuideMark(2, 150, 20), GuideMark(3, 4, 58), GuideMark(4, 150, 58)], lines: [
            N(1, "Automatic (green): the Mac decides, as if the app were not there; often the fans stop and the panel shows 0."),
            N(2, "Quiet (blue): both fans at their lowest running speed, or the speed you set; the Mac gets warmer."),
            N(3, "Cool (blue): half speed, or the speed you set."),
            N(4, "Full (blue): the top speed."),
            L("The choice in use is full colour with white words; the others are pale with a dashed frame."),
            L("When the chip is cool, Quiet lets the fans stop, as Automatic does, and takes them back when the Mac needs them."),
        ]),
        GuideSection(title: "My speed and Follow temperature", tint: .heat, picture: "myfollow",
                     marks: [GuideMark(1, 4, 17), GuideMark(2, 150, 17), GuideMark(3, 4, 85), GuideMark(4, 230, 85)], lines: [
            N(1, "My speed: a tap on the words switches to it; 0 % is the lowest speed, 100 % the top."),
            N(2, "Dragging the slider also switches to My speed; both fans move together, each within its own range."),
            N(3, "Follow temperature: a tap on the words switches to it; it follows the chip temperature."),
            N(4, "Two knobs: left is Start (at or below it the fans run lowest), right is Full (at or above it they run at the top)."),
            L("Start can be 40\u{00B0} to 85\u{00B0} and Full 60\u{00B0} to 100\u{00B0}, at least 10\u{00B0} apart; dragging a knob only sets the two temperatures."),
        ]),
        GuideSection(title: "Your own Quiet and Cool", tint: .fan, lines: [
            L("In Settings, under \"Your speeds\", you set Quiet (0 % to 40 %, at first 0 %) and Cool (30 % to 90 %, at first 50 %)."),
            L("The words under the two buttons follow your pick, for example \"40 % speed\"."),
            L("The switch \"Quiet lets the fans stop\" (at first on) lets them rest after 30 seconds at 60\u{00B0} or less."),
            L("If the Mac runs a fan more than 150 turns faster than your Quiet speed for 4 seconds, Quiet takes the fans back for at least 5 minutes."),
            L("With the switch off, Quiet always holds your Quiet speed."),
        ]),
        GuideSection(title: "Each fan's own range", tint: .mac, lines: [
            L("The app asks the Mac for each fan's own lowest and top speed."),
            L("On this Mac the lowest is 1,499 for both; the top is 5,348 (left) and 5,776 (right) turns a minute."),
            L("A speed is never below a fan's lowest or above its top; only the Mac itself can stop a fan."),
        ]),
        GuideSection(title: "A choice for a limited time", tint: .warn, picture: "forline",
                     marks: [GuideMark(1, 115, 11), GuideMark(2, 140, 11), GuideMark(3, 203, 11)], lines: [
            N(1, "The \"For\" line: 1m, 3m, 5m, 10m, 30m, 1h or No end (m = minutes, h = hour)."),
            N(2, "The pick in use is full colour; the others have a dashed frame."),
            N(3, "No end means the choice stays until you pick another."),
            L("When the time is up the Mac gets the fans back and the choice goes to Automatic; the status line counts down."),
            L("Another app can ask for a time of its own, for example the Cool and Full keys of AMS Deck Mate ask for 10 minutes."),
            L("In Settings a switch gives \"A word when a timed choice ends\" as a notification (at first off)."),
        ]),
        GuideSection(title: "The small graph", tint: .heat, lines: [
            L("At the bottom of the panel: the last 15 minutes, a coral line for temperature and a blue line for fan speed."),
            L("In Settings, \"Small graph\" shows Chip, Battery or Case (at first Chip)."),
            L("A dashed line marks every moment the choice changed."),
            L("While Quiet lets the fans rest, the blue line goes down to 0; that is true, not a fault."),
        ]),
        GuideSection(title: "The large graph", tint: .heat, picture: "graph",
                     marks: [GuideMark(1, 4, 54), GuideMark(2, 4, 86), GuideMark(3, 4, 117), GuideMark(4, 452, 146), GuideMark(5, 223, 262),
                             GuideMark(6, 380, 193), GuideMark(7, 330, 645)], lines: [
            N(1, "Pick 15 minutes, 1 hour or 6 hours."),
            N(2, "\"Show\" chooses the graphs: Chip, Graphics, Battery, Storage, Case and Fan speed (the last one shown stays)."),
            N(3, "Each temperature heading shows the figure beside its name and the usual range on this Mac."),
            N(4, "Thin flat lines are levels: amber, red and the green \"Fans at full in Automatic\"."),
            N(5, "A dashed upright line marks the moment you changed the choice."),
            N(6, "A grey word in a gap says the Mac slept or the app was not running."),
            N(7, "A pale blue stretch in the Fan speed graph: a choice of yours was on."),
            L("Readings are noted every 5 seconds, kept 6 hours, and stay on this Mac only."),
            L("Amber dots mark a notice that was sent; a pale stretch in the Battery graph shows when it was charging."),
        ]),
        GuideSection(title: "Level lines", tint: .danger, lines: [
            L("Chip graph, amber: \"Heat notice 90\u{00B0}\" (or the level you picked); red: \"Too hot 100\u{00B0}\"."),
            L("Chip graph, green: where the Mac itself took the fans to full, learned on this Mac."),
            L("Chip graph, dotted grey at the left end: owners' reports (fans speed up near 95\u{00B0}, chip slows near 100\u{00B0} to 110\u{00B0}); not from Apple."),
            L("Battery graph: amber at 35\u{00B0} (Apple's limit for the room), red at about 44\u{00B0} (one tester's figure, not Apple's)."),
            L("Graphics, Storage and Case have no level lines, because Apple gives no figures."),
            L("The soft grey band is the usual range on this Mac (the middle 80 % of readings), after 30 minutes of readings."),
        ]),
        GuideSection(title: "Pointing at a graph", tint: .story, picture: "point",
                     marks: [GuideMark(1, 4, 28), GuideMark(2, 183, 140), GuideMark(3, 183, 305)], lines: [
            N(1, "Move the pointer over a graph: each heading shows the figure at that moment, with its time."),
            N(2, "A thin upright line marks that moment in all graphs shown, with a dot on each line."),
            N(3, "A dot on each line marks the reading at that moment."),
            L("In a gap the heading says \"asleep\" or \"not running\" when the app knows."),
            L("Point at an amber dot and the heading shows the words of that notice."),
        ]),
        GuideSection(title: "First use and the helper", tint: .warn, picture: "helper",
                     marks: [GuideMark(1, 4, 25), GuideMark(2, 30, 54), GuideMark(3, 187, 54)], lines: [
            N(1, "The first time you tap a choice other than Automatic, an amber note asks for your OK once."),
            N(2, "\"Allow fan control\u{2026}\" asks for your Mac password in the Mac's own dialog; the app never sees it."),
            N(3, "\"Not now\" leaves everything as it was."),
            L("A small helper then goes on the Mac; it takes orders only from this app, only inside each fan's range."),
            L("After an app update the note may ask once more; Settings has \"Remove the helper\u{2026}\"."),
            L("While a choice is on the app repeats it to the Mac every 3 seconds, because the Mac would otherwise take the fans back."),
        ]),
        GuideSection(title: "Heat notices", tint: .warn, lines: [
            L("Chip: while the Mac decides, a notification comes when the chip has been at your level for 5 minutes, at most every 30 minutes."),
            L("In Settings the level is 80\u{00B0}, 85\u{00B0}, 90\u{00B0} (at first) or 95\u{00B0}, and the switch turns it off."),
            L("It names the app working hardest, for example \"Working hardest: Xcode\", and has a button \"Switch to Cool\"."),
            L("Battery: while the Mac decides, a notification when the battery has been above 35\u{00B0} for 10 minutes, at most once an hour (switch in Settings)."),
        ]),
        GuideSection(title: "Fan check-up", tint: .fan, picture: "checkup", marks: [GuideMark(1, 10, 34)], lines: [
            N(1, "\"Check the fans\" in Settings asks each fan for its top speed for 10 seconds; 90 % of the top is fine."),
            L("The result stands under the button and in What happened, for example \"Both fans fine\"."),
            L("Afterwards the fans do what they did before; the check stops early if you tap a choice, the Mac sleeps or you quit."),
            L("While the app runs the fans, a fan below 80 % of what was asked for 30 seconds brings a notification, a line and an amber dot (once in 6 hours)."),
        ]),
        GuideSection(title: "Rules that act by themselves", tint: .mac, lines: [
            L("Quiet during calls (off at first): after 15 seconds of microphone use the app switches to Quiet, and the old choice returns 30 seconds after."),
            L("Quiet hours (off at first, 22:00 to 07:00): Quiet comes on between the two times, then the choice from before returns."),
            L("On battery: the Mac decides (on at first): pulling the cable gives the fans to the Mac; the cable back returns your choice."),
            L("Choice back after sleep (off at first): your choice returns 5 seconds after the Mac wakes."),
            L("Your own tap always wins over these rules, and too hot (below) always wins over everything."),
        ]),
        GuideSection(title: "Safety: four rules", tint: .danger, picture: "toohot", marks: [GuideMark(1, 4, 20), GuideMark(2, 56, 48)], lines: [
            N(1, "Too hot: the hottest core at 100\u{00B0} or more for 15 seconds gives the fans back to the Mac and switches to Automatic."),
            N(2, "A notification and this note say so; Full is left alone, because it is already the top speed."),
            L("Quit, sleep and restart hand the fans back; quit and restart leave the app on Automatic."),
            L("If the app stops unexpectedly the helper gives the fans back after 20 seconds."),
            L("A speed is never below a fan's lowest or above its top."),
        ]),
        GuideSection(title: "What the app remembers", tint: .story, lines: [
            L("Your My speed percentage, Start and Full, your Quiet and Cool speeds, your \"For\" time and every switch in Settings."),
            L("Which graphs you show and what the small graph shows."),
            L("Never which choice was on: after every start the Mac decides."),
            L("The graph readings for 6 hours, what happened, the last 7 days' figures and a diary of what it did; all stay on this Mac only."),
        ]),
        GuideSection(title: "What happened and the last 7 days", tint: .story, picture: "happened",
                     marks: [GuideMark(1, 3, 129), GuideMark(2, 3, 200), GuideMark(3, 3, 250)], lines: [
            N(1, "\"The last 7 days\": hottest, time at 90\u{00B0} or more, time the fans turned and time a choice of yours was on."),
            N(2, "The last 20 things the app did, newest first, each with its time and in plain words."),
            N(3, "A line such as \"Cool for 10 min: chip 78\u{00B0} down to 61\u{00B0}\" says whether a choice was worth it (2 minutes or more)."),
            L("Counting starts with the update to 0.5, so earlier days are not in it."),
        ]),
        GuideSection(title: "Settings", tint: .fan, lines: [
            L("Four tabs: Settings, What happened, How it works and What's new."),
            L("Settings: Open at login (the app also comes back by itself if it stops unexpectedly), Your speeds, Small graph, By itself, Fan check-up."),
            L("It also shows the helper's state, the version number, \"Quit AMS Fan Menu\" and \"Done\"; Escape closes the window."),
        ]),
        GuideSection(title: "For AMS Deck Mate", tint: .heat, lines: [
            L("AMS Deck Mate can ask for a choice and read which one is on."),
            L("Fan Menu writes its newest figures into a small file every 5 seconds, on this Mac only."),
            L("Deck Mate shows them live on keys: \"Chip 56\u{00B0}\" and \"Fans 1,650\" (or \"Fans off\"); a press opens the large graphs."),
            L("If the figures are older than 30 seconds, the key shows none."),
        ]),
        GuideSection(title: "Good to know: the limits", tint: .warn, lines: [
            L("The app never sets a fan below its lowest running speed, 1,499 on this Mac; only the Mac can stop a fan."),
            L("Quiet makes the Mac warmer and the Mac may slow itself down; it is for a warm Mac whose fans would speed up."),
            L("The Mac still protects itself when it is too hot, whatever you chose."),
            L("Storage, Case and Power come from sensors Apple does not document; the figures are the Mac's own, their names are common use."),
            L("The app is installed straight on the Mac, not through TestFlight."),
        ]),
    ]

    /// 0.7.12: what the check "--check-guide" looks for: a picture that is missing, a numbered line without its circle, a circle without its line.
    static func problems() -> [String] {
        var found: [String] = []
        for section in howItWorks {
            if let name = section.picture {
                if GuidePicture.image(name, dark: false) == nil || GuidePicture.image(name, dark: true) == nil { found.append("\(section.title): picture \(name) missing") }
                let natural = GuidePicture.naturalSize(name) ?? .zero
                for mark in section.marks where mark.x < -4 || mark.y < 0 || mark.x > natural.width || mark.y > natural.height {
                    found.append("\(section.title): circle \(mark.n) is outside the picture")
                }
            }
            let lineNumbers = Set(section.lines.compactMap { $0.n }), markNumbers = Set(section.marks.map { $0.n })
            if lineNumbers != markNumbers { found.append("\(section.title): lines \(lineNumbers.sorted()) but circles \(markNumbers.sorted())") }
            if section.lines.count > 9 { found.append("\(section.title): \(section.lines.count) lines") }
        }
        return found
    }

    static let signs: [GuideSign] = [
        GuideSign(kind: .markBlack, name: "Black fan mark (white at night)", meaning: "The Mac decides how fast the fans turn."),
        GuideSign(kind: .markBlue, name: "Blue fan mark", meaning: "Your choice is on, not Automatic. It stays blue while Quiet lets the fans rest (\"fans resting\")."),
        GuideSign(kind: .buttonFull, name: "A button in full colour", meaning: "The choice or pick in use now: a choice (the My speed panel full blue and the Follow temperature panel full coral), a time in the \"For\" line, a time in the large graph, a graph that is shown, the heat notice level. Quiet stays in full colour while the fans rest."),
        GuideSign(kind: .buttonPale, name: "A pale button with a dashed frame", meaning: "Not on: a choice or time you can tap (the My speed panel pale blue, the Follow temperature panel pale coral), or a graph that is hidden."),
        GuideSign(kind: .green, name: "Green", meaning: "The Mac decides (Automatic). Also the line in a graph where the Mac itself took the fans to full."),
        GuideSign(kind: .blue, name: "Blue", meaning: "A fan speed you set, and the fan speed line in the graph."),
        GuideSign(kind: .coral, name: "Coral", meaning: "Temperature (words, the two knobs of the Follow temperature panel, and the line of each of the five temperature graphs: Chip, Graphics, Battery, Storage and Case)."),
        GuideSign(kind: .amber, name: "Amber", meaning: "A note that needs your eye, sometimes with a button. Also the line in a graph from where a temperature needs your eye: in the Chip graph the heat notice level you picked, in the Battery graph Apple's limit of 35\u{00B0}."),
        GuideSign(kind: .amber, name: "Amber dot in a graph", meaning: "A notice was sent here. Point at it to read it."),
        GuideSign(kind: .dashedLine, name: "Dashed line in a graph", meaning: "The moment the choice changed. It stands upright in every graph; the Fan speed graph names the change."),
        GuideSign(kind: .redLine, name: "Red line in a graph", meaning: "Too hot: from here something protects itself. The app gives the fans back to the Mac, or the battery may stop charging. Red is used nowhere else."),
        GuideSign(kind: .dottedLine, name: "Dotted grey line in a graph", meaning: "A rough figure from other owners' reports. It is not from Apple and not measured on this Mac, so it may be wrong for this Mac. Its grey words are at the left end."),
        GuideSign(kind: .slate, name: "Slate (blue-grey)", meaning: "Electric power: what the whole Mac uses (panel), and, pale in the Battery graph, the time the battery was charging."),
        GuideSign(kind: .paleBlueStretch, name: "Pale blue stretch in the Fan speed graph", meaning: "A choice of yours was on during that time."),
        GuideSign(kind: .paleSlateStretch, name: "Pale slate stretch in the Battery graph", meaning: "The battery was charging then."),
        GuideSign(kind: .pointerLine, name: "Thin upright solid line that follows the pointer", meaning: "The moment you point at. Every graph shown marks it, and each heading gives the figure for that moment."),
        GuideSign(kind: .greyBand, name: "Grey band in a graph", meaning: "The usual range on this Mac: it holds the middle 80 % of the readings kept. The same grey mark stands beside the heading, with the figures."),
        GuideSign(kind: .gapWord, name: "Grey word in a gap of a graph", meaning: "\"asleep\" or \"not running\": there are no readings there because the Mac slept or the app was not running."),
        GuideSign(kind: .purple, name: "Purple", meaning: "The What happened list and its tab, and the part of this guide about it."),
        GuideSign(kind: .guideNumber, name: "Numbered circle", meaning: "On a picture in this guide: the line with the same number explains that spot."),
    ]

    static let whatsNew: [Release] = [
        Release(version: "0.7.13", date: "15 Dec 2026", items: [
            "Changed: the colour of electric power. Before: teal (a green-blue). Now: slate, a calm blue-grey, by day a darker slate, by night a lighter one.",
            "Changed: the Power heading in the panel (\"Whole Mac 42 W\") was teal, now slate.",
            "Changed: the stretch in the Battery graph while the battery was charging was pale teal, now slate, a little stronger than before so it can no longer be taken for the grey \"usual here\" band; the small mark beside the word \"charging\" in its heading is slate too, clearly darker than the grey \"usual here\" mark.",
            "Changed: Signs in this app: \"Teal\" is now \"Slate (blue-grey)\" and \"Pale teal stretch\" is now \"Pale slate stretch\"; still 20 signs, each colour with one meaning. The panel and large graph pictures in How it works are taken again.",
            "Not changed: nothing about how the fans are set, no switch, no rule, no helper.",
        ]),
        Release(version: "0.7.12", date: "15 Dec 2026", items: [
            "Changed: How it works is now a picture guide. Before: 28 parts, all paragraphs of text and no picture. Now: 22 parts, 11 of them with one picture of the real screen (the menu bar mark, the panel, the four choices, My speed and Follow, the For line, the large graph, pointing at a graph, the helper note, the Too hot note, What happened and the Fan check-up), each with 3 to 9 short lines of one sentence.",
            "New: the pictures are shown with invented values, by day and by night, and follow your Mac's look. They never come from your real fans and never touch the fan control.",
            "New: numbered circles on the busy pictures; the lines beside them start with the same number. The panel has 9, the large graph 7.",
            "New: a click on a picture opens it bigger in its own window (up to 1.5 times, smaller on a small screen), with its circles and lines; Done or Escape closes it. A small capsule under each picture, \"Click to see it bigger\", says so.",
            "Changed: every part has its own colour for its heading (blue, coral, green, amber, purple, red); none is teal.",
            "Changed: Signs in this app: 17 signs before, 20 now. New: the numbered circle, the grey word \"asleep\" or \"not running\" in a gap of a graph, and purple for What happened.",
            "Fixed: the panel header and the Settings footer showed the version \"0.7.8\" although 0.7.11 was installed. They show the right number now.",
            "Moved: every detail the guide no longer carries stays in the written specification (Docs/SPEC.md); the old paragraphs are kept there word for word.",
            "Not changed: nothing about how the fans are set, no switch, no rule, no helper.",
        ]),
        Release(version: "0.7.11", date: "10 Dec 2026", items: [
            "Removed: while Automatic is on there is no status line at all. In 0.7.10 the plain \"The Mac decides\" was gone, but it still showed with a reason, for example \"The Mac decides (on battery)\". The status line now only shows while you decide, for example \"You decide: Cool \u{00B7} 8 min left\".",
        ]),
        Release(version: "0.7.10", date: "10 Dec 2026", items: [
            "Removed: the green line \"The Mac decides\" above the buttons. It only repeated the green Automatic button. The line still shows when it says more, for example \"You decide: Cool \u{00B7} 8 min left\" or a reason.",
            "New: every button that is not on has a thin dashed frame in its own colour: Quiet, Cool, Full, My speed, Follow and the For times. The one in use is full colour with no frame. Before, the buttons that were off were only pale.",
            "Changed: the buttons in the large graph window (15 minutes, 1 hour, 6 hours and the show/hide buttons) also get the dashed frame when they are not on, so the sign means the same everywhere.",
            "Changed: How it works, Signs in this app: a dashed frame = not on; full colour = in use.",
        ]),
        Release(version: "0.7.9", date: "10 Dec 2026", items: [
            "New: the For line has 3 min and 5 min. All seven times: 1m, 3m, 5m, 10m, 30m, 1h, No end (was 5 times: 1 min, 10 min, 30 min, 1 hour, Until I change).",
            "Changed: the times are written short (1m, 1h) and sit closer together, so all seven fit on one line. \"Until I change\" is now \"No end\": the choice stays until you pick another.",
            "Changed: the hover words on the Follow line now say exactly what each knob does: \"Left knob: Start, at or below it the fans run at their lowest. Right knob: Full, at or above it the fans run at their top. In between, the speed rises evenly.\" Before: \"the fans speed up from here\".",
        ]),
        Release(version: "0.7.8", date: "10 Dec 2026", items: [
            "Changed: opening the app while it already runs (a Launch Mate Hyper key, Alfred, Finder) now opens its panel under the menu bar mark. Before: nothing happened.",
        ]),
        Release(version: "0.7.7", date: "8 Dec 2026", items: [
            "New: How it works starts with a line, \"Course: learn it with a practice screen\", that opens this app's course in the browser: a practice screen where you try every part without touching your own fans.",
        ]),
        Release(version: "0.7.6", date: "3 Dec 2026", items: [
            "New: a small show for the fan mark. When you switch the fans on yourself (a tap on Quiet, Cool, Full, My speed or Follow temperature, a choice from the right-click menu, or a key on AMS Deck Mate), the fan in the menu bar and the little fan in the panel's header play a short random show of about two seconds.",
            "New: seven different shows, picked by chance and never the same one twice in a row: Spin up (slow start, whirl, slow stop), Wind up (a little back, then a fast turn), Wobble (swings like a pendulum), Breathe (grows and shrinks while it turns), Shake (shivers, then settles), Flip (turns over like a coin) and Twirl (spins and hops).",
            "Changed: the fan always ends at rest, as it was. Nothing is shown when you go back to Automatic, when a rule (call, battery, quiet hours, sleep) switches the fans, or when the Mac's setting Reduce motion is on. Before, the mark only changed colour.",
            "Changed: How it works has new words in The menu bar. Signs in this app: nothing new; the show means \"you just switched the fans on\" and nothing else.",
        ]),
        Release(version: "0.7.5", date: "30 Nov 2026", items: [
            "Changed: Follow temperature is now one slim panel, 28 points tall, in the same look as the My speed panel above it. Before, it was a tall coral button with two lines (\"Follow temperature\" and \"faster as it gets warmer\") and, under it, two slider lines (\"Start 65\u{00B0}\" and \"Full 95\u{00B0}\"), 92 points in all.",
            "Changed: the panel says \"Follow 65\u{00B0} to 95\u{00B0}\" on the left; the two figures are your Start and Full temperatures. The words \"faster as it gets warmer\", \"Start\" and \"Full\" no longer show in the panel.",
            "Changed: to the right of the words is one line with two knobs, instead of two separate sliders. The left knob is Start (at or below it the fans run at their lowest). The right knob is Full (at or above it the fans run at their top). The stretch between the knobs is drawn stronger: there the speed rises evenly.",
            "Changed: you drag a knob and the knob nearer to the pointer moves. The one line covers 40\u{00B0} to 100\u{00B0}. As before, Start can be 40\u{00B0} to 85\u{00B0} and Full 60\u{00B0} to 100\u{00B0}, in steps of 5\u{00B0}, at least 10\u{00B0} apart, and moving one pushes the other.",
            "New: rest the pointer on the line and it says: \"Left knob: Start, the fans speed up from here. Right knob: Full, the fans are at their top from here.\"",
            "Changed: while Follow temperature is on, the panel is full coral with white words and a white line and knobs. While it is not on, it is pale coral with coral words, line and knobs. A tap on the words switches to Follow temperature. Dragging a knob does not switch, as before: the knobs only set the two temperatures.",
            "Changed: the whole panel is 473 points tall. In 0.7.4 it was 533 and in 0.7.3 it was 582.",
            "Unchanged: the rule (the chip temperature, averaged over three readings; a change only when it is at least 100 turns), the other choices, the settings and the helper. No new password is needed.",
            "Changed: How it works has new words in The panel and The six choices: My speed and Follow temperature. Signs in this app: the full colour button and the pale button now name the Follow temperature panel too (coral), and the coral line names the two knobs. Nothing new needs a drawn sign.",
        ]),
        Release(version: "0.7.4", date: "30 Nov 2026", items: [
            "Changed: My speed is now one slim panel directly under the four choice buttons. Before, it was a tall button (\"My speed 86 %\" with the words \"the speed you set\" under it) and the slider stood on a line of its own below that button, 63 points in all. Now the panel is 28 points tall.",
            "Changed: the slider is inside the My speed panel. The words \"My speed 86 %\" are on the left and the slider is to the right of them, on one line. The words \"the speed you set\" no longer show.",
            "Changed: the order in the panel is now the four buttons, My speed, the \"For\" line, Follow temperature and the small graph. Before, the \"For\" line stood between the buttons and My speed.",
            "Changed: while My speed is on, the panel is full blue with white words and a white slider. While it is not on, it is pale blue with blue words and a blue slider. A tap on the words switches to My speed. Dragging the slider switches to My speed too, as before.",
            "Changed: the four buttons Automatic, Quiet, Cool and Full are less tall. The room above and below their words went from 5 to 2 points, so each button is about 32 points tall instead of 38.",
            "Unchanged: Follow temperature, the rules, the settings and the helper. No new password is needed.",
            "Changed: How it works has new words in The panel, The six choices: My speed and Follow temperature, and A choice for a limited time. Signs in this app: the full colour button and the pale button now name the My speed panel too. Nothing new needs a sign.",
        ]),
        Release(version: "0.7.3", date: "30 Nov 2026", items: [
            "New: \"Cool for 1 min\" in the right-click menu. Before, the menu had 5 entries (Automatic, Cool for 10 min, Graphs\u{2026}, Settings\u{2026}, Quit AMS Fan Menu). Now it has 6: Automatic, Cool for 1 min, Cool for 10 min, a line, Graphs\u{2026}, Settings\u{2026}, a line, and Quit AMS Fan Menu. It gives Cool for 1 minute and then the fans go back to the Mac. Like \"Cool for 10 min\" it does not change your own pick in the \"For\" line. While it runs, the \"For\" line shows \"1 min\" in full colour.",
            "A 1 min choice is shorter than 2 minutes, so it adds no \"worth it\" line to What happened.",
        ]),
        Release(version: "0.7.2", date: "30 Nov 2026", items: [
            "New: a 1 min pick in the \"For\" line. Before, the line had 4 picks: 10 min, 30 min, 1 hour and Until I change. Now it has 5: 1 min, 10 min, 30 min, 1 hour and Until I change. In words it reads \"Cool for 1 minute\". Handy to hear or test a choice quickly. The status line counts down as for every time.",
            "A 1 min choice is shorter than 2 minutes, so \"Was the choice worth it\" adds no line to What happened. The notification \"A word when a timed choice ends\" says only \"Cool is over. The Mac has the fans again.\"",
        ]),
        Release(version: "0.7.1", date: "30 Nov 2026", items: [
            "New: \"Quit AMS Fan Menu\" in the right-click menu. Before, the menu had 4 entries (Automatic, Cool for 10 min, Graphs\u{2026}, Settings\u{2026}) and Quit was only at the bottom of Settings. Now the menu has 5: the same 4, a line, and \"Quit AMS Fan Menu\". The name shows which app you are about to end. All your menu bar apps now end their right-click menu the same way.",
            "Quit hands the fans back to the Mac, the same as the Quit button in Settings. The keeper does not open the app again after a Quit.",
        ]),
        Release(version: "0.7", date: "25 Nov 2026", items: [
            "New: the heat notice names the app working hardest. Before, it said only \"The chip has been at 90\u{00B0} or more for 5 minutes.\" Now it adds, for example, \"Working hardest: Xcode.\" An app's helpers count with the app (Chrome's many helpers count as Chrome). The Mac's own cooling work (kernel_task) and Fan Menu itself are never named. Below 20 % of one processor core nothing is named, and the notice reads as before. The \"Too hot\" notice and its line in What happened name the app too.",
            "New: a fan check-up. In Settings a new section \"Fan check-up\" (blue heading) has the button \"Check the fans\". Each fan is asked for its top speed for 10 seconds. A fan that reaches 90 % of its top is fine. The result shows under the button and in What happened, for example \"18:52: Both fans fine \u{00B7} Left 5,310 of 5,348 \u{00B7} Right 5,750 of 5,776\". Afterwards the fans do what they did before: in Automatic the Mac gets them back, and a choice of yours carries on. A new choice, sleep or quitting stops the check early and gives the fans back.",
            "New: a fan that falls short. While the app runs the fans (not while Quiet lets the fans rest), a fan that stays below 80 % of the speed asked for, for 30 seconds, brings a notification (at most once in 6 hours), a line in What happened and an amber dot in the Fan speed graph. A new ask gives the fans their time afresh. Before, nothing told you.",
            "New: amber dots in the large graphs. A dot marks where a notice was sent: the heat notice and \"Too hot\" in the Chip graph, the battery heat notice in the Battery graph, a fan falling short in the Fan speed graph. Point at a dot and the heading of that graph shows the notice's words. The dots are kept for 6 hours, like the readings. Notices sent before 0.7 have no dot.",
            "New: a right click on the fan mark. A right click (or a control-click) shows a short menu: \"Automatic\", \"Cool for 10 min\", \"Graphs\u{2026}\" and \"Settings\u{2026}\". A tick stands beside Automatic while the Mac decides. \"Cool for 10 min\" does not change your own pick in the \"For\" line. A left click still opens the panel, as before.",
            "For other apps: AMS Deck Mate 0.22 has a second live key, \"Fans 1,650\" (\"Fans off\" when the fans are stopped). A press opens the graphs. Fan Menu did not change for this: it already wrote the speed of the fans into its small file.",
            "Unchanged: the six choices, the level lines, the safety rules and the helper. No new password is needed.",
            "Changed: How it works has new words in The menu bar, The heat notice, The graphs, Pointing at a graph, Safety: four rules, What happened, What the app remembers, Settings and For AMS Deck Mate, and two new sections, \"Fan check-up\" and \"A fan falling short\". Signs in this app has a new line: an amber dot in a graph (a notice was sent here; point at it to read it). It is the same amber as before: a note.",
        ]),
        Release(version: "0.6", date: "25 Nov 2026", items: [
            "New: charging in the Battery graph. Before, the Battery temperature graph showed the temperature, the grey usual band and two level lines. Now a pale teal stretch covers every time in which the battery was charging, so you see why it warms. Beside the heading a small teal mark and the grey word \"charging\" say what the teal means (\"charging now\" while it charges at this moment). The app notes whether the battery charges with every reading, every 5 seconds. Readings kept before 0.6 do not have it, so the stretch starts with this update.",
            "New: a gap says why. Before, while the Mac slept or the app was not running, the graphs just had a gap. Now the gap carries a grey word in every graph, \"asleep\" or \"not running\", when it is wide enough for the word. In the 6 hours view a short sleep is too narrow and stays empty. \"Not running\" means the app was quit, updated, or the Mac was restarted.",
            "Changed: pointing into such a gap, the headings now say \"asleep at 14:20\" instead of \"–\".",
            "Good to know: the app knows the reason only from this update on. Older gaps, and a sleep the Mac did not announce, stay empty (and the headings still say \"–\").",
            "New: the small graph in the panel may show another temperature. A new section \"Small graph\" (coral heading) in Settings has the row \"Shows\" with three picks: \"Chip\", \"Battery\" and \"Case\". At first it is Chip, as before. The blue line is always the fan speed.",
            "Changed: the caption under the small graph now names it: \"Chip, last 15 minutes \u{00B7} tap for the large graph\". Before it said \"Last 15 minutes \u{00B7} tap for the large graph\".",
            "New: a word when a timed choice ends. A new switch in Settings, in the section \"By itself\": \"A word when a timed choice ends\", off at first. When such a time is up, a notification says, for example, \"Cool is over: chip 78\u{00B0} down to 61\u{00B0}. The Mac has the fans again.\" A choice shorter than 2 minutes says only \"Cool is over. The Mac has the fans again.\" It counts for the times of the \"For\" line and for a time another app asked for (the Cool and Full keys of AMS Deck Mate last 10 minutes). Before, the end of a timed choice came with no notification.",
            "New: a key with the chip temperature for AMS Deck Mate. Fan Menu now writes its newest figures into a small file every 5 seconds. The file stays on this Mac. So AMS Deck Mate from version 0.21 can show \"Chip 56\u{00B0}\" live on a key of the AMS Deck, and a press on that key opens Fan Menu's large graphs. Nothing to set in Fan Menu. Before, Deck Mate could only ask for a choice and read which choice is on.",
            "Unchanged: the six choices, the level lines and the helper. No new password is needed.",
            "Changed: How it works has new words in The panel, The graphs, Pointing at a graph, A choice for a limited time, What the app remembers, Settings and Good to know, and a new section \"For AMS Deck Mate\". Signs in this app has a new sign: a pale teal stretch in the Battery graph (the battery was charging then). Teal now covers electric power: what the whole Mac uses (panel), and, pale in the Battery graph, the time the battery was charging. The grey words \"asleep\" and \"not running\" need no sign: they say it themselves.",
        ]),
        Release(version: "0.5", date: "25 Nov 2026", items: [
            "New: the figure where you point. Before, a heading in the large graph window showed only the figure now. Now, when you move the pointer over any graph, a thin upright solid line marks that moment in all graphs shown, with a small dot on each line. Each heading then shows the figure at that moment instead of the figure now, followed by grey words such as \"at 14:20\" (with seconds in the 15 minutes view, \"at 14:20:35\"). The Fan speed heading says, for example, \"Left 1,580 \u{00B7} Right 1,640 at 14:20\". Where there is a gap (the Mac slept or the app was not running) the figure is \"–\". Move the pointer away and everything is as before.",
            "New: colour while a choice is on. In the Fan speed graph, a pale blue stretch now covers every time in which a choice other than Automatic was on. The dashed lines and the names of the changes stay.",
            "New: choose which graphs show. A new row under the time pick says \"Show\" and has six small buttons: \"Chip\", \"Graphics\", \"Battery\", \"Storage\", \"Case\" and \"Fan speed\". A graph that is shown has its button in full colour (coral for temperatures, blue for Fan speed). A hidden one is pale. A tap shows or hides the graph. The last graph shown cannot be hidden. At first Chip, Graphics, Battery and Fan speed are shown, and Storage and Case are hidden. The app remembers your pick.",
            "Changed: the large graph window is a little taller than before, for the new row. It keeps its size whatever you show: the graphs shown share the room, so fewer graphs are taller graphs. Before, there were always four graphs.",
            "New: was the choice worth it? When a choice of yours ends after 2 minutes or more, \"What happened\" gets a line such as \"Cool for 10 min: chip 78\u{00B0} down to 61\u{00B0}\", \"Quiet for 1 h 5 min: chip 60\u{00B0} up to 71\u{00B0}\" or \"Full for 2 h: chip stayed at 70\u{00B0}\". It stands just before the line that says why the choice ended.",
            "New: the week in figures. At the top of the \"What happened\" tab a block \"The last 7 days\" has four rows: \"Hottest 93\u{00B0} \u{00B7} Tue 14:20\", \"At 90\u{00B0} or more 12 min\", \"Fans turning 5 h 10 min\" and \"A choice of yours on 1 h 5 min\". Until seven days have figures, a grey line says \"Counted since 25 Nov\". Counting starts with this update, so earlier days are not in it. The figures are kept on this Mac only (today and the 7 days before).",
            "New: power. The panel has a new block \"Power\" (teal) with a line such as \"Whole Mac 42 W\": what the whole Mac uses right now, in watts. Measured on 25 Nov 2026 at light work: about 42 W.",
            "New: more temperatures. The panel's Temperature block has a second line, \"Storage 41\u{00B0} \u{00B7} Case 31\u{00B0}\". Storage is the Mac's built-in storage. Case is the case under your hands, left and right of the trackpad. Both also have a graph each (\"Storage temperature\", \"Case temperature\"), hidden at first (see the Show row). They have the grey \"usual\" band but no level lines. Measured on 25 Nov 2026: storage 31\u{00B0}, case 30\u{00B0}.",
            "Good to know: Apple documents none of these sensors (storage, case, power). The names are the ones fan tools commonly use (storage TH0a and TH0b, case Ts0P and Ts1P, power PSTR). So the figures are the Mac's own, but what they mean is by common use. Readings kept before 0.5 lack them, so the Storage and Case graphs fill from the update on.",
            "New: battery heat notice. A new switch in Settings, \"Battery heat notice\", on at first. A notification comes when the battery has been above 35\u{00B0} for 10 minutes, at most once an hour: \"The battery has been above 35\u{00B0} for 10 minutes (now 37\u{00B0}).\" While the Mac decides it has the button \"Switch to Cool\". \"What happened\" gets \"Battery heat notice: the battery was above 35\u{00B0} for 10 minutes\". 35\u{00B0} is the amber line in the Battery graph.",
            "New: your own heat notice level. Under the \"Heat notice\" switch a new row \"From\" has four picks: 80\u{00B0}, 85\u{00B0}, 90\u{00B0} and 95\u{00B0} (at first 90\u{00B0}, as before). The notice counts its 5 minutes from that level. The amber line in the Chip graph moves with it (\"Heat notice 85\u{00B0}\").",
            "Changed: with the \"Heat notice\" switch off, the Chip graph now has no amber line. Before, the line was always there.",
            "New: quiet hours. A new switch in Settings, \"Quiet hours\", off at first, with two times, \"From 22:00\" and \"To 07:00\". Between the two times Quiet comes on by itself. Afterwards the choice from before comes back, or the Mac gets the fans again if it had them. The status line says \"You decide: Quiet (quiet hours)\". \"What happened\" gets \"Quiet hours began: Quiet\" and \"Quiet hours ended: Cool again\" or \"Quiet hours ended: the Mac has the fans again\". The same time twice means no quiet hours.",
            "Good to know: quiet hours last as long as the hours, whatever the \"For\" line says. Your own tap during the hours wins until they are over. If the Mac gets too hot (100\u{00B0}), it gets the fans and the hours leave them alone for that night. On battery, with \"On battery: the Mac decides\" on, the Mac keeps the fans. During a call's Quiet nothing changes, and the hours take over when the call ends. After sleep inside the hours, Quiet comes on again. Quiet hours need the fan control helper to be in place.",
            "Fixed: the Graphics temperature sometimes read about 9\u{00B0} while that part of the chip was asleep. Such a figure is now no reading: the panel keeps the last true figure and the graph has a small gap there.",
            "Unchanged: the small graph in the panel, the six choices and the helper. No new password is needed.",
            "Changed: How it works has new words in The panel, The graphs, The level lines, The heat notice, What happened, Settings, Good to know and What the app remembers, and new sections \"Pointing at a graph\", \"Battery heat notice\", \"Quiet hours\" and \"The last 7 days\". Signs in this app has three new signs: Teal (the power the whole Mac uses), a pale blue stretch in the Fan speed graph (a choice of yours was on) and a thin upright solid line that follows the pointer (the moment you point at). A button in full colour now also covers a time pick, a graph shown and the heat notice level. A pale button also covers a hidden graph. Coral now also covers the Storage and Case graphs. Amber in a graph is now the heat notice level you picked (Chip) and Apple's 35\u{00B0} (Battery).",
        ]),
        Release(version: "0.4.1", date: "25 Nov 2026", items: [
            "New: two rough lines in the Chip temperature graph, dotted and grey, with grey words at the left end. The true lines are solid and coloured with their words at the right end, so the two kinds cannot be mixed up. \"Reports: fans speed up at about 95\u{00B0}\" is drawn at 95\u{00B0}. \"Reports: chip slows itself at about 100\u{00B0} to 110\u{00B0}\" is drawn at 105\u{00B0}, the middle of that range.",
            "Good to know: these two figures come from what other owners of this kind of Mac have written on the web. They are not from Apple and not measured on this Mac. They may be wrong for this Mac. For comparison, measured on this Mac on 25 Nov 2026: in Automatic the fans were still at about 1,590 turns a minute with the chip at 90\u{00B0} to 93\u{00B0}. When the app has learned the green line \"Fans at full in Automatic \u{00B7} seen at N\u{00B0}\" on this Mac, trust that one over the reports.",
            "New: a sign in the guide, \"Dotted grey line in a graph\": a rough figure from owners' reports, not from Apple and not measured on this Mac.",
            "Changed: the scale of the Chip graph now reaches up to at least 120\u{00B0} (before: 110\u{00B0}), to make room for the rough lines. The Graphics graph stays at 110\u{00B0} and the Battery graph at 50\u{00B0}.",
            "Changed: the last line at the bottom of the large graph window now reads \"Dotted grey = owners' reports, not Apple \u{00B7} no figure for when the Mac turns itself off\". Before: \"Apple gives no figure for when the Mac turns itself off, so there is no line for it.\"",
            "Good to know: there is still no line for \"the Mac turns itself off\": not even a report gives a figure. The Graphics and Battery graphs are unchanged and have no rough lines.",
            "Good to know: the update from 0.4 needs no password, because the helper did not change.",
        ]),
        Release(version: "0.4", date: "25 Nov 2026", items: [
            "New: graphs for all three temperatures. Before, the large graph window had two graphs (Chip temperature and Fan speed), and the app kept only the chip temperature. Now the app notes the chip, the graphics and the battery temperature every 5 seconds and keeps six hours of all three. Readings kept before 0.4 have only the chip, so the Graphics and Battery graphs start empty and fill from the update on.",
            "Changed: the large graph window now has four graphs, from top to bottom: Chip temperature, Graphics temperature, Battery temperature and Fan speed. The window is taller. The 15 minutes, 1 hour and 6 hours pick, \"Done\" and Escape are as before. Each temperature heading shows the figure right beside its name, then a small grey mark with the usual range, for example \"Chip temperature 56\u{00B0}\" and \"usual here 41\u{00B0} to 78\u{00B0}\".",
            "New: level lines, thin solid flat lines across a temperature graph, each with its words at the right end. Chip: amber \"Heat notice 90\u{00B0}\" (from here the heat notice counts its 5 minutes) and red \"Too hot 100\u{00B0}\" (the app's own safety rule: the hottest core at 100\u{00B0} for 15 seconds, not in Full, hands the fans back to the Mac). Battery: amber \"Apple's limit for the room 35\u{00B0}\" (Apple says to use a Mac laptop where it is 10\u{00B0} to 35\u{00B0}; that is the room, not the battery itself, but it is the only figure Apple gives) and red \"Charging may stop about 44\u{00B0}\" (measured once by an independent tester on another Apple laptop, not an Apple figure, so it says \"about\"). Graphics has no level line: Apple gives no figures and the app has no rule for it.",
            "New: a green line that the app learns on this Mac, \"Fans at full in Automatic \u{00B7} seen at N\u{00B0}\". The app notes the chip temperature at the moment the Mac itself takes the fans to full (90 % of the top speed or more), in Automatic or while Quiet lets the fans rest. Each new time replaces the old figure. Until that has happened there is no green line, and grey words beside the heading say \"fans at full in Automatic: not seen yet\".",
            "New: a soft grey band in all three temperature graphs: the usual range on this Mac. The small grey mark beside the heading, with words such as \"usual here 41\u{00B0} to 78\u{00B0}\", says what it is. It is the range that holds the middle 80 % of all readings kept (up to six hours). It appears after 30 minutes of readings.",
            "Changed: the scale of the Chip and Graphics graphs now always reaches up to at least 110\u{00B0}, and the Battery graph up to at least 50\u{00B0}, so the level lines are always in view. Before, the scale fitted the readings only.",
            "Changed: the names of the choice changes (\"Cool\", \"Automatic\") at the dashed lines moved from the Chip graph to the Fan speed graph, to leave room for the level words.",
            "Good to know: Apple publishes no figure for the temperature at which the chip slows itself, at which the Mac takes the fans to full, or at which the Mac turns itself off. So there is no line for \"the Mac turns itself off\", because any figure would be made up. The window says so in one line at the bottom: \"Apple gives no figure for when the Mac turns itself off, so there is no line for it.\" Measured on this Mac on 25 Nov 2026: in Automatic the fans were still at about 1,590 turns a minute with the chip at 90\u{00B0} to 93\u{00B0}.",
            "Unchanged: the small graph in the panel still shows the chip and the fan speed for 15 minutes.",
            "Changed: How it works has new words in \"The graphs\" and a new section \"The level lines\", and \"What the app remembers\" names the new figure. Signs in this app has two new signs: a red line in a graph (too hot: from here something protects itself) and a grey band in a graph (the usual range on this Mac). Amber now also covers the line in a graph from where a temperature needs your eye. Green now also covers the line where the Mac itself took the fans to full. Coral now covers the line of all three temperature graphs.",
            "No new password is needed: the small helper did not change."
        ]),
        Release(version: "0.3.1", date: "25 Nov 2026", items: [
            "New: another app can ask for a choice for a time of its own. Before, a choice asked for from outside (the fan keys of AMS Deck Mate) always lasted as long as your pick in the \"For\" line said, so with \"Until I change\" a press on the Cool key stayed on for good. Now the Cool and Full keys of AMS Deck Mate (from its version 0.19) ask for 10 minutes. Then the Mac gets the fans back by itself and the choice goes to Automatic.",
            "While such a time runs, the \"For\" line shows it in full colour (10m) and the status line counts down, for example \"You decide: Cool \u{00B7} 8 min left\". When it is up, the line shows your own pick again. Your pick is never changed by another app.",
            "A tap on a time in the \"For\" line while such a time runs takes over at once, also a tap on the pick you already had.",
            "Choices you tap in the panel itself work as before: they last as long as the \"For\" line says.",
            "No new password is needed: the small helper did not change."
        ]),
        Release(version: "0.3", date: "24 Nov 2026", items: [
            "New: Quiet lets the fans stop. Before (0.2), Quiet always held the fans at their lowest running speed (1,499 turns a minute on this Mac, or your own Quiet speed from Settings, 0 % to 40 %). But left alone, in Automatic, this Mac stops its fans completely (0 turns) when the chip is cool, at around 63\u{00B0}. So Automatic could be quieter than Quiet. Now, while Quiet is on and the chip is cool, the fans may stop too.",
            "How it works: the app can never set a fan below its lowest running speed. So when the chip has been at 60\u{00B0} or less for 30 seconds, Quiet gives the fans to the Mac, which then stops them when it finds it cool enough. The fans are resting.",
            "Quiet is never louder than before: the moment the Mac runs a fan more than 150 turns faster than your Quiet speed for 4 seconds, the app takes the fans again and holds them at your Quiet speed, exactly as Quiet always did. After taking them again, the app holds them for at least 5 minutes before they may rest again, so the fans do not switch back and forth.",
            "New: while the fans rest, the status line in the panel says \"You decide: Quiet \u{00B7} fans resting\". The Quiet button stays in full colour and the menu bar mark stays blue: blue means your choice is on, here Quiet including its rest.",
            "New: a switch in Settings, in \"Your speeds\": \"Quiet lets the fans stop\". It is on at first. Off means Quiet behaves as in 0.2: always your Quiet speed, never stopped. If you switch it off in the middle of a rest, your Quiet speed comes back at once.",
            "It works the same with \"Quiet during calls\" (that rule switches to Quiet, so the fans may rest then too) and with your own Quiet speed.",
            "Changed: in the graphs a rest shows as the speed line going down to 0 while Quiet is on. This is true, not a fault.",
            "Nothing else changed. All safety rules stay: too hot (100\u{00B0} for 15 seconds) hands the fans back to the Mac, the time \"For 10 min, 30 min or 1 hour\" still ends Quiet, and battery, sleep and quit behave as before.",
            "Changed: How it works has new words in the sections on Quiet, Your own Quiet and Cool, Quiet during calls, the graphs, Settings and Good to know: the limits (it said Automatic can be quieter than Quiet; that is now only true with the new switch off). Signs in this app: blue now also covers the rest.",
            "No new password is needed: the small helper did not change."
        ]),
        Release(version: "0.2", date: "24 Nov 2026", items: [
            "New: graphs. At the bottom of the panel a small graph shows the last 15 minutes: a coral line for the chip temperature, a blue line for the fan speed (the average of both fans) and a dashed line at every moment the choice changed.",
            "New: a tap on the small graph opens the large graph in its own window. Pick 15 minutes, 1 hour or 6 hours. The temperature is above and the speed of each fan (Left, Right) below. Each dashed line carries the name of the change, for example \"Cool\". \"Done\" or Escape closes it.",
            "New: the app notes one reading every 5 seconds, also while the panel is closed, and keeps six hours. The readings survive quitting the app and are saved on this Mac only. While the Mac sleeps or the app is not running there are no readings, and the line has a gap there.",
            "New: a choice for a limited time. Under the buttons is a line \"For\": 10 min, 30 min, 1 hour or Until I change. It works with every choice except Automatic. When the time is up the Mac gets the fans back by itself and the choice goes to Automatic. The status line counts down, for example \"You decide: Cool \u{00B7} 8 min left\". Tapping a choice, or a time, starts the time afresh. Your pick is remembered (\"Until I change\" at first).",
            "Changed: hovering over the fan mark in the menu bar now also gives the figures, for example \"Left 1,776 \u{00B7} Right 1,868 \u{00B7} Chip 72\u{00B0}\", under the line that says who decides. The mark itself stays without a figure.",
            "New: your own Quiet and Cool. Settings has \"Your speeds\": Quiet from 0 % to 40 % (0 % at first, the lowest speed) and Cool from 30 % to 90 % (50 % at first, half speed), in steps of 5. The words under the two buttons follow: \"lowest speed\", \"half speed\" or for example \"40 % speed\".",
            "New: a heat notice. While the Mac decides, a notification tells you when the chip has been at 90\u{00B0} or more for 5 minutes, with the button \"Switch to Cool\". At most once every 30 minutes. A switch in Settings (\"Heat notice\") turns it off. It is on at first.",
            "New: Quiet during calls. A switch in Settings, off at first. When an app has used the microphone for 15 seconds (a video call; a short dictation does not count), the app switches to Quiet and the status line says \"You decide: Quiet (during a call)\". When the microphone has been free for 30 seconds, the choice you had before comes back, Automatic too. If you tap a choice yourself during the call, your tap wins. A video call makes the Mac warm, so with the fans at their lowest it may reach the too-hot limit, and then the Mac gets the fans back as always.",
            "New: on battery, the Mac decides. A switch in Settings, on at first. When you pull the power cable while a choice is on, the fans go back to the Mac and the status line says \"The Mac decides (on battery)\". When the cable is back in, your choice comes back. If you tap a choice yourself while on battery, your tap wins.",
            "New: \"What happened\", a fourth tab in Settings. It lists the last 20 things the app did, newest first, each with its time, in plain words: for example \"Cool for 10 minutes\", \"The time was up: the Mac has the fans again\", \"Too hot (101\u{00B0}): the Mac has the fans again\", \"A call began: Quiet\", \"On battery: the Mac has the fans again\". Kept on this Mac only.",
            "New: \"Choice back after sleep\", a switch in Settings, off at first. Sleep still hands the fans to the Mac. With the switch on, the app puts your choice back about 5 seconds after the Mac wakes. Restart and quit still always hand the fans to the Mac.",
            "Changed: the settings window now has four tabs (Settings, What happened, How it works, What's new). How it works has new sections for all of the above, and Signs in this app has one new sign: a dashed line in a graph means the moment the choice changed. Coral and blue now also cover the graph's lines.",
            "Fixed: after an unexpected stop the app came back at once and said \"The Mac decides\" while the helper still held the fans at the old speed for up to 20 seconds. Now the app asks the helper to give the fans back the moment it starts, so the screen and the fans agree. The helper did not change, so no password is needed for this update."
        ]),
        Release(version: "0.1.1", date: "24 Nov 2026", items: [
            "Fixed: in 0.1 no choice could be switched on. The Mac hands a fan over a few hundredths of a second after it is asked, and the helper looked at once, saw \"not yet\" and gave up. The helper now waits for the hand-over, looking every hundredth of a second for up to 1.5 seconds, and asks again every 0.3 seconds.",
            "Fixed: after a failed try, a fan could stay held at its last speed without the app knowing. The helper now hands over all fans first and only then sets the speeds.",
            "Changed: giving the fans back is now thorough. The helper gives back every fan, keeps looking for one more second and gives back again any fan that turned up as held late.",
            "Changed: if the Mac takes a fan back by itself, the helper notices and takes it over again. It notes this in its log.",
            "Changed: because the helper is new, the app asks once more for the Mac's password. An amber note says \"The fan helper is from an older version. It needs your OK once more.\" with the button \"Update the helper\u{2026}\".",
            "Fixed: the Mac now takes a speed directly. Tested on this Mac: the left fan took 3,000 and went from about 1,520 to about 2,360 turns a minute within two seconds."
        ]),
        Release(version: "0.1", date: "24 Nov 2026", items: [
            "New: the first version. AMS Fan Menu lives in the menu bar of your Mac and lets you choose how fast the fans turn. The Mac has no setting of its own for this.",
            "New: the menu bar shows a small hand-drawn fan mark. It is black (white at night) while the Mac decides and blue while the app runs the fans. Hovering says which.",
            "New: if the Mac moves the mark out of sight to the far left, the app puts it back after 10 seconds.",
            "New: the panel shows how fast each fan turns now, for example \"Left 1,776 \u{00B7} Right 1,868\", fresh every second while the panel is open.",
            "New: the panel shows the temperatures of the chip, the graphics and the battery, and a status line such as \"The Mac decides\" or \"You decide: Cool\".",
            "New: six choices: Automatic, Quiet, Cool, Full, My speed and Follow temperature. The one in use is in full colour with white words, and the others are pale.",
            "New: My speed has a slider from 0 % (lowest) to 100 % (top). Both fans move together, each within its own range.",
            "New: Follow temperature has two sliders, Start (first 65\u{00B0}) and Full (first 95\u{00B0}), in steps of 5\u{00B0} and always at least 10\u{00B0} apart. It changes speed only when the change is at least 100 turns, so the fans do not keep hunting.",
            "New: setting the fans needs your OK once. An amber note with a button \"Allow fan control\u{2026}\" asks for your Mac password in the Mac's own dialog, and installs a small helper that takes orders only from this app. Settings can remove it again.",
            "New: four safety rules. Too hot (100\u{00B0} or more for 15 seconds) hands the fans back and sends a notification. Quit, sleep and restart hand them back. If the app stops unexpectedly, the helper gives them back after 20 seconds. A speed stays inside each fan's own range.",
            "New: the app repeats the choice in use to the Mac every 3 seconds, because the Mac would otherwise take the fans back.",
            "New: the app remembers your My speed percentage and your Start and Full temperatures. The choice in use is never remembered.",
            "New: Settings has three tabs (Settings, How it works, What's new), \"Open at login\", the helper's state with \"Remove the helper\u{2026}\", Quit and Done. The version number is shown.",
            "New: a diary of what the app did (times, choices, speeds, nothing personal) is kept on this Mac only."
        ])
    ]
}
