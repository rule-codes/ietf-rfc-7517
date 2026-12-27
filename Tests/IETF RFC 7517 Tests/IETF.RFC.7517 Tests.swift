import IETF_RFC_7517
import Testing

enum `IETF.RFC.7517 Tests` {}

extension `IETF.RFC.7517 Tests` {
    @Suite struct Unit {}
    @Suite struct `Edge Case` {}
}

extension `IETF.RFC.7517 Tests` {

    static func bytes(_ text: String) -> [Byte] {
        Array(text.utf8).map(Byte.init(bitPattern:))
    }

    static let github =
        #"{"keys":[{"kty":"RSA","alg":"RS256","use":"sig","kid":"cc413527-173f-5a05-976e-9c52b1d7b43"#
        + #"1","n":"w4M936N3ZxNaEblcUoBm-xu0-V9JxNx5S7TmF0M3SBK-2bmDyAeDdeIOTcIVZHG-ZX9N9W0u1yWafgWewH"#
        + #"rsz66BkxXq3bscvQUTAw7W3s6TEeYY7o9shPkFfOiU3x_KYgOo06SpiFdymwJflRs9cnbaU88i5fZJmUepUHVllP2t"#
        + #"pPWTi-7UA3AdP3cdcCs5bnFfTRKzH2W0xqKsY_jIG95aQJRBDpbiesefjuyxcQnOv88j9tCKWzHpJzRKYjAUM6OPgN"#
        + #"4HYnaSWrPJj1v41eEkFM1kORuj-GSH2qMVD02VklcqaerhQHIqM-RjeHsN7G05YtwYzomE5G-fZuwgvQ","e":"AQA"#
        + #"B"},{"kty":"RSA","alg":"RS256","use":"sig","kid":"38826b17-6a30-5f9b-b169-8beb8202f723","n"#
        + #"":"5Manmy-zwsk3wEftXNdKFZec4rSWENW4jTGevlvAcU9z3bgLBogQVvqYLtu9baVm2B3rfe5onadobq8po5UakJ0"#
        + #"YsTiiEfXWdST7YI2Sdkvv-hOYMcZKYZ4dFvuSO1vQ2DgEkw_OZNiYI1S518MWEcNxnPU5u67zkawAGsLlmXNbOylgV"#
        + #"fBRJrG8gj6scr-sBs4LaCa3kg5IuaCHe1pB-nSYHovGV_z0egE83C098FfwO1dNZBWeo4Obhb5Z-ZYFLJcZfngMY0z"#
        + #"JnCVNmpHQWOgxfGikh3cwi4MYrFrbB4NTlxbrQ3bL-rGKR5X318veyDlo8Dyz2KWMobT4wB9U1Q","e":"AQAB","x"#
        + #"5c":["MIIDKzCCAhOgAwIBAgIUDnwm6eRIqGFA3o/P1oBrChvx/nowDQYJKoZIhvcNAQELBQAwJTEjMCEGA1UEAwwa"#
        + #"YWN0aW9ucy5zZWxmLXNpZ25lZC5naXRodWIwHhcNMjQwMTIzMTUyNTM2WhcNMzQwMTIwMTUyNTM2WjAlMSMwIQYDVQ"#
        + #"QDDBphY3Rpb25zLnNlbGYtc2lnbmVkLmdpdGh1YjCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoCggEBAOTGp5sv"#
        + #"s8LJN8BH7VzXShWXnOK0lhDVuI0xnr5bwHFPc924CwaIEFb6mC7bvW2lZtgd633uaJ2naG6vKaOVGpCdGLE4ohH11n"#
        + #"Uk+2CNknZL7/oTmDHGSmGeHRb7kjtb0Ng4BJMPzmTYmCNUudfDFhHDcZz1Obuu85GsABrC5ZlzWzspYFXwUSaxvII+"#
        + #"rHK/rAbOC2gmt5IOSLmgh3taQfp0mB6Lxlf89HoBPNwtPfBX8DtXTWQVnqODm4W+WfmWBSyXGX54DGNMyZwlTZqR0F"#
        + #"joMXxopId3MIuDGKxa2weDU5cW60N2y/qxikeV99fL3sg5aPA8s9iljKG0+MAfVNUCAwEAAaNTMFEwHQYDVR0OBBYE"#
        + #"FIPALo5VanJ6E1B9eLQgGO+uGV65MB8GA1UdIwQYMBaAFIPALo5VanJ6E1B9eLQgGO+uGV65MA8GA1UdEwEB/wQFMA"#
        + #"MBAf8wDQYJKoZIhvcNAQELBQADggEBAGS0hZE+DqKIRi49Z2KDOMOaSZnAYgqq6ws9HJHT09MXWlMHB8E/apvy2ZuF"#
        + #"rcSu14ZLweJid+PrrooXEXEO6azEakzCjeUb9G1QwlzP4CkTcMGCw1Snh3jWZIuKaw21f7mp2rQ+YNltgHVDKY2s8A"#
        + #"D273E8musEsWxJl80/MNvMie8Hfh4n4/Xl2r6t1YPmUJMoXAXdTBb0hkPy1fUu3r2T+1oi7Rw6kuVDfAZjaHupNHzJ"#
        + #"eDOg2KxUoK/GF2/M2qpVrd19Pv/JXNkQXRE4DFbErMmA7tXpp1tkXJRPhFui/Pv5H9cPgObEf9x6W4KnCXzT3ReeeR"#
        + #"DKF8SqGTPELsc="],"x5t":"ykNaY4qM_ta4k2TgZOCEYLkcYlA"},{"kty":"RSA","alg":"RS256","use":"si"#
        + #"g","kid":"38E9B30B3A023A1B72309921A69A42FCC496C42C","n":"tEq2Fp9HcdT5MwMsB_UTm8j_woJJLi3sA"#
        + #"-y0RX2tioTm581seyfvOH6lJ5JmHVtS-_fb8B2tRT1pznHQSNq14PsJdu9bp5egbWmIz-5RvhqoM-oKem_MJENCNFu"#
        + #"qXijRLT47FRdfH3inqde1vJlA_JJHCqYMKIpHH7kqNFYcCpwr0vk80Hc2rTyL0uBXI7NqBZbtUgNoyucWO5O7QQrPN"#
        + #"Omlr-GI8aFckFRfobCaCOiH9qW02FtkV74fwBGVCNhNf3a1CK81-O8xEGimvVydI_pQA5B8QqVuQjY_ntOu555Hdir"#
        + #"A0hKkY6fsE9eZCMFmWDHZ2kSWLjhabxWxIzSzXQ","e":"AQAB","x5c":["MIIDrDCCApSgAwIBAgIQbuIOJTcGQ4"#
        + #"GOQs29F1/uLzANBgkqhkiG9w0BAQsFADA2MTQwMgYDVQQDEyt2c3RzLXZzdHNnaHJ0LWdoLXZzby1vYXV0aC52aXN1"#
        + #"YWxzdHVkaW8uY29tMB4XDTI1MDkxMTE5MzcxOFoXDTI3MDkxMTE5NDcxOFowNjE0MDIGA1UEAxMrdnN0cy12c3RzZ2"#
        + #"hydC1naC12c28tb2F1dGgudmlzdWFsc3R1ZGlvLmNvbTCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoCggEBALRK"#
        + #"thafR3HU+TMDLAf1E5vI/8KCSS4t7APstEV9rYqE5ufNbHsn7zh+pSeSZh1bUvv32/AdrUU9ac5x0EjateD7CXbvW6"#
        + #"eXoG1piM/uUb4aqDPqCnpvzCRDQjRbql4o0S0+OxUXXx94p6nXtbyZQPySRwqmDCiKRx+5KjRWHAqcK9L5PNB3Nq08"#
        + #"i9LgVyOzagWW7VIDaMrnFjuTu0EKzzTppa/hiPGhXJBUX6Gwmgjoh/altNhbZFe+H8ARlQjYTX92tQivNfjvMRBopr"#
        + #"1cnSP6UAOQfEKlbkI2P57TrueeR3YqwNISpGOn7BPXmQjBZlgx2dpEli44Wm8VsSM0s10CAwEAAaOBtTCBsjAOBgNV"#
        + #"HQ8BAf8EBAMCBaAwCQYDVR0TBAIwADAdBgNVHSUEFjAUBggrBgEFBQcDAQYIKwYBBQUHAwIwNgYDVR0RBC8wLYIrdn"#
        + #"N0cy12c3RzZ2hydC1naC12c28tb2F1dGgudmlzdWFsc3R1ZGlvLmNvbTAfBgNVHSMEGDAWgBQLxdObdnfWzaBcxau8"#
        + #"7tdSUtEuQjAdBgNVHQ4EFgQUC8XTm3Z31s2gXMWrvO7XUlLRLkIwDQYJKoZIhvcNAQELBQADggEBAD2Eo703wXQgB2"#
        + #"vJn/RwTTcHGkeMkYXm0mWCxOSh4iCKVvqypBJrmLzRkMMJN0/10qIGciYWUl6EkL7yj48tpXXH01Ep0ONDdo9UYmKG"#
        + #"p81Z4j3u3FBJTVQSdj2tnPOPZlYWaBkerIkcIeyWBRKvne1UBaobbk84epfBmUfAMFmyJEk+x+q7cqmsbjDtdrmhiW"#
        + #"aInqCijpS2dW2MitJ5F7tBBS26SMTqLQteA2IOwIW1BMlYIPuSO3dKn/rYVS8RjL+x+MxP98vla5sichoEZwVWnXiX"#
        + #"gFZ4n/asGqc+Da9q6ILLtInvgI5bi7kjJJ2ARTRC5/a+J/v3EL+t8SdnOO8="],"x5t":"OOmzCzoCOhtyMJkhpppC"#
        + #"_MSWxCw"},{"kty":"RSA","alg":"RS256","use":"sig","kid":"4F3E9AD8C9A6F5EB3173006F4FA630E28F"#
        + #"43DCE9","n":"tGevqhkBGn8NB0dKxs8Ddxhn-xZPm55svcSlkJZEOwDOXDLl_0-iVOVKNJfcHHLHvMqa6zh2DDcpA"#
        + #"WZi2FpeBAJupsrymqwzllxOODWKWoVIoaIjOO7h1JLiF9Knwuq-o6BPtKdwOT-bOrXRzChMtQsc5C1Auex-D0Z6loO"#
        + #"bBuK1Lkm0RK9ISQsLqBEwq8g0OOupI_shU1r2rT2G0nkZ0CvxVlQeUGShFi8Mdys2s5LPqBwjC4LKwjk8moWQV32KE"#
        + #"ccbTPKxnG_539DxRglHJgHPHisSVGsfZIUXi2chtXdQHZPdVve8ZRmknCykZtkJ6K87llSUXi7oyzhCIZdiUQ","e""#
        + #":"AQAB","x5c":["MIIDrDCCApSgAwIBAgIQPQS35v3ITW6fNLO8GX5QBjANBgkqhkiG9w0BAQsFADA2MTQwMgYDVQ"#
        + #"QDEyt2c3RzLXZzdHNnaHJ0LWdoLXZzby1vYXV0aC52aXN1YWxzdHVkaW8uY29tMB4XDTI1MDgwNjE0MTEzMloXDTI3"#
        + #"MDgwNjE0MjEzMlowNjE0MDIGA1UEAxMrdnN0cy12c3RzZ2hydC1naC12c28tb2F1dGgudmlzdWFsc3R1ZGlvLmNvbT"#
        + #"CCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoCggEBALRnr6oZARp/DQdHSsbPA3cYZ/sWT5uebL3EpZCWRDsAzlwy"#
        + #"5f9PolTlSjSX3Bxyx7zKmus4dgw3KQFmYthaXgQCbqbK8pqsM5ZcTjg1ilqFSKGiIzju4dSS4hfSp8LqvqOgT7SncD"#
        + #"k/mzq10cwoTLULHOQtQLnsfg9GepaDmwbitS5JtESvSEkLC6gRMKvINDjrqSP7IVNa9q09htJ5GdAr8VZUHlBkoRYv"#
        + #"DHcrNrOSz6gcIwuCysI5PJqFkFd9ihHHG0zysZxv+d/Q8UYJRyYBzx4rElRrH2SFF4tnIbV3UB2T3Vb3vGUZpJwspG"#
        + #"bZCeivO5ZUlF4u6Ms4QiGXYlECAwEAAaOBtTCBsjAOBgNVHQ8BAf8EBAMCBaAwCQYDVR0TBAIwADAdBgNVHSUEFjAU"#
        + #"BggrBgEFBQcDAQYIKwYBBQUHAwIwNgYDVR0RBC8wLYIrdnN0cy12c3RzZ2hydC1naC12c28tb2F1dGgudmlzdWFsc3"#
        + #"R1ZGlvLmNvbTAfBgNVHSMEGDAWgBRKoYOga736JYE15vT7b4gWjC1hwTAdBgNVHQ4EFgQUSqGDoGu9+iWBNeb0+2+I"#
        + #"FowtYcEwDQYJKoZIhvcNAQELBQADggEBAJVZIPtoZUlvqgu+Pl0nj8WopA8iuy1m7JRg5fg+bOIGFhXFR8+mH8prpe"#
        + #"odjUQ40q2Hq6IwnVir+G56zVwAPf2HHksqdp8be9qjkTjD0mJorPCt/lumrKoNGOVmYffYuIyr73hwsl8fN6sGjAyX"#
        + #"LFBkozE4s5ssbeodFxiYE1A61SXnzldC00M7qWleMWjTUBixiZ+R/eroddkLNBGDv9ewDrTQv1ipNec89+Wi7Wb6SA"#
        + #"XNxBADiC5kVlFylBgHo3oZNg3KFzZS01REyc4zdH7v1wfZzilLluI6ygTyYRYpJCsKrX5D9JW196f2PCzcs+VXMfne"#
        + #"RDnvyfjep7Y1Pi8="],"x5t":"Tz6a2Mmm9esxcwBvT6Yw4o9D3Ok"}]}"#

