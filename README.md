# ietf-rfc-7517

Use this package when you read or write a JSON Web Key (JWK) or a JSON Web Key Set (RFC 7517), such as the key set an OpenID provider publishes, and need the RSA public key in it to verify a signature. `IETF.RFC.`7517`.Key` reads a JWK from its JSON text with `init(_:)` or from a parsed object with `init(json:)`, and gives its common members: `type` (`kty`), `use`, `operations` (`key_ops`), `algorithm` (`alg`), `identifier` (`kid`), `url` (`x5u`), `chain` (`x5c`, the DER certificates) and the thumbprints `x5t` and `x5t#S256`. The members of its key type stay in `json` and the subscript. `IETF.RFC.`7517`.Key.Set` reads a JWK Set and finds a key with `key(identifier:)`. `rsa()` gives the RSA public key of an `RSA` key (the members `n` and `e`) as an `IETF.RFC.`8017`.Key`, which verifies an RS256 signature with `IETF.RFC.`8017`.RSASSA.PKCS1(.sha256).verify(_:for:key:)`; its `der` is the RSAPublicKey that `Signature.RSA.Key(der:)` of rule-codes/signature takes. Failures throw `IETF.RFC.`7517`.Error`. The package fetches nothing and checks no certificate. The JSON is ietf-rfc-8259.

Class: standard.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-7517", branch: "main")`
- `.product(name: "IETF RFC 7517", package: "ietf-rfc-7517")`

## Products

- `IETF RFC 7517` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_7517

- `IETF.RFC.7517` (enum)
- `IETF.RFC.7517.Error` (struct)
- `IETF.RFC.7517.Key` (struct)
- `IETF.RFC.7517.Key.Set` (struct)

## Laws

- A key is a JSON object with a non-empty string `kty` (section 4.1). `use`, `alg`, `kid` and `x5u` are strings when present (sections 4.2, 4.4, 4.5, 4.6). Other members are kept as they are.
- `key_ops` is an array of strings that holds no value twice (section 4.3). When both `use` and `key_ops` are present, `sig` allows only `sign` and `verify`, and `enc` only `encrypt`, `decrypt`, `wrapKey`, `unwrapKey`, `deriveKey` and `deriveBits` (section 4.3); other uses are not checked.
- `x5c` is a non-empty array of padded Base64 (not Base64URL) strings (section 4.7).
- `x5t` is unpadded Base64URL of 20 bytes, `x5t#S256` of 32 bytes (sections 4.8, 4.9).
- A key set is a JSON object whose `keys` is an array. A member of `keys` that is not a valid key is left out (section 5); the set's other members are kept.
- `rsa()` needs `kty` `RSA` and the members `n` and `e` as unpadded Base64URL with no leading zero octet (RFC 7518, section 6.3.1), which must form a valid RSA public key.
- A key or key set written with `bytes` and read again is the same value.
