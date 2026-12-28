public import Vercel_Calls_1

extension Vercel.Path {
    public struct V11: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path {
    public var v11: Vercel.Path.V11 { .init(contract: contract) }
}
