public import Vercel_Calls_1

extension Vercel.Path {
    public struct V4: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path {
    public var v4: Vercel.Path.V4 { .init(contract: contract) }
}
