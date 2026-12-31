public import Vercel_Calls_1

extension Vercel.Path.V3.Sandboxes {
    public struct Sessions: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V3.Sandboxes {
    public var sessions: Vercel.Path.V3.Sandboxes.Sessions { .init(contract: contract) }
}
