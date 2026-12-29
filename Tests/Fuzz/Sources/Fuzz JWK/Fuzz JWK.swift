import Byte
import IETF_RFC_7517

/// Reads a JSON Web Key. A key that was read is written again, and the written bytes read as the same key.
@c(LLVMFuzzerTestOneInput)
public func fuzz(_ data: UnsafePointer<UInt8>?, _ size: Int) -> CInt {
    // SAFETY: libFuzzer gives `size` bytes at `data`, alive for this call.
    let bytes = unsafe [Byte](bitPatterns: UnsafeBufferPointer(start: data, count: size))
    let key: IETF.RFC.`7517`.Key
    do throws(IETF.RFC.`7517`.Error) {
        key = try IETF.RFC.`7517`.Key(bytes)
    } catch {
        return 0
    }

    let written = key.bytes
    do throws(IETF.RFC.`7517`.Error) {
        let again = try IETF.RFC.`7517`.Key(written)
        precondition(again.bytes == written, "a written key is written otherwise when read again")
        precondition(again.type == key.type && again.identifier == key.identifier, "a written key reads otherwise")
    } catch {
        preconditionFailure("a written key is refused: \(error)")
    }
    return 0
}
