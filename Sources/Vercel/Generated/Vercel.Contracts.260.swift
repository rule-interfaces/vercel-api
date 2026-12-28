public import Vercel_Calls_1

extension Vercel.Path {
    public struct Aliases: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path {
    public var aliases: Vercel.Path.Aliases { .init(contract: contract) }
}
