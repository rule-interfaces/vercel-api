public import Vercel_Calls_1

extension Vercel.Path.V2 {
    public struct Integrations: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2 {
    public var integrations: Vercel.Path.V2.Integrations { .init(contract: contract) }
}
