public import Vercel_Types

extension Vercel.Path.V1.Security.PageIntegrity.Resources {
    public struct Delete: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security.PageIntegrity.Resources {
    public var delete: Vercel.Path.V1.Security.PageIntegrity.Resources.Delete { .init(contract: contract) }
}
