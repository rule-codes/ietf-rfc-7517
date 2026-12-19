import Byte
public import IETF_RFC
public import IETF_RFC_8017

extension IETF.RFC.`7517`.Key {

    public func rsa() throws(IETF.RFC.`7517`.Error) -> IETF.RFC.`8017`.Key {
        guard type == "RSA" else {
            throw .init(reason: "the key type is '\(type)', not 'RSA'")
        }
        let modulus = try integer("n")
        let exponent = try integer("e")
        guard
            let key = IETF.RFC.`8017`.Key(
                modulus: modulus.map(UInt8.init(bitPattern:)),
                exponent: exponent.map(UInt8.init(bitPattern:))
            )
        else {
            throw .init(reason: "'n' and 'e' are not an RSA public key")
        }
        return key
    }

    private func integer(_ member: String) throws(IETF.RFC.`7517`.Error) -> [Byte] {
        let bytes = try IETF.RFC.`7517`.JSON.base64URL(
            IETF.RFC.`7517`.JSON.string(json, member),
            member: member
        )
        guard let first = bytes.first else {
            throw .init(reason: "the member '\(member)' is empty")
        }
        guard first != Byte(bitPattern: 0) || bytes.count == 1 else {
            throw .init(reason: "the member '\(member)' begins with a zero octet")
        }
        return bytes
    }
}
