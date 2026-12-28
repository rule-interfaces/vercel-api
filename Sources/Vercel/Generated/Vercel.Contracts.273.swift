public import Vercel_Calls_1

extension Vercel.Path {
    public struct Alias: Sendable {
        package let contract: VercelContracts.API
        package let id: String
    }
}

extension Vercel.Path {
    public func alias(_ id: String) -> Vercel.Path.Alias { .init(contract: contract, id: id) }
}
