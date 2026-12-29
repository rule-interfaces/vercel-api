public import Vercel_Types

extension Vercel.Path {
    public struct V12: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path {
    public var v12: Vercel.Path.V12 { .init(contract: contract) }
}
