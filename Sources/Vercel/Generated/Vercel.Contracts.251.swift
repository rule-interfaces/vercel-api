public import Vercel_Calls_1

extension Vercel.Path {
    public struct Web: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path {
    public var web: Vercel.Path.Web { .init(contract: contract) }
}
