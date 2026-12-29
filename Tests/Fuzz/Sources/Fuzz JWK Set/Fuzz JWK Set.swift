import Byte
import IETF_RFC_7517

/// Reads a JSON Web Key set. Each key the set holds is found by its identifier, and reads again from its own bytes.
@c(LLVMFuzzerTestOneInput)
public func fuzz(_ data: UnsafePointer<UInt8>?, _ size: Int) -> CInt {
    // SAFETY: libFuzzer gives `size` bytes at `data`, alive for this call.
    let bytes = unsafe [Byte](bitPatterns: UnsafeBufferPointer(start: data, count: size))
    let set: IETF.RFC.`7517`.Key.Set
    do throws(IETF.RFC.`7517`.Error) {
        set = try IETF.RFC.`7517`.Key.Set(bytes)
    } catch {
        return 0
    }

    // A set of many keys would make the lookups quadratic in the fuzzer, not in the library.
    for key in set.keys.prefix(16) {
        if let identifier = key.identifier {
            precondition(set.key(identifier: identifier)?.identifier == identifier, "a key is not found")
        }
        do throws(IETF.RFC.`7517`.Error) {
            _ = try IETF.RFC.`7517`.Key(key.bytes)
        } catch {
            preconditionFailure("a key of a set is refused when written: \(error)")
        }
    }
    return 0
}
