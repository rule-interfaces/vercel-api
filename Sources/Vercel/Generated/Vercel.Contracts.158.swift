public import Vercel_Calls_1

extension Vercel.Path.V2 {
    public struct Project: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V2 {
    public func project(_ idOrName: String) -> Vercel.Path.V2.Project { .init(contract: contract, idOrName: idOrName) }
}