    static let modulus =
        "5T7vANgAmkfwMFlQdNlMjyTBM6hW50zy4MZ5ja2VOvZEFsSFEGk1EiYXCRV2X1vTrAJua_okqS51Pznq4DzkfZlf7P"
        + "T3gjCO_PCQWe5OztKeIoMyxYCHsl4ISjURhvcloBG4cL7CvBUZWDyOO7cj6hltziHsQBTAkku64fNfP-auxq5cP_p4"
        + "Qnk0VZ7I2NbuT4-t0Tzu0F3oClog-dRGJFBmDd45kkKcnQNbDjP5gLwLsoqTPqkiW1Zb3RbOYLmJjqsQyrsabIdSNt"
        + "U33faeGtrSstx30m4GLiZfHghiIJwHPtk7g79OSJmM8Sr6jcEbqvB_YAzezb9GgOCFzZZwBw"

    static var key: String {
        #"{"kty":"RSA","use":"sig","alg":"RS256","kid":"test","n":""# + modulus + #"","e":"AQAB"}"#
    }
}

extension `IETF.RFC.7517 Tests`.Unit {

    @Test
    func `GitHub's published key set reads as four RSA signing keys`() throws {
        let set = try IETF.RFC.`7517`.Key.Set(`IETF.RFC.7517 Tests`.bytes(`IETF.RFC.7517 Tests`.github))
        #expect(set.keys.count == 4)
        for key in set.keys {
            #expect(key.type == "RSA")
            #expect(key.use == "sig")
            #expect(key.algorithm == "RS256")
            #expect(key.identifier != nil)
        }
        let second = try #require(set.key(identifier: "38826b17-6a30-5f9b-b169-8beb8202f723"))
        #expect(second.chain?.count == 1)
        #expect(second.thumbprint?.count == 20)
    }

