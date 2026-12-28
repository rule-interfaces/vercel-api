public import Vercel_Calls_1

extension Vercel.Path {
    public struct V9: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path {
    public var v9: Vercel.Path.V9 { .init(contract: contract) }
}
