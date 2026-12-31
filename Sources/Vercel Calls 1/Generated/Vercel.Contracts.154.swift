public import Vercel_Types

extension Vercel.Path.V1.Security.PageIntegrity.Resources {
    public struct ScriptSrc: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security.PageIntegrity.Resources {
    public var scriptSrc: Vercel.Path.V1.Security.PageIntegrity.Resources.ScriptSrc { .init(contract: contract) }
}
