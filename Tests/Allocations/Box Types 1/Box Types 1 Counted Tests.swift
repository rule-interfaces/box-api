#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Box_Types_1
    import Byte
    import Form
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Shape of a list joined by commas`() {
            let fields = Box.Joined<Swift.String>.fields
            Self.record("Box.Joined.Fields.shape", expected: 10) {
                Benchmark.consume(fields.shape)
            }
        }

        @Test
        func `Shape of a value written as JSON`() {
            let fields = Box.Encoded<Box.UploadPart>.fields
            Self.record("Box.Encoded.Fields.shape", expected: 1) {
                Benchmark.consume(fields.shape)
            }
        }

        @Test
        func `Writing a value as JSON into a form`() {
            let fields = Box.Encoded<Box.UploadPart>.fields
            let value = Box.Encoded(Box.UploadPart(partId: "1"))
            Self.record("Box.Encoded.Fields.serialize(_:into:)", expected: 4) {
                var node = Form.Node.value("")
                do throws(Form.Error) {
                    try fields.serialize(value, into: &node)
                } catch {}
                Benchmark.consume(node)
            }
        }

        @Test
        func `Reading a choice written in JSON`() {
            let choice = Box.Alternatives<Bool>(read: { _ in true }, write: { _ in JSON.null })
            let bytes: [Byte] = "null".utf8.map(Byte.init(bitPattern:))
            Self.record("Box.Alternatives.parse(_:)", expected: 0) {
                do throws(JSON.Error) {
                    Benchmark.consume(try choice.parse(bytes.span))
                } catch {}
            }
        }
    }
#endif
