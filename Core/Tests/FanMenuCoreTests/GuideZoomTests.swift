import XCTest
@testable import FanMenuCore

final class GuideZoomTests: XCTestCase {
    /// 0.7.12: a picture opens 1.5 times, smaller on a small screen, never under half; a tall one has its lines beside it.
    func testGuideZoom() {
        let wide = CGSize(width: 300, height: 100), tall = CGSize(width: 300, height: 447)
        XCTAssertEqual(GuideZoom.forScreen(natural: wide, lines: 4, screen: CGSize(width: 1728, height: 1000)), 1.5)
        XCTAssertLessThan(GuideZoom.forScreen(natural: tall, lines: 9, screen: CGSize(width: 1280, height: 700)), 1.5)
        XCTAssertEqual(GuideZoom.forScreen(natural: tall, lines: 9, screen: CGSize(width: 400, height: 300)), 0.5)
        XCTAssertTrue(GuideZoom.linesBeside(tall))
        XCTAssertFalse(GuideZoom.linesBeside(wide))
    }
}
