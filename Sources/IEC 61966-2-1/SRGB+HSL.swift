public import IEC
public import IEC_61966_2

extension IEC.`61966`.`2`.`1`.SRGB {

    public init(
        hue: IEC.`61966`.`2`.`1`.Hue,
        saturation: IEC.`61966`.`2`.`1`.Saturation,
        lightness: IEC.`61966`.`2`.`1`.Lightness
    ) {
        let h = hue.degrees
        let l = lightness.value
        let amplitude = saturation.value * min(l, 1 - l)

        self.init(
            r: Self.channel(offset: 0, hue: h, lightness: l, amplitude: amplitude),
            g: Self.channel(offset: 8, hue: h, lightness: l, amplitude: amplitude),
            b: Self.channel(offset: 4, hue: h, lightness: l, amplitude: amplitude)
        )
    }

    public init(h: Double, s: Double, l: Double) {
        self.init(
            hue: IEC.`61966`.`2`.`1`.Hue(normalizing: h),
            saturation: IEC.`61966`.`2`.`1`.Saturation(clamping: s),
            lightness: IEC.`61966`.`2`.`1`.Lightness(clamping: l)
        )
    }

    private static func channel(offset: Double, hue: Double, lightness: Double, amplitude: Double) -> Double {
        let sector = (offset + hue / 30).truncatingRemainder(dividingBy: 12)
        return lightness - amplitude * max(-1, min(sector - 3, 9 - sector, 1))
    }
}

extension IEC.`61966`.`2`.`1`.SRGB {

    public var hsl:
        (
            hue: IEC.`61966`.`2`.`1`.Hue,
            saturation: IEC.`61966`.`2`.`1`.Saturation,
            lightness: IEC.`61966`.`2`.`1`.Lightness
        )
    {
        let (h, s, l) = hslValues
        return (
            hue: IEC.`61966`.`2`.`1`.Hue(normalizing: h),
            saturation: IEC.`61966`.`2`.`1`.Saturation(clamping: s),
            lightness: IEC.`61966`.`2`.`1`.Lightness(clamping: l)
        )
    }

    public var hslValues: (h: Double, s: Double, l: Double) {
        let maxC = max(r, g, b)
        let minC = min(r, g, b)
        let delta = maxC - minC

        let l = (maxC + minC) / 2.0

        if delta == 0 {
            return (h: 0, s: 0, l: l)
        }

        let s =
            l > 0.5
            ? delta / (2.0 - maxC - minC)
            : delta / (maxC + minC)

        var h: Double
        switch maxC {
        case r:
            h = (g - b) / delta

        case g:
            h = (b - r) / delta + 2

        default:
            h = (r - g) / delta + 4
        }

        h *= 60
        if h < 0 { h += 360 }

        return (h: h, s: s, l: l)
    }
}
