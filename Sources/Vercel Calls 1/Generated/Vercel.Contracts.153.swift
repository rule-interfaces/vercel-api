public import Vercel_Types

extension Vercel.Path.V1.Security.PageIntegrity.Resources {
    public struct ConnectSrc: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security.PageIntegrity.Resources {
    public var connectSrc: Vercel.Path.V1.Security.PageIntegrity.Resources.ConnectSrc { .init(contract: contract) }
}
