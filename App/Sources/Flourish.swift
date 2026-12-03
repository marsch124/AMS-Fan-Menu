import AppKit
import SwiftUI

/// A short random show for the fan mark when you switch the fans on yourself.
/// One pose per moment: `pose(at:)` says how far the fan is turned, how big it is and where it sits.
enum Flourish: CaseIterable {
    case spinUp, windUp, wobble, breathe, shake, flip, twirl

    static let seconds: Double = 1.8

    struct Pose { var turn: Double = 0; var scaleX: Double = 1; var scaleY: Double = 1; var dx: Double = 0; var dy: Double = 0 }

    /// A new random one, never the same twice in a row.
    static func random(not last: Flourish?) -> Flourish {
        allCases.filter { $0 != last }.randomElement() ?? .spinUp
    }

    private func easeOut(_ t: Double) -> Double { 1 - pow(1 - t, 3) }
    private func smooth(_ t: Double) -> Double { t * t * (3 - 2 * t) }

    /// `t` runs from 0 to 1; every show ends at rest (pose 0), so the mark lands as it was.
    func pose(at t: Double) -> Pose {
        let t = min(max(t, 0), 1)
        let fade = 1 - t
        var p = Pose()
        switch self {
        case .spinUp:   // starts slowly, whirls, slows to a stop
            p.turn = 12 * .pi * smooth(t)
        case .windUp:   // a little back, then a fast turn
            p.turn = t < 0.2 ? -0.9 * sin(.pi * t / 0.2) : 16 * .pi * easeOut((t - 0.2) / 0.8)
        case .wobble:   // swings like a pendulum
            p.turn = sin(t * 6 * .pi) * 0.9 * fade
        case .breathe:  // grows and shrinks while it turns
            let s = 1 - 0.3 * sin(t * 4 * .pi) * fade
            p.scaleX = s; p.scaleY = s
            p.turn = 6 * .pi * easeOut(t)
        case .shake:    // shivers, then settles
            p.dx = sin(t * 46) * 1.4 * fade
            p.turn = sin(t * 30) * 0.18 * fade
        case .flip:     // turns over like a coin, spinning
            p.scaleX = cos(t * 4 * .pi * smooth(t) + 0)
            p.turn = 4 * .pi * easeOut(t)
        case .twirl:    // spins and hops
            p.dy = abs(sin(t * 3 * .pi)) * 1.6 * fade
            p.turn = 8 * .pi * easeOut(t)
        }
        return p
    }
}

/// The menu bar mark's show: redraws about 30 times a second for under two seconds, then rests.
final class FlourishPlayer {
    private var timer: Timer?
    private var started = Date()
    private(set) var kind: Flourish?
    var isRunning: Bool { timer != nil }
    var draw: ((Flourish.Pose) -> Void)?

    func play(_ kind: Flourish, done: @escaping () -> Void) {
        timer?.invalidate()
        self.kind = kind
        started = Date()
        let timer = Timer(timeInterval: 1.0 / 30, repeats: true) { [weak self] timer in
            guard let self else { timer.invalidate(); return }
            let t = Date().timeIntervalSince(self.started) / Flourish.seconds
            if t >= 1 {
                timer.invalidate()
                self.timer = nil
                done()
            } else {
                self.draw?(kind.pose(at: t))
            }
        }
        RunLoop.main.add(timer, forMode: .common)
        self.timer = timer
    }

    func stop() { timer?.invalidate(); timer = nil }
}

/// The panel header's tile: the blue tile stays, the white fan does the show.
struct FanTileView: View {
    var size: CGFloat = 22
    var show: Flourish?
    var startedAt: Date

    var body: some View {
        ZStack {
            Image(nsImage: TileArt.image(size: size, blank: true)).accessibilityHidden(true)
            TimelineView(.animation(minimumInterval: 1.0 / 30, paused: show == nil)) { context in
                let t = context.date.timeIntervalSince(startedAt) / Flourish.seconds
                let p = (show != nil && t < 1) ? show!.pose(at: t) : Flourish.Pose()
                Canvas { gc, canvasSize in
                    let inset = canvasSize.width * 0.13
                    let side = canvasSize.width - inset * 2
                    let scale = side / 24
                    var path = Path(Glyph.fan.path)
                    path = path.applying(CGAffineTransform(scaleX: scale, y: scale))
                    gc.translateBy(x: canvasSize.width / 2 + p.dx * size / 18, y: canvasSize.height / 2 - p.dy * size / 18)
                    gc.rotate(by: .radians(p.turn))
                    gc.scaleBy(x: p.scaleX, y: p.scaleY)
                    gc.translateBy(x: -side / 2, y: -side / 2)
                    gc.stroke(path, with: .color(.white), style: StrokeStyle(lineWidth: 2.1 * scale, lineCap: .round, lineJoin: .round))
                }
                .frame(width: size, height: size)
            }
        }
        .frame(width: size, height: size)
    }
}
