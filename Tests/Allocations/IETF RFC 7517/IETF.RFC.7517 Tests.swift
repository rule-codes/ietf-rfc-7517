#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_7517
    import Testing

    extension Allocations {
        static let modulus = String(repeating: "_", count: 85) + "w"

        static let text = #"{"kty":"RSA","use":"sig","kid":"a","n":""# + modulus + #"","e":"AQAB"}"#

        static let bytes = Array(text.utf8).map(Byte.init(bitPattern:))

        static let set = Array((#"{"keys":["# + text + "]}").utf8).map(Byte.init(bitPattern:))

        static let object: IETF.RFC.`8259`.Object = [
            "kty": .string("RSA"),
            "use": .string("sig"),
            "kid": .string("a"),
            "n": .string(modulus),
            "e": .string("AQAB"),
        ]

        static let key: IETF.RFC.`7517`.Key? = {
            do { return try IETF.RFC.`7517`.Key(json: object) } catch { return nil }
        }()

        static let members: IETF.RFC.`8259`.Object = ["keys": .array([.object(object)])]

        static let keys: IETF.RFC.`7517`.Key.Set? = {
            do { return try IETF.RFC.`7517`.Key.Set(json: members) } catch { return nil }
        }()

        @Test
        func `Key.init(_:) parses the JSON the key keeps`() {
            // CEILING: the parser of RFC 8259 builds the object and the strings the key keeps.
            Self.record("IETF.RFC.`7517`.Key.init(_:)", expected: 7) {
                do { Benchmark.consume(try IETF.RFC.`7517`.Key(Self.bytes)) } catch {}
            }
        }

        @Test
        func `Key.init(json:) reads the members of the object`() {
            Self.record("IETF.RFC.`7517`.Key.init(json:)", expected: 0) {
                do { Benchmark.consume(try IETF.RFC.`7517`.Key(json: Self.object)) } catch {}
            }
        }

        @Test
        func `Key.bytes writes the JSON of the key`() {
            // CEILING: the encoder of RFC 8259 grows a [UInt8] buffer, which is then copied into the bytes.
            Self.record("IETF.RFC.`7517`.Key.bytes", expected: 6) { Benchmark.consume(Self.key?.bytes) }
        }

        @Test
        func `Key.rsa() decodes the modulus and the exponent`() {
            // CEILING: the RSA key of RFC 8017 takes [UInt8] and computes with big integers.
            Self.record("IETF.RFC.`7517`.Key.rsa()", expected: 185) {
                do { Benchmark.consume(try Self.key?.rsa()) } catch {}
            }
        }

        @Test
        func `Key.subscript(_:) looks up a member`() {
            Self.record("IETF.RFC.`7517`.Key.subscript(_:)", expected: 0) { Benchmark.consume(Self.key?["kid"]) }
        }

        @Test
        func `Key.Set.init(_:) parses the JSON the key set keeps`() {
            // CEILING: the parser of RFC 8259 builds the object and the strings the key set keeps.
            Self.record("IETF.RFC.`7517`.Key.Set.init(_:)", expected: 12) {
                do { Benchmark.consume(try IETF.RFC.`7517`.Key.Set(Self.set)) } catch {}
            }
        }

        @Test
        func `Key.Set.init(json:) reads the keys of the object`() {
            // CEILING: the key set keeps an array of its keys.
            Self.record("IETF.RFC.`7517`.Key.Set.init(json:)", expected: 1) {
                do { Benchmark.consume(try IETF.RFC.`7517`.Key.Set(json: Self.members)) } catch {}
            }
        }

        @Test
        func `Key.Set.bytes writes the JSON of the key set`() {
            // CEILING: the encoder of RFC 8259 grows a [UInt8] buffer, which is then copied into the bytes.
            Self.record("IETF.RFC.`7517`.Key.Set.bytes", expected: 6) { Benchmark.consume(Self.keys?.bytes) }
        }

        @Test
        func `Key.Set.key(identifier:) finds a key`() {
            Self.record("IETF.RFC.`7517`.Key.Set.key(identifier:)", expected: 0) {
                Benchmark.consume(Self.keys?.key(identifier: "a"))
            }
        }
    }
#endif
