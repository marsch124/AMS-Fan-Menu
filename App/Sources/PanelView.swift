import FanMenuCore
import SwiftUI

/// The panel under the menu bar mark: the readings, then the six choices (four buttons and two slim panels).
struct PanelView: View {
    @ObservedObject var model: AppModel
    var openSettings: () -> Void = {}
    var openGraph: () -> Void = {}
    @Environment(\.colorScheme) private var scheme

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            header
            if let note = model.note { noteCard(note) }
            readings
            choices
            lastingLine
            follow
            graph
        }
        .padding(12)
        .frame(width: 300)
        // No keyboard ring around the first button: the panel is used with the pointer.
        .focusEffectDisabled()
        .accessibilityIdentifier("panel")
    }

    private var header: some View {
        HStack(spacing: 7) {
            FanTileView(size: 22, show: model.flourish, startedAt: model.flourishStartedAt)
            Text("AMS Fan Menu").font(.headline)
            Text(AppInfo.version).font(.callout).foregroundStyle(.secondary).accessibilityIdentifier("panelVersion")
            Spacer()
            Button(action: openSettings) {
                GlyphView(glyph: .gear, size: 19).foregroundStyle(.secondary).frame(width: 26, height: 24).contentShape(Rectangle())
            }
            .buttonStyle(PressStyle())
            .help("Settings")
            .accessibilityLabel("Settings")
            .accessibilityIdentifier("settingsButton")
        }
    }

    // MARK: The amber note

    private func noteCard(_ note: AppModel.Note) -> some View {
        let amber = Palette.warn(scheme)
        return VStack(alignment: .leading, spacing: 6) {
            Text(note.text).font(.callout).foregroundStyle(amber).fixedSize(horizontal: false, vertical: true)
                .accessibilityIdentifier("noteText")
            switch note.kind {
            case .needsOK, .needsUpdate:
                HStack(spacing: 6) {
                    wordButton(model.working ? "Waiting for your OK…" : note.kind == .needsOK ? "Allow fan control…" : "Update the helper…",
                               fill: Palette.fanFill(scheme), id: "allowButton") { model.allowFanControl() }
                    wordButton("Not now", fill: nil, id: "notNowButton") { model.dismissNote() }
                }
            case .told:
                wordButton("OK", fill: Palette.fanFill(scheme), id: "noteOKButton") { model.dismissNote() }
            }
        }
        .padding(8)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Palette.pale(amber, scheme), in: RoundedRectangle(cornerRadius: 9, style: .continuous))
        .accessibilityIdentifier("note")
    }

    /// A small button with a word on it: full colour for the main one, pale for the other.
    private func wordButton(_ title: String, fill: Color?, id: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title).font(.callout.weight(.medium))
                .foregroundStyle(fill == nil ? Palette.fan(scheme) : Color.white)
                .padding(.horizontal, 12)
                .frame(height: 24)
                .background(fill ?? Palette.pale(Palette.fan(scheme), scheme), in: RoundedRectangle(cornerRadius: 7, style: .continuous))
                .contentShape(Rectangle())
        }
        .buttonStyle(PressStyle())
        .accessibilityIdentifier(id)
    }

    // MARK: Readings

    /// "Left 1,776 · Right 1,868": each figure right beside its name.
    private func line(_ parts: [(String, String)]) -> Text {
        var text = Text("")
        for (index, part) in parts.enumerated() {
            if index > 0 { text = text + Text("  ·  ").foregroundColor(.secondary) }
            text = text + Text(part.0 + " ").foregroundColor(.secondary) + Text(part.1).fontWeight(.semibold)
        }
        return text
    }

    private var readings: some View {
        VStack(alignment: .leading, spacing: 5) {
            VStack(alignment: .leading, spacing: 1) {
                Text("Fans").font(.caption.weight(.semibold)).foregroundStyle(Palette.fan(scheme))
                line(model.fans.isEmpty ? [("Fans", "–")] : model.fans.map { ($0.name, Words.turns($0.speed)) })
                    .font(.callout).monospacedDigit().accessibilityIdentifier("fanSpeeds")
            }
            VStack(alignment: .leading, spacing: 1) {
                Text("Temperature").font(.caption.weight(.semibold)).foregroundStyle(Palette.heat(scheme))
                line([("Chip", Words.degrees(model.chip)), ("Graphics", Words.degrees(model.graphics)), ("Battery", Words.degrees(model.battery))])
                    .font(.callout).monospacedDigit().accessibilityIdentifier("temperatures")
                if model.storage != nil || model.palm != nil {
                    line([("Storage", Words.degrees(model.storage)), ("Case", Words.degrees(model.palm))])
                        .font(.callout).monospacedDigit().accessibilityIdentifier("temperaturesMore")
                }
            }
            if model.power != nil {
                VStack(alignment: .leading, spacing: 1) {
                    Text("Power").font(.caption.weight(.semibold)).foregroundStyle(Palette.power(scheme))
                    line([("Whole Mac", Words.watts(model.power))])
                        .font(.callout).monospacedDigit().accessibilityIdentifier("power")
                }
            }
            // 0.7.11: while the Mac decides there is no status line at all (it repeated the green Automatic button).
            let status = Words.status(model.choice, left: model.leftWords, reason: model.reason, resting: model.resting)
            if model.choice.appDecides {
            Text(status)
                .font(.callout.weight(.semibold))
                .foregroundStyle(model.choice.appDecides ? Palette.fan(scheme) : Palette.mac(scheme))
                .accessibilityIdentifier("statusLine")
            }
        }
    }

    // MARK: Choices

    private func tint(_ choice: FanChoice) -> (words: Color, fill: Color) {
        switch choice {
        case .automatic: return (Palette.mac(scheme), Palette.macFill(scheme))
        case .follow: return (Palette.heat(scheme), Palette.heatFill(scheme))
        default: return (Palette.fan(scheme), Palette.fanFill(scheme))
        }
    }

    /// The choice in use is full colour with white words; the others are pale.
    private func choiceButton(_ choice: FanChoice) -> some View {
        let on = model.choice == choice
        let colours = tint(choice)
        return Button { model.choose(choice) } label: {
            VStack(spacing: 0) {
                Text(choice.title).font(.callout.weight(.semibold)).monospacedDigit()
                Text(hint(choice)).font(.caption2).opacity(on ? 0.92 : 0.85)
            }
            .foregroundStyle(on ? Color.white : colours.words)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 2)
            .background(on ? colours.fill : Palette.pale(colours.words, scheme), in: RoundedRectangle(cornerRadius: 9, style: .continuous))
            .overlay(Dashed(on: on, colour: colours.words, radius: 9))
            .contentShape(Rectangle())
        }
        .buttonStyle(PressStyle())
        .accessibilityLabel("\(choice.title), \(hint(choice))")
        .accessibilityAddTraits(on ? .isSelected : [])
        .accessibilityIdentifier("choice-\(choice.rawValue)")
    }

    /// The few words under a button; Quiet and Cool say your own figure once you changed it in Settings.
    private func hint(_ choice: FanChoice) -> String {
        Presets.hint(choice, quiet: model.quietPercent, cool: model.coolPercent)
    }

    /// "For 1m · 3m · 5m · 10m · 30m · 1h · No end": how long a choice stays on before the Mac gets the
    /// fans back. The time in use is full colour.
    private var lastingLine: some View {
        HStack(spacing: 3) {
            Text("For").font(.caption).foregroundStyle(.secondary).fixedSize()
            ForEach(Lasting.allCases, id: \.self) { one in
                // A time another app asked for shows here while it runs (0.3.1); then his own pick again.
                let on = OutsideAsk.shown(pick: model.lasting, ownSeconds: model.ownSeconds) == one
                Button { model.setLasting(one) } label: {
                    Text(one.title).font(.caption.weight(.medium)).lineLimit(1).fixedSize()
                        .foregroundStyle(on ? Color.white : Palette.fan(scheme))
                        .padding(.horizontal, 4)
                        .frame(height: 20)
                        .background(on ? Palette.fanFill(scheme) : Palette.pale(Palette.fan(scheme), scheme),
                                    in: RoundedRectangle(cornerRadius: 6, style: .continuous))
                        .overlay(Dashed(on: on, colour: Palette.fan(scheme), radius: 6))
                        .contentShape(Rectangle())
                }
                .buttonStyle(PressStyle())
                .accessibilityLabel("A choice stays on for: \(one.title)")
                .accessibilityAddTraits(on ? .isSelected : [])
                .accessibilityIdentifier("lasting-\(one.rawValue)")
            }
            Spacer(minLength: 0)
        }
        .accessibilityIdentifier("lastingLine")
    }

    /// The small graph of the last 15 minutes; a tap opens the large one.
    private var graph: some View {
        Button(action: openGraph) {
            SmallGraph(history: model.history, now: model.historyNow, top: model.topSpeed, sensor: model.smallGraph)
        }
        .buttonStyle(PressStyle())
        .accessibilityLabel("Graph of temperature and fan speed, last 15 minutes. Opens the large graph.")
        .accessibilityIdentifier("graphButton")
    }

    /// The four quick choices, and right under them the slim My speed panel (0.7.4): five ways to set a speed
    /// together, then the "For" line that goes for all of them.
    private var choices: some View {
        VStack(spacing: 6) {
            HStack(spacing: 6) { choiceButton(.automatic); choiceButton(.quiet) }
            HStack(spacing: 6) { choiceButton(.cool); choiceButton(.full) }
            mySpeed
        }
    }

    /// My speed: one slim panel, the words on the left and the slider inside it. Full blue with a white slider
    /// while it is on, pale blue with a blue slider while it is not.
    private var mySpeed: some View {
        let on = model.choice == .mySpeed
        let blue = Palette.fan(scheme)
        return HStack(spacing: 8) {
            Button { model.choose(.mySpeed) } label: {
                // The widest figure keeps the room, so the slider does not move while the figure changes.
                ZStack(alignment: .leading) {
                    Text("My speed 100 %").hidden()
                    Text("My speed \(Int(model.myPercent)) %")
                }
                .font(.callout.weight(.semibold)).monospacedDigit().lineLimit(1).fixedSize()
                .foregroundStyle(on ? Color.white : blue)
                .padding(.leading, 10)
                .frame(maxHeight: .infinity)
                .contentShape(Rectangle())
            }
            .buttonStyle(PressStyle())
            .accessibilityLabel("My speed \(Int(model.myPercent)) %, \(hint(.mySpeed))")
            .accessibilityAddTraits(on ? .isSelected : [])
            .accessibilityIdentifier("choice-\(FanChoice.mySpeed.rawValue)")
            DragSlider(value: model.myPercent, range: 0...100, step: 1, tint: on ? Color.white : Palette.fanFill(scheme),
                       id: "mySpeedSlider", label: "My speed in per cent", onFill: on) { model.setMyPercent($0) }
                .padding(.trailing, 8)
        }
        .frame(height: 28)
        .background(on ? Palette.fanFill(scheme) : Palette.pale(blue, scheme), in: RoundedRectangle(cornerRadius: 9, style: .continuous))
            .overlay(Dashed(on: on, colour: blue, radius: 9))
    }

    /// Follow temperature (0.7.5): one slim panel like My speed. The words on the left with both figures, and inside
    /// it one line with two knobs: the left knob is Start, the right knob is Full.
    private var follow: some View {
        let on = model.choice == .follow
        let heat = Palette.heat(scheme)
        return HStack(spacing: 8) {
            Button { model.choose(.follow) } label: {
                // The widest figures keep the room, so the line does not move while a figure changes.
                ZStack(alignment: .leading) {
                    Text("Follow 85\u{00B0} to 100\u{00B0}").hidden()
                    Text("Follow \(Words.degrees(model.followStart)) to \(Words.degrees(model.followFull))")
                }
                .font(.callout.weight(.semibold)).monospacedDigit().lineLimit(1).fixedSize()
                .foregroundStyle(on ? Color.white : heat)
                .padding(.leading, 10)
                .frame(maxHeight: .infinity)
                .contentShape(Rectangle())
            }
            .buttonStyle(PressStyle())
            .help("Follow temperature: \(hint(.follow))")
            .accessibilityLabel("Follow temperature, \(hint(.follow)), from \(Int(model.followStart)) to \(Int(model.followFull)) degrees")
            .accessibilityAddTraits(on ? .isSelected : [])
            .accessibilityIdentifier("choice-\(FanChoice.follow.rawValue)")
            RangeSlider(low: model.followStart, high: model.followFull,
                        range: Follow.startRange.lowerBound...Follow.fullRange.upperBound, step: Follow.step,
                        tint: on ? Color.white : Palette.heatFill(scheme), onFill: on,
                        setLow: { model.setFollow(start: $0) }, setHigh: { model.setFollow(full: $0) })
                .help("Left knob: Start, at or below it the fans run at their lowest. Right knob: Full, at or above it the fans run at their top. In between, the speed rises evenly.")
                .padding(.trailing, 8)
        }
        .frame(height: 28)
        .background(on ? Palette.heatFill(scheme) : Palette.pale(heat, scheme), in: RoundedRectangle(cornerRadius: 9, style: .continuous))
            .overlay(Dashed(on: on, colour: heat, radius: 9))
    }
}

