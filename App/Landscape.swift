import UIKit

final class Landscape: UIView {
    var scene: Postcard.Scene = .harbor {
        didSet { setNeedsDisplay() }
    }

    // MARK: - Drawing

    override func draw(_: CGRect) {
        guard let context = UIGraphicsGetCurrentContext() else { return }
        context.scaleBy(x: bounds.width / 160, y: bounds.height / 120)
        let colors = scene.inks
        colors.sky.setFill()
        UIRectFill(CGRect(x: 0, y: 0, width: 160, height: 120))
        colors.sun.setFill()
        let sunset = CGRect(x: scene == .peaks || scene == .cliffs ? 28 : 86, y: 18, width: 48, height: 48)
        UIBezierPath(ovalIn: sunset).fill()

        switch scene {
        case .peaks:
            ridge([70, 60, 82, 45, 73, 58], ink: colors.far)
            ridge([98, 82, 88, 64, 32, 62, 72], ink: colors.near)
        case .cliffs:
            ridge([80, 75, 74, 76, 60, 48], ink: colors.far)
            ridge([44, 39, 53, 94, 99, 103, 86, 70, 68], ink: colors.near)
        case .harbor:
            ridge([74, 49, 66, 78, 69], ink: colors.far)
            ridge([79, 80], ink: colors.near)
            colors.sky.setFill()
            let sail = UIBezierPath()
            sail.move(to: CGPoint(x: 71, y: 62))
            sail.addLine(to: CGPoint(x: 71, y: 92))
            sail.addLine(to: CGPoint(x: 53, y: 92))
            sail.fill()
            UIRectFill(CGRect(x: 52, y: 95, width: 27, height: 3))
        case .islands:
            ridge([32, 48, 72, 59, 75, 66, 58], ink: colors.far)
            ridge([56, 85, 93, 93, 93, 80, 46], ink: colors.near)
        case .dunes:
            dune(from: 54, to: 89, bend: 12, ink: colors.far)
            dune(from: 119, to: 55, bend: 68, ink: colors.near)
        case .hills:
            dune(from: 88, to: 68, bend: 8, ink: colors.far)
            dune(from: 66, to: 105, bend: 78, ink: colors.near)
        }
    }

    private func ridge(_ heights: [CGFloat], ink: UIColor) {
        let path = UIBezierPath()
        path.move(to: CGPoint(x: 0, y: 120))
        for (index, height) in heights.enumerated() {
            let offset = 160 * CGFloat(index) / CGFloat(heights.count - 1)
            path.addLine(to: CGPoint(x: offset, y: height))
        }
        path.addLine(to: CGPoint(x: 160, y: 120))
        ink.setFill()
        path.fill()
    }

    private func dune(from start: CGFloat, to end: CGFloat, bend: CGFloat, ink: UIColor) {
        let path = UIBezierPath()
        path.move(to: CGPoint(x: 0, y: start))
        path.addQuadCurve(to: CGPoint(x: 160, y: end), controlPoint: CGPoint(x: 70, y: bend))
        path.addLine(to: CGPoint(x: 160, y: 120))
        path.addLine(to: CGPoint(x: 0, y: 120))
        ink.setFill()
        path.fill()
    }
}

private extension Postcard.Scene {
    struct Inks {
        let sky: UIColor
        let sun: UIColor
        let far: UIColor
        let near: UIColor

        init(_ sky: Int, _ sun: Int, _ far: Int, _ near: Int) {
            self.sky = UIColor(rgb: sky)
            self.sun = UIColor(rgb: sun)
            self.far = UIColor(rgb: far)
            self.near = UIColor(rgb: near)
        }
    }

    var inks: Inks {
        switch self {
        case .harbor: return Inks(0xFFB08C, 0xFFF0B2, 0xCB5548, 0x264C62)
        case .peaks: return Inks(0xF9DDD1, 0xE24347, 0x948399, 0x34385A)
        case .dunes: return Inks(0xFFCC83, 0xFFF7CE, 0xED883E, 0xA73A26)
        case .islands: return Inks(0xA2D9D8, 0xFFF6CF, 0x498FA0, 0x134E5F)
        case .cliffs: return Inks(0xBABDE4, 0xFFF0CD, 0x6475AB, 0x292F59)
        case .hills: return Inks(0xFCD69D, 0xFF825E, 0x74A574, 0x14554A)
        }
    }
}

private extension UIColor {
    convenience init(rgb: Int) {
        self.init(red: CGFloat(rgb >> 16) / 255, green: CGFloat((rgb >> 8) & 255) / 255,
                  blue: CGFloat(rgb & 255) / 255, alpha: 1)
    }
}
