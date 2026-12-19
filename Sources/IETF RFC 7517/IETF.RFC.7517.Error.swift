public import IETF_RFC

extension IETF.RFC.`7517` {

    @frozen public struct Error: Swift.Error, Hashable, Sendable {

        public let reason: String

        public init(reason: String) {
            self.reason = reason
        }
    }
}

extension IETF.RFC.`7517`.Error: CustomStringConvertible {
    public var description: String { reason }
}
