public import IEC
public import IEC_61966_2
import ISO_9899

extension IEC.`61966`.`2`.`1`.LinearLight {

    public struct Error: Swift::Error {
        public let value: Double
    }
}

extension IEC.`61966`.`2`.`1`.LinearLight.Error: Swift.Equatable {}
extension IEC.`61966`.`2`.`1`.LinearLight.Error: Swift.Hashable {}
