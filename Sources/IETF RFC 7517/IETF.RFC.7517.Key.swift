public import Byte
public import IETF_RFC
public import IETF_RFC_3986
public import IETF_RFC_8259

extension IETF.RFC.`7517` {

    @frozen public struct Key: Hashable, Sendable {

        public let type: String

        public let use: String?

        public let operations: [String]?

        public let algorithm: String?

        public let identifier: String?

        public let url: IETF.RFC.`3986`.URI?

        public let chain: [[Byte]]?

        public let thumbprint: [Byte]?

        public let thumbprintSHA256: [Byte]?

        public let json: IETF.RFC.`8259`.Object

        public init(json: IETF.RFC.`8259`.Object) throws(IETF.RFC.`7517`.Error) {
            let type = try IETF.RFC.`7517`.JSON.string(json, "kty")
            guard !type.isEmpty else {
                throw .init(reason: "the member 'kty' is empty")
            }
            let use = try IETF.RFC.`7517`.JSON.optionalString(json, "use")
            let operations = try IETF.RFC.`7517`.JSON.strings(json, "key_ops")
            if let operations {
                var seen: Swift.Set<String> = []
                for operation in operations where !seen.insert(operation).inserted {
                    throw .init(reason: "the member 'key_ops' holds '\(operation)' twice")
                }
                if let use, let allowed = Self.operations[use] {
                    for operation in operations where !allowed.contains(operation) {
                        throw .init(reason: "the operation '\(operation)' does not agree with the use '\(use)'")
                    }
                }
            }
            var chain: [[Byte]]?
            if let certificates = try IETF.RFC.`7517`.JSON.strings(json, "x5c") {
                guard !certificates.isEmpty else {
                    throw .init(reason: "the member 'x5c' is empty")
                }
                var decoded: [[Byte]] = []
                for certificate in certificates {
                    decoded.append(try IETF.RFC.`7517`.JSON.base64(certificate, member: "x5c"))
                }
                chain = decoded
            }
            self.type = type
            self.use = use
            self.operations = operations
            self.algorithm = try IETF.RFC.`7517`.JSON.optionalString(json, "alg")
            self.identifier = try IETF.RFC.`7517`.JSON.optionalString(json, "kid")
            var url: IETF.RFC.`3986`.URI?
            if let text = try IETF.RFC.`7517`.JSON.optionalString(json, "x5u") {
                do throws(IETF.RFC.`3986`.Error) {
                    url = try IETF.RFC.`3986`.URI(text)
                } catch {
                    throw .init(reason: "the member 'x5u' is not a URI")
                }
            }
            self.url = url
            self.chain = chain
            self.thumbprint = try Self.thumbprint(json, "x5t", length: 20)
            self.thumbprintSHA256 = try Self.thumbprint(json, "x5t#S256", length: 32)
            self.json = json
        }
    }
}

extension IETF.RFC.`7517`.Key {

    public static let operations: [String: Swift.Set<String>] = [
        "sig": ["sign", "verify"],
        "enc": ["encrypt", "decrypt", "wrapKey", "unwrapKey", "deriveKey", "deriveBits"],
    ]

    public init(_ bytes: [Byte]) throws(IETF.RFC.`7517`.Error) {
        try self.init(json: IETF.RFC.`7517`.JSON.object(bytes, part: "key"))
    }

    public var bytes: [Byte] {
        IETF.RFC.`7517`.JSON.bytes(json)
    }

    public subscript(_ member: String) -> IETF.RFC.`8259`.Value? {
        json[member]
    }

    private static func thumbprint(
        _ json: IETF.RFC.`8259`.Object,
        _ member: String,
        length: Int
    ) throws(IETF.RFC.`7517`.Error) -> [Byte]? {
        guard let text = try IETF.RFC.`7517`.JSON.optionalString(json, member) else { return nil }
        let digest = try IETF.RFC.`7517`.JSON.base64URL(text, member: member)
        guard digest.count == length else {
            throw .init(reason: "the member '\(member)' has \(digest.count) bytes, not \(length)")
        }
        return digest
    }
}