    @Test
    func `a key written and read again is the same key`() throws {
        let key = try IETF.RFC.`7517`.Key(`IETF.RFC.7517 Tests`.bytes(`IETF.RFC.7517 Tests`.key))
        #expect(try IETF.RFC.`7517`.Key(key.bytes) == key)
    }

    @Test
    func `a key gives every member it holds`() throws {
        let sha1 = String(repeating: "A", count: 27)
        let sha256 = String(repeating: "A", count: 43)
        let text =
            #"{"kty":"oct","use":"enc","key_ops":["wrapKey","deriveBits"],"alg":"A128KW","kid":"k","x5u":"https://example.com/k","x5c":["AQID","BA=="],"x5t":""#
            + sha1 + #"","x5t#S256":""# + sha256 + #""}"#
        let key = try IETF.RFC.`7517`.Key(`IETF.RFC.7517 Tests`.bytes(text))
        #expect(key.type == "oct")
        #expect(key.use == "enc")
        #expect(key.operations == ["wrapKey", "deriveBits"])
        #expect(key.algorithm == "A128KW")
        #expect(key.identifier == "k")
        #expect(key.url.map { "\($0)" } == "https://example.com/k")
        #expect(key.chain == [[1, 2, 3], [4]].map { $0.map(Byte.init(bitPattern:)) })
        #expect(key.thumbprint == Array(repeating: Byte(bitPattern: 0), count: 20))
        #expect(key.thumbprintSHA256 == Array(repeating: Byte(bitPattern: 0), count: 32))
        #expect(key.bytes == `IETF.RFC.7517 Tests`.bytes(text))
    }

