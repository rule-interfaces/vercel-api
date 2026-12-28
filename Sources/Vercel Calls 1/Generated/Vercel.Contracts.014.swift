public import Vercel_Types

extension Vercel.Path.V1 {
    public struct AiGateway: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var aiGateway: Vercel.Path.V1.AiGateway { .init(contract: contract) }
}
