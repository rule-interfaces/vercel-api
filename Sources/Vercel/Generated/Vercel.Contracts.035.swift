public import Vercel_Calls_1

extension Vercel.Path.V1.EnvStep {
    public struct Unlink: Sendable {
        package let contract: VercelContracts.API
        package let id: String
    }
}

extension Vercel.Path.V1.EnvStep {
    public var unlink: Vercel.Path.V1.EnvStep.Unlink { .init(contract: contract, id: id) }
}