    @Test
    func `a key without the optional members gives none of them`() throws {
        let key = try IETF.RFC.`7517`.Key(`IETF.RFC.7517 Tests`.bytes(#"{"kty":"oct"}"#))
        #expect(key.use == nil)
        #expect(key.operations == nil)
        #expect(key.algorithm == nil)
        #expect(key.identifier == nil)
        #expect(key.url == nil)
        #expect(key.chain == nil)
        #expect(key.thumbprint == nil)
        #expect(key.thumbprintSHA256 == nil)
    }

    @Test
    func `a key set finds a key by its identifier`() throws {
        let set = try IETF.RFC.`7517`.Key.Set(
            `IETF.RFC.7517 Tests`.bytes(#"{"keys":[{"kty":"oct"},{"kty":"oct","kid":"a"},{"kty":"RSA","kid":"b"}]}"#)
        )
        #expect(set.key(identifier: "b")?.type == "RSA")
        #expect(set.key(identifier: "c") == nil)
    }
}

extension `IETF.RFC.7517 Tests`.`Edge Case` {

    @Test
    func `a key without kty is refused`() {
        #expect(throws: IETF.RFC.`7517`.Error.self) {
            try IETF.RFC.`7517`.Key(`IETF.RFC.7517 Tests`.bytes(#"{"kid":"a","n":"AQAB","e":"AQAB"}"#))
        }
    }

    @Test
    func `key_ops with an operation twice is refused`() {
        #expect(throws: IETF.RFC.`7517`.Error.self) {
            try IETF.RFC.`7517`.Key(`IETF.RFC.7517 Tests`.bytes(#"{"kty":"oct","key_ops":["sign","sign"]}"#))
        }
    }

    @Test
    func `key_ops that disagree with use are refused`() {
        #expect(throws: IETF.RFC.`7517`.Error.self) {
            try IETF.RFC.`7517`.Key(`IETF.RFC.7517 Tests`.bytes(#"{"kty":"oct","use":"sig","key_ops":["encrypt"]}"#))
        }
        #expect(throws: Never.self) {
            try IETF.RFC.`7517`.Key(`IETF.RFC.7517 Tests`.bytes(#"{"kty":"oct","use":"sig","key_ops":["sign","verify"]}"#))
        }
    }

    @Test
    func `an x5c member that is not padded Base64 is refused`() {
        #expect(throws: IETF.RFC.`7517`.Error.self) {
            try IETF.RFC.`7517`.Key(`IETF.RFC.7517 Tests`.bytes(#"{"kty":"RSA","x5c":["MII-_w"]}"#))
        }
    }

    @Test
    func `an x5t member of the wrong length is refused`() {
        #expect(throws: IETF.RFC.`7517`.Error.self) {
            try IETF.RFC.`7517`.Key(`IETF.RFC.7517 Tests`.bytes(#"{"kty":"RSA","x5t":"AQAB"}"#))
        }
    }

    @Test
    func `a key set without keys is refused`() {
        #expect(throws: IETF.RFC.`7517`.Error.self) {
            try IETF.RFC.`7517`.Key.Set(`IETF.RFC.7517 Tests`.bytes(#"{"other":[]}"#))
        }
    }

    @Test
    func `a key set ignores members that are not keys`() throws {
        let set = try IETF.RFC.`7517`.Key.Set(`IETF.RFC.7517 Tests`.bytes(#"{"keys":[{"kty":"oct"},{"kid":"x"},3]}"#))
        #expect(set.keys.count == 1)
    }

    @Test(arguments: [
        (#"{"kid":"a"}"#, "the member 'kty' is missing"),
        (#"{"kty":1}"#, "the member 'kty' is not a string"),
        (#"{"kty":""}"#, "the member 'kty' is empty"),
        (#"{"kty":"oct","use":1}"#, "the member 'use' is not a string"),
        (#"{"kty":"oct","key_ops":"sign"}"#, "the member 'key_ops' is not an array"),
        (#"{"kty":"oct","key_ops":[1]}"#, "the member 'key_ops' holds a value that is not a string"),
        (#"{"kty":"oct","key_ops":["a","sign","sign"]}"#, "the member 'key_ops' holds 'sign' twice"),
        (#"{"kty":"oct","use":"enc","key_ops":["encrypt","sign"]}"#, "the operation 'sign' does not agree with the use 'enc'"),
        (#"{"kty":"oct","x5u":"http://a b"}"#, "the member 'x5u' is not a URI"),
        (#"{"kty":"RSA","x5c":"AQID"}"#, "the member 'x5c' is not an array"),
        (#"{"kty":"RSA","x5c":[]}"#, "the member 'x5c' is empty"),
        (#"{"kty":"RSA","x5c":[1]}"#, "the member 'x5c' holds a value that is not a string"),
        (#"{"kty":"RSA","x5c":["MII-_w"]}"#, "the member 'x5c' holds a value that is not padded Base64"),
        (#"{"kty":"RSA","x5t":"AQAB"}"#, "the member 'x5t' has 3 bytes, not 20"),
        (#"{"kty":"RSA","x5t#S256":"AQAB"}"#, "the member 'x5t#S256' has 3 bytes, not 32"),
        (#"{"kty":"RSA","x5t":"AQ=="}"#, "the member 'x5t' is not unpadded Base64URL"),
        (#"{"kty":"RSA","x5t":"+/"}"#, "the member 'x5t' is not unpadded Base64URL"),
        ("[]", "the key is not a JSON object"),
    ])
    func `a key that breaks the format says where`(text: String, reason: String) {
        let error = #expect(throws: IETF.RFC.`7517`.Error.self) { try IETF.RFC.`7517`.Key(`IETF.RFC.7517 Tests`.bytes(text)) }
        #expect(error?.description == reason)
    }

    @Test(arguments: [
        ("{}", "the member 'keys' is missing"),
        (#"{"keys":{}}"#, "the member 'keys' is not an array"),
        ("1", "the key set is not a JSON object"),
    ])
    func `a key set that breaks the format says where`(text: String, reason: String) {
        let error = #expect(throws: IETF.RFC.`7517`.Error.self) { try IETF.RFC.`7517`.Key.Set(`IETF.RFC.7517 Tests`.bytes(text)) }
        #expect(error?.description == reason)
    }

    @Test
    func `a text that is not JSON is refused`() {
        let error = #expect(throws: IETF.RFC.`7517`.Error.self) { try IETF.RFC.`7517`.Key(`IETF.RFC.7517 Tests`.bytes("{")) }
        #expect(error?.reason.hasPrefix("the key is not JSON: ") == true)
    }

    @Test
    func `a use of its own agrees with every operation`() throws {
        let key = try IETF.RFC.`7517`.Key(`IETF.RFC.7517 Tests`.bytes(#"{"kty":"oct","use":"own","key_ops":["encrypt","sign"]}"#))
        #expect(key.operations == ["encrypt", "sign"])
    }
}
