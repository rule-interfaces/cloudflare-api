#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Cloudflare_Types_1
    import Form
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("Cloudflare.Encoded.Fields.shape", expected: 1) { Benchmark.consume(Cloudflare.Encoded<Swift.Int64>.fields.shape) }
            do {
                var node = Form.Node.empty
                Self.record("Cloudflare.Encoded.Fields.serialize(_:into:)", expected: 1) {
                    do { Benchmark.consume(try Cloudflare.Encoded<Swift.Int64>.fields.serialize(Cloudflare.Encoded(1), into: &node)) } catch {}
                }
            }
            Self.record("Cloudflare.Change.Fields.shape", expected: 2) { Benchmark.consume(Cloudflare.Change<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Cloudflare.Change.Fields.shape(in:)", expected: 2) { Benchmark.consume(Cloudflare.Change<Swift.Int64>.fields.shape(in: &trail)) }
            }
            do {
                let bytes = [Byte](utf8: "1")
                let coder = Cloudflare.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                Self.record("Cloudflare.Alternatives.parse(_:)", expected: 0) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Cloudflare.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                let value = Swift.Int64(1)
                var buffer = Cloudflare.Alternatives<Swift.Int64>.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Cloudflare.Alternatives.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
            Self.record("Cloudflare.Indirect.init(_:)", expected: 1) { Benchmark.consume(Cloudflare.Indirect<Swift.Int64>(1)) }
            do {
                let bytes = [Byte](utf8: "1")
                Self.record("Cloudflare.Indirect.Codec.parse(_:)", expected: 1) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try Cloudflare.Indirect<Swift.Int64>.coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Cloudflare.Indirect<Swift.Int64>.coder
                let value = Cloudflare.Indirect<Swift.Int64>(1)
                var buffer = Cloudflare.Indirect<Swift.Int64>.Codec.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Cloudflare.Indirect.Codec.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
            Self.record("Cloudflare.Joined.Fields.shape", expected: 2) { Benchmark.consume(Cloudflare.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Cloudflare.Joined.Fields.shape(in:)", expected: 2) { Benchmark.consume(Cloudflare.Joined<Swift.Int64>.fields.shape(in: &trail)) }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Cloudflare.Joined.Fields.parse(_:)", expected: 3) { do { Benchmark.consume(try Cloudflare.Joined<Swift.Int64>.fields.parse(&node)) } catch {} }
            }
            do {
                var node = Form.Node.empty
                let joined: Cloudflare.Joined<Swift.Int64> = [1, 2]
                Self.record("Cloudflare.Joined.Fields.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try Cloudflare.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {} }
            }
        }
    }
#endif