/// One line with two knobs: the left one is Start, the right one Full. The knob nearer to the pointer moves.
struct RangeSlider: View {
    let low: Double
    let high: Double
    let range: ClosedRange<Double>
    let step: Double
    let tint: Color
    var onFill = false
    let setLow: (Double) -> Void
    let setHigh: (Double) -> Void
    @Environment(\.colorScheme) private var scheme
    @State private var moving: Int?

    private let knob: CGFloat = 16

    var body: some View {
        GeometryReader { geometry in
            let run = max(geometry.size.width - knob, 1)
            let span = range.upperBound - range.lowerBound
            let a = (min(max(low, range.lowerBound), range.upperBound) - range.lowerBound) / span
            let b = (min(max(high, range.lowerBound), range.upperBound) - range.lowerBound) / span
            ZStack(alignment: .leading) {
                Capsule().fill(tint.opacity(onFill ? 0.4 : scheme == .dark ? 0.32 : 0.22)).frame(height: 4).padding(.horizontal, knob / 2)
                Capsule().fill(tint).frame(width: max(run * (b - a), 0), height: 4).offset(x: run * a + knob / 2)
                Circle().fill(tint).frame(width: knob, height: knob)
                    .overlay(Circle().strokeBorder(Color.white.opacity(0.85), lineWidth: 1.5))
                    .offset(x: run * a).accessibilityIdentifier("followStartSlider")
                Circle().fill(tint).frame(width: knob, height: knob)
                    .overlay(Circle().strokeBorder(Color.white.opacity(0.85), lineWidth: 1.5))
                    .offset(x: run * b).accessibilityIdentifier("followFullSlider")
            }
            .frame(height: geometry.size.height)
            .contentShape(Rectangle())
            .gesture(DragGesture(minimumDistance: 0).onChanged { drag in
                let part = min(max((drag.location.x - knob / 2) / run, 0), 1)
                let raw = range.lowerBound + part * span
                let which = moving ?? (abs(raw - low) <= abs(raw - high) ? 0 : 1)
                moving = which
                let value = (raw / step).rounded() * step
                if which == 0 { setLow(value) } else { setHigh(value) }
            }.onEnded { _ in moving = nil })
        }
        .frame(height: 20)
        .accessibilityElement(children: .contain)
        .accessibilityLabel("Start and Full temperature")
        .accessibilityValue("\(Int(low)) to \(Int(high))")
    }
}

