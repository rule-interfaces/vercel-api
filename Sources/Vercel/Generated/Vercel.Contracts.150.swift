public import Vercel_Calls_1

extension Vercel.Path.V2 {
    public struct VercelCi: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2 {
    public var vercelCi: Vercel.Path.V2.VercelCi { .init(contract: contract) }
}
