public import IEC
public import IEC_61966_2

extension IEC.`61966`.`2`.`1`.Lightness {

    public struct Error: Swift::Error {
        public let value: Double
    }
}

extension IEC.`61966`.`2`.`1`.Lightness.Error: Swift.Equatable {}
extension IEC.`61966`.`2`.`1`.Lightness.Error: Swift.Hashable {}
