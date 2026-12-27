import IEC
import IEC_61966_2_1
import Testing

@Suite struct `SRGB+HSL Tests` {
    private typealias Space = IEC.`61966`.`2`.`1`

    static let colours: [(red: Double, green: Double, blue: Double, hue: Double, saturation: Double, lightness: Double)] = [
        (1, 0, 0, 0, 1, 0.5),
        (1, 1, 0, 60, 1, 0.5),
        (0, 1, 0, 120, 1, 0.5),
        (0, 1, 1, 180, 1, 0.5),
        (0, 0, 1, 240, 1, 0.5),
        (1, 0, 1, 300, 1, 0.5),
        (1, 0, 0.5, 330, 1, 0.5),
        (0.5, 0, 0, 0, 1, 0.25),
        (0.25, 0.5, 0.25, 120, 1.0 / 3, 0.375),
        (0.75, 0.75, 1, 240, 1, 0.875),
        (1, 0.875, 0.75, 30, 1, 0.875),
        (0.625, 0.5, 0.75, 270, 1.0 / 3, 0.625),
    ]

    @Test(arguments: colours)
    func `a colour is its hue, saturation and lightness, both ways`(
        colour: (red: Double, green: Double, blue: Double, hue: Double, saturation: Double, lightness: Double)
    ) {
        let values = Space.SRGB(r: colour.red, g: colour.green, b: colour.blue).hslValues
        #expect(abs(values.h - colour.hue) < 1e-9)
        #expect(abs(values.s - colour.saturation) < 1e-9)
        #expect(abs(values.l - colour.lightness) < 1e-9)

        let back = Space.SRGB(h: colour.hue, s: colour.saturation, l: colour.lightness)
        #expect(abs(back.r - colour.red) < 1e-9)
        #expect(abs(back.g - colour.green) < 1e-9)
        #expect(abs(back.b - colour.blue) < 1e-9)
    }

    @Test(arguments: [0, 0.25, 0.5, 1])
    func `a gray has no hue and no saturation, and any hue without saturation is that gray`(gray: Double) {
        let values = Space.SRGB(gray: gray).hslValues
        #expect(values.h == 0 && values.s == 0 && values.l == gray)
        #expect(Space.SRGB(h: 200, s: 0, l: gray) == Space.SRGB(gray: gray))
    }
}
