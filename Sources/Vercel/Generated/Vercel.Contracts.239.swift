public import Vercel_Calls_1

extension Vercel.Path.V10.Project {
    public struct Promote: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V10.Project {
    public var promote: Vercel.Path.V10.Project.Promote { .init(contract: contract, idOrName: idOrName) }
}
