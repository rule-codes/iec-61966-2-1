public import IEC
public import IEC_61966_2

extension IEC.`61966`.`2`.`1` {

    public struct SRGB: Sendable, Hashable {

        public var r: Double {
            didSet { r = Self.normalized(r) }
        }

        public var g: Double {
            didSet { g = Self.normalized(g) }
        }

        public var b: Double {
            didSet { b = Self.normalized(b) }
        }

        public init(r: Double, g: Double, b: Double) {
            self.r = Self.normalized(r)
            self.g = Self.normalized(g)
            self.b = Self.normalized(b)
        }
    }
}

extension IEC.`61966`.`2`.`1`.SRGB {
    @inlinable
    static func normalized(_ component: Double) -> Double {
        component.isNaN ? 0 : min(max(component, 0), 1)
    }
}

extension IEC.`61966`.`2`.`1`.SRGB {

    public init(gray: Double) {
        self.init(r: gray, g: gray, b: gray)
    }
}

extension IEC.`61966`.`2`.`1`.SRGB {

    public static let black = Self(r: 0, g: 0, b: 0)

    public static let white = Self(r: 1, g: 1, b: 1)

    public static let red = Self(r: 1, g: 0, b: 0)

    public static let green = Self(r: 0, g: 1, b: 0)

    public static let blue = Self(r: 0, g: 0, b: 1)

    public static let cyan = Self(r: 0, g: 1, b: 1)

    public static let magenta = Self(r: 1, g: 0, b: 1)

    public static let yellow = Self(r: 1, g: 1, b: 0)
}

extension IEC.`61966`.`2`.`1`.SRGB {

    public init(r255 r: some BinaryInteger, g255 g: some BinaryInteger, b255 b: some BinaryInteger) {
        self.init(r: Double(r) / 255.0, g: Double(g) / 255.0, b: Double(b) / 255.0)
    }

    @inlinable
    public var r255: Int {
        Int(Level.nearest(r))
    }

    @inlinable
    public var g255: Int {
        Int(Level.nearest(g))
    }

    @inlinable
    public var b255: Int {
        Int(Level.nearest(b))
    }
}

extension IEC.`61966`.`2`.`1`.SRGB {

    public init?(hex: String) {
        var digits = hex.drop(while: { $0.isWhitespace })
        while digits.last?.isWhitespace == true {
            _ = digits.popLast()
        }
        if digits.first == "#" {
            digits = digits.dropFirst()
        }

        guard digits.allSatisfy({ $0.isHexDigit }), let value = UInt64(digits, radix: 16) else {
            return nil
        }

        switch digits.count {
        case 3:
            let r = Double((value >> 8) & 0xF) / 15.0
            let g = Double((value >> 4) & 0xF) / 15.0
            let b = Double(value & 0xF) / 15.0
            self.init(r: r, g: g, b: b)

        case 6:
            let r = Double((value >> 16) & 0xFF) / 255.0
            let g = Double((value >> 8) & 0xFF) / 255.0
            let b = Double(value & 0xFF) / 255.0
            self.init(r: r, g: g, b: b)

        default:
            return nil
        }
    }

    public var hex: String {
        let levels = [r, g, b].reduce(1) { $0 << 8 | UInt32(Level.nearest($1)) }
        return "#" + String(levels, radix: 16, uppercase: true).dropFirst()
    }
}
