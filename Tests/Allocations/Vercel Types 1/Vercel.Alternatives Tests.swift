#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import JSON
    import Testing
    import Vercel_Types_1

    extension Allocations {
        @Test
        func `Alternatives of a value`() {
            let alternatives = Vercel.Alternatives<JSON>(
                read: { json throws(JSON.Error) in json },
                write: { json throws(JSON.Error) in json }
            )
            let bytes = [Byte](utf8: "1")
            Self.record("Vercel.Alternatives.parse(_:)", expected: 1) {
                let span = bytes.span
                var events = JSON.Span.Stream(span)
                do { Benchmark.consume(try alternatives.parse(&events)) } catch {}
            }
        }
    }
#endif
