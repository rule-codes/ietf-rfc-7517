import IETF_RFC_7517
import Testing

@Suite struct `IETF.RFC.7517.Key Tests` {

    @Test(arguments: [
        Cookbook.ecPublic,
        Cookbook.ecPrivate,
        Cookbook.rsaPublic,
        Cookbook.rsaPrivate,
        Cookbook.macKey,
        Cookbook.encryptionKey,
    ])
    func `a key of the JOSE cookbook is read with every member and read again from its bytes`(
        document: String
    ) throws {
        let bytes = document.utf8.map(Byte.init(bitPattern:))
        let json = try #require(try IETF.RFC.`8259`.Decode.parse(bytes).object)
        let key = try IETF.RFC.`7517`.Key(bytes)
        #expect(key.type == json["kty"]?.string)
        #expect(key.use == json["use"]?.string)
        #expect(key.identifier == json["kid"]?.string)
        #expect(key.algorithm == json["alg"]?.string)
        #expect(key.json == json)
        #expect(try IETF.RFC.`7517`.Key(key.bytes) == key)
    }
}
