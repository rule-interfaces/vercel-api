public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Projects: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var projects: Vercel.Path.V1.Projects { .init(contract: contract) }
}
