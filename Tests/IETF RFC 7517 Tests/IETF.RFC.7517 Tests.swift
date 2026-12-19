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

    static func hex(_ text: String) -> [UInt8] {
        let digits = Array(text.utf8)
        return stride(from: 0, to: digits.count, by: 2).map { index in
            UInt8(String(decoding: digits[index..<index + 2], as: UTF8.self), radix: 16) ?? 0
        }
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

    static let der =
        "3082010a0282010100e53eef00d8009a47f030595074d94c8f24c133a856e74cf2e0c6798dad953af64416c485"
        + "1069351226170915765f5bd3ac026e6bfa24a92e753f39eae03ce47d995fecf4f782308efcf09059ee4eced29e"
        + "228332c58087b25e084a351186f725a011b870bec2bc1519583c8e3bb723ea196dce21ec4014c0924bbae1f35f"
        + "3fe6aec6ae5c3ffa78427934559ec8d8d6ee4f8fadd13ceed05de80a5a20f9d4462450660dde3992429c9d035b"
        + "0e33f980bc0bb28a933ea9225b565bdd16ce60b9898eab10cabb1a6c875236d537ddf69e1adad2b2dc77d26e06"
        + "2e265f1e0862209c073ed93b83bf4e48998cf12afa8dc11baaf07f600cdecdbf4680e085cd9670070203010001"

    static let signature =
        "8a7290b275894a7f0bc70620497fad4c335d2837921b6dd33b8db5f7f31b584c90fc0f6d5f061c3ed4710220c5"
        + "ab1a4bc9c8c41566a022aec5249224744c0e5bf2b16181b988711c8f3d4aa59a9780df68affaf1746b1c1307a1"
        + "26daf3d9551619997aefb1b5e84ba31a0ca730b23c7cd9db21bdb8220779cb74156d2e4525096358c08c87dd5b"
        + "dfa2c6488ddf36830ccbd600335f77c9a48987f32c19e16759d9c46818f2bcdd66cd4f1bf2514fa34fcd34d714"
        + "e4546ce5eeba58746336972050a298f7ef62d85f32900b693dff088852836237e89bc450f812fea4a5e618dd98"
        + "e6525d0aee28b61cb27af846e3784c0e90b55a6cf87e334b3054c7b3cd092a"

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
            let rsa = try key.rsa()
            #expect(rsa.bits == 2048)
            #expect(rsa.exponent == Integer(65_537))
        }
        let second = try #require(set.key(identifier: "38826b17-6a30-5f9b-b169-8beb8202f723"))
        #expect(second.chain?.count == 1)
        #expect(second.thumbprint?.count == 20)
    }

    @Test
    func `the RSA key of a JWK verifies a signature its private key made`() throws {
        let key = try IETF.RFC.`7517`.Key(`IETF.RFC.7517 Tests`.bytes(`IETF.RFC.7517 Tests`.key)).rsa()
        let signature = `IETF.RFC.7517 Tests`.hex(`IETF.RFC.7517 Tests`.signature)
        let message = Array("rule.codes".utf8)
        #expect(IETF.RFC.`8017`.RSASSA.PKCS1(.sha256).verify(signature, for: message, key: key))
        #expect(!IETF.RFC.`8017`.RSASSA.PKCS1(.sha256).verify(signature, for: message + [0], key: key))
    }

    @Test
    func `the RSA key of a JWK is the RSAPublicKey OpenSSL writes`() throws {
        let key = try IETF.RFC.`7517`.Key(`IETF.RFC.7517 Tests`.bytes(`IETF.RFC.7517 Tests`.key)).rsa()
        #expect(key.der == `IETF.RFC.7517 Tests`.hex(`IETF.RFC.7517 Tests`.der))
    }

    @Test
    func `a key written and read again is the same key`() throws {
        let key = try IETF.RFC.`7517`.Key(`IETF.RFC.7517 Tests`.bytes(`IETF.RFC.7517 Tests`.key))
        #expect(try IETF.RFC.`7517`.Key(key.bytes) == key)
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

    @Test
    func `an RSA modulus with a leading zero octet is refused`() {
        #expect(throws: IETF.RFC.`7517`.Error.self) {
            try IETF.RFC.`7517`.Key(`IETF.RFC.7517 Tests`.bytes(#"{"kty":"RSA","n":"AAEC","e":"AQAB"}"#)).rsa()
        }
    }

    @Test
    func `a key of another type has no RSA key`() {
        #expect(throws: IETF.RFC.`7517`.Error.self) {
            try IETF.RFC.`7517`.Key(`IETF.RFC.7517 Tests`.bytes(#"{"kty":"EC","crv":"P-256"}"#)).rsa()
        }
    }
}
