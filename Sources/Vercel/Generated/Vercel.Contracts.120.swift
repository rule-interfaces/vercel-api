public import Vercel_Types

extension Vercel.Path.V1.Security {
    public struct PageIntegrity: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security {
    public var pageIntegrity: Vercel.Path.V1.Security.PageIntegrity { .init(contract: contract) }
}