/// A slider drawn by the app: it keeps its colour while the panel is not the window in front
/// (the Mac's own slider goes grey there).
struct DragSlider: View {
    let value: Double
    let range: ClosedRange<Double>
    let step: Double
    let tint: Color
    let id: String
    let label: String
    /// True while the slider lies on a full-colour panel: its empty part is then a little stronger, to stay seen.
    var onFill = false
    let set: (Double) -> Void
    @Environment(\.colorScheme) private var scheme

    private let knob: CGFloat = 16

    var body: some View {
        GeometryReader { geometry in
            let run = max(geometry.size.width - knob, 1)
            let share = (min(max(value, range.lowerBound), range.upperBound) - range.lowerBound) / (range.upperBound - range.lowerBound)
            ZStack(alignment: .leading) {
                Capsule().fill(tint.opacity(onFill ? 0.4 : scheme == .dark ? 0.32 : 0.22)).frame(height: 4).padding(.horizontal, knob / 2)
                Capsule().fill(tint).frame(width: run * share + knob / 2, height: 4).padding(.leading, knob / 2 - 2)
                Circle().fill(tint).frame(width: knob, height: knob)
                    .overlay(Circle().strokeBorder(Color.white.opacity(0.85), lineWidth: 1.5))
                    .offset(x: run * share)
            }
            .frame(height: geometry.size.height)
            .contentShape(Rectangle())
            .gesture(DragGesture(minimumDistance: 0).onChanged { drag in
                let part = min(max((drag.location.x - knob / 2) / run, 0), 1)
                let raw = range.lowerBound + part * (range.upperBound - range.lowerBound)
                set(min(max((raw / step).rounded() * step, range.lowerBound), range.upperBound))
            })
        }
        .frame(height: 20)
        .accessibilityElement()
        .accessibilityLabel(label)
        .accessibilityValue("\(Int(value))")
        .accessibilityAdjustableAction { direction in
            switch direction {
            case .increment: set(min(value + step, range.upperBound))
            case .decrement: set(max(value - step, range.lowerBound))
            @unknown default: break
            }
        }
        .accessibilityIdentifier(id)
    }
}


/// 0.7.10: a button that is not on gets a thin dashed frame in its own colour; the one in use is full colour, no frame.
struct Dashed: View {
    let on: Bool
    let colour: Color
    let radius: CGFloat
    var body: some View {
        RoundedRectangle(cornerRadius: radius, style: .continuous)
            .strokeBorder(colour.opacity(on ? 0 : 0.6), style: StrokeStyle(lineWidth: 1, dash: [3, 2.5]))
            .allowsHitTesting(false)
    }
}
