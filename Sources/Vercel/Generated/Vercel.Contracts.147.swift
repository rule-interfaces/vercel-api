public import Vercel_Calls_1

extension Vercel.Path.V2 {
    public struct Aliases: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2 {
    public var aliases: Vercel.Path.V2.Aliases { .init(contract: contract) }
}
