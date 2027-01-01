public import IEC
public import IEC_61966_2

extension IEC.`61966`.`2`.`1`.SRGB.Level {

    @usableFromInline
    enum Table {}
}

extension IEC.`61966`.`2`.`1`.SRGB.Level.Table {

    @usableFromInline
    static let double = IEC.`61966`.`2`.`1`.SRGB.Level.Bucket<Double>.all(
        from: { Double(bitPattern: (258_560 + UInt64($0)) << 44) },
        level: { plain($0) }
    )

    @usableFromInline
    static let float = IEC.`61966`.`2`.`1`.SRGB.Level.Bucket<Float>.all(
        from: { Float(bitPattern: (29_184 + UInt32($0)) << 15) },
        level: { plain(Double($0)) }
    )

    @usableFromInline
    static let linear = InlineArray<256, Double> { level in
        IEC.`61966`.`2`.`1`.SRGB.TransferFunction.linear(Double(level) / 255)
    }

    @usableFromInline
    static let single = InlineArray<256, Float> { Float(linear[$0]) }

    static func plain(_ linear: Double) -> UInt8 {
        IEC.`61966`.`2`.`1`.SRGB.Level.nearest(IEC.`61966`.`2`.`1`.SRGB.TransferFunction.encoded(linear))
    }
}
