public import IEC
public import IEC_61966_2

extension IEC.`61966`.`2`.`1`.SRGB.Level {

    @usableFromInline
    struct Bucket<Value: BinaryFloatingPoint & Sendable>: Sendable {

        @usableFromInline
        let threshold: Value

        @usableFromInline
        let level: UInt8
    }
}

extension IEC.`61966`.`2`.`1`.SRGB.Level.Bucket {

    @usableFromInline
    static var lowest: Value { 0x1p-13 }

    static func all(from start: (UInt16) -> Value, level: (Value) -> UInt8) -> [Self] {
        (0..<(13 * 256)).map { index in
            Self(start: start(index), last: start(index + 1).nextDown, level: level)
        }
    }

    init(start: Value, last: Value, level: (Value) -> UInt8) {
        let first = level(start)
        guard level(last) != first else {
            self.init(threshold: .infinity, level: first)
            return
        }
        var below = start
        var above = last
        while below.nextUp < above {
            let middle = below + (above - below) / 2
            if level(middle) > first { above = middle } else { below = middle }
        }
        self.init(threshold: above, level: first)
    }
}
