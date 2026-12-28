public import Vercel_Calls_1

extension Vercel.Path {
    public struct V13: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path {
    public var v13: Vercel.Path.V13 { .init(contract: contract) }
}
