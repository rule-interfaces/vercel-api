#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing
    import Vercel
    import Vercel_HTTP_Client

    extension Allocations {
        @Test
        func `Client with the token`() throws {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .init(202), headers: [], content: [])
            }
            let origin = try IETF.RFC.`3986`.URI(Vercel.origin())
            Self.record("Vercel.client(token:at:over:)", expected: 11) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Vercel.client(token: "secret", at: origin, over: network))
                } catch {}
            }
            Self.record("Vercel.client(token:over:)", expected: 12) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Vercel.client(token: "secret", over: network))
                } catch {}
            }
        }
    }
#endif
