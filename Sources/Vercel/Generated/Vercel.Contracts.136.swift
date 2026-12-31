public import Vercel_Calls_1

extension Vercel.Path.V2.Sandboxes.Session {
    public struct Fs: Sendable {
        package let contract: VercelContracts.API
        package let sessionId: String
    }
}

extension Vercel.Path.V2.Sandboxes.Session {
    public var fs: Vercel.Path.V2.Sandboxes.Session.Fs { .init(contract: contract, sessionId: sessionId) }
}
