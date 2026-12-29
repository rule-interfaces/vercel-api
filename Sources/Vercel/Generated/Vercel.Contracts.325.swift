public import Vercel_Types

extension Vercel.Path {
    public struct AiGateway: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path {
    public var aiGateway: Vercel.Path.AiGateway { .init(contract: contract) }
}
