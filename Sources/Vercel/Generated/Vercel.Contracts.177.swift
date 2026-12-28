public import Vercel_Calls_1

extension Vercel.Path {
    public struct V3: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path {
    public var v3: Vercel.Path.V3 { .init(contract: contract) }
}
