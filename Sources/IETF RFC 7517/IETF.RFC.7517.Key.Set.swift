public import Byte
public import IETF_RFC
public import IETF_RFC_8259

extension IETF.RFC.`7517`.Key {

    @frozen public struct Set: Hashable, Sendable {

        public let keys: [IETF.RFC.`7517`.Key]

        public let json: IETF.RFC.`8259`.Object

        public init(json: IETF.RFC.`8259`.Object) throws(IETF.RFC.`7517`.Error) {
            guard let value = json["keys"] else {
                throw .init(reason: "the member 'keys' is missing")
            }
            guard let array = value.array else {
                throw .init(reason: "the member 'keys' is not an array")
            }
            var keys: [IETF.RFC.`7517`.Key] = []
            for element in array {
                guard let object = element.object else { continue }
                do throws(IETF.RFC.`7517`.Error) {
                    keys.append(try IETF.RFC.`7517`.Key(json: object))
                } catch {
                    continue
                }
            }
            self.keys = keys
            self.json = json
        }
    }
}

extension IETF.RFC.`7517`.Key.Set {

    public init(_ bytes: [Byte]) throws(IETF.RFC.`7517`.Error) {
        try self.init(json: IETF.RFC.`7517`.JSON.object(bytes, part: "key set"))
    }

    public var bytes: [Byte] {
        IETF.RFC.`7517`.JSON.bytes(json)
    }

    public func key(identifier: String) -> IETF.RFC.`7517`.Key? {
        keys.first { $0.identifier == identifier }
    }
}
