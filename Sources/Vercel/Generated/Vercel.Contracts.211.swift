public import Vercel_Calls_1

extension Vercel.Path {
    public struct V6: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path {
    public var v6: Vercel.Path.V6 { .init(contract: contract) }
}
