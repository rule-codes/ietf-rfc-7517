public import Byte

/// The bytes libFuzzer gives a target.
public func input(_ data: UnsafePointer<UInt8>?, _ size: Int) -> [Byte] {
    var bytes: [Byte] = []
    bytes.reserveCapacity(size)
    for index in 0..<size {
        // SAFETY: libFuzzer gives `size` bytes at `data`, alive for this call.
        if let byte = unsafe data?[index] { bytes.append(Byte(bitPattern: byte)) }
    }
    return bytes
}
