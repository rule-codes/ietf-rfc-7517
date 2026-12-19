import ASCII
import Byte
import IETF_RFC
import IETF_RFC_4648
import IETF_RFC_8259

extension IETF.RFC.`7517` {

    enum JSON {}
}

extension IETF.RFC.`7517`.JSON {

    static func object(_ bytes: [Byte], part: String) throws(IETF.RFC.`7517`.Error) -> IETF.RFC.`8259`.Object {
        let value: IETF.RFC.`8259`.Value
        do throws(IETF.RFC.`8259`.Error) {
            value = try IETF.RFC.`8259`.Decode.parse(bytes)
        } catch {
            throw .init(reason: "the \(part) is not JSON: \(error)")
        }
        guard let object = value.object else {
            throw .init(reason: "the \(part) is not a JSON object")
        }
        return object
    }

    static func bytes(_ object: IETF.RFC.`8259`.Object) -> [Byte] {
        IETF.RFC.`8259`.Encode.encode(.object(object)).map(Byte.init(bitPattern:))
    }

    static func string(_ object: IETF.RFC.`8259`.Object, _ key: String) throws(IETF.RFC.`7517`.Error) -> String {
        guard let value = object[key] else {
            throw .init(reason: "the member '\(key)' is missing")
        }
        guard let string = value.string else {
            throw .init(reason: "the member '\(key)' is not a string")
        }
        return string
    }

    static func optionalString(
        _ object: IETF.RFC.`8259`.Object,
        _ key: String
    ) throws(IETF.RFC.`7517`.Error) -> String? {
        guard object[key] != nil else { return nil }
        return try string(object, key)
    }

    static func strings(
        _ object: IETF.RFC.`8259`.Object,
        _ key: String
    ) throws(IETF.RFC.`7517`.Error) -> [String]? {
        guard let value = object[key] else { return nil }
        guard let array = value.array else {
            throw .init(reason: "the member '\(key)' is not an array")
        }
        var strings: [String] = []
        for element in array {
            guard let string = element.string else {
                throw .init(reason: "the member '\(key)' holds a value that is not a string")
            }
            strings.append(string)
        }
        return strings
    }

    static func base64URL(_ text: String, member: String) throws(IETF.RFC.`7517`.Error) -> [Byte] {
        guard let bytes = IETF.RFC.`4648`.Base64.URL.decode(text, strictness: .strict),
            String(ascii: IETF.RFC.`4648`.Base64.URL.encode(bytes, padding: .omitted)) == text
        else {
            throw .init(reason: "the member '\(member)' is not unpadded Base64URL")
        }
        return bytes
    }

    static func base64(_ text: String, member: String) throws(IETF.RFC.`7517`.Error) -> [Byte] {
        guard let bytes = IETF.RFC.`4648`.Base64.decode(text, strictness: .strict),
            String(ascii: IETF.RFC.`4648`.Base64.encode(bytes, padding: .included)) == text
        else {
            throw .init(reason: "the member '\(member)' holds a value that is not padded Base64")
        }
        return bytes
    }
}
