public import Vercel_Calls_1

extension Vercel.Path {
    public struct V5: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path {
    public var v5: Vercel.Path.V5 { .init(contract: contract) }
}
