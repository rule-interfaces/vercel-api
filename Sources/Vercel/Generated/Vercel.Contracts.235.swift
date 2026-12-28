public import Vercel_Calls_1

extension Vercel.Path {
    public struct V10: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path {
    public var v10: Vercel.Path.V10 { .init(contract: contract) }
}
