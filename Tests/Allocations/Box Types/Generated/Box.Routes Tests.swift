#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Box_Types
    import Byte
    import Form
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("Box.Encoded.Fields.shape", expected: 1) { Benchmark.consume(Box.Encoded<Swift.Int64>.fields.shape) }
            do {
                var node = Form.Node.empty
                Self.record("Box.Encoded.Fields.serialize(_:into:)", expected: 1) { do { Benchmark.consume(try Box.Encoded<Swift.Int64>.fields.serialize(Box.Encoded(1), into: &node)) } catch {} }
            }
            do {
                let bytes = [Byte](utf8: "1")
                let coder = Box.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                Self.record("Box.Alternatives.parse(_:)", expected: 0) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Box.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                let value = Swift.Int64(1)
                var buffer = Box.Alternatives<Swift.Int64>.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Box.Alternatives.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
            Self.record("Box.Joined.Fields.shape", expected: 2) { Benchmark.consume(Box.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Box.Joined.Fields.shape(in:)", expected: 2) { Benchmark.consume(Box.Joined<Swift.Int64>.fields.shape(in: &trail)) }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Box.Joined.Fields.parse(_:)", expected: 3) { do { Benchmark.consume(try Box.Joined<Swift.Int64>.fields.parse(&node)) } catch {} }
            }
            do {
                var node = Form.Node.empty
                let joined: Box.Joined<Swift.Int64> = [1, 2]
                Self.record("Box.Joined.Fields.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try Box.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {} }
            }
        }
    }
#endif
