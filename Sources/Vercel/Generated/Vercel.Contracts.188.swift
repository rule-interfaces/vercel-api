public import Vercel_Calls_1

extension Vercel.Path.V3 {
    public struct Deployment: Sendable {
        package let contract: VercelContracts.API
        package let idOrUrl: String
    }
}

extension Vercel.Path.V3 {
    public func deployment(_ idOrUrl: String) -> Vercel.Path.V3.Deployment { .init(contract: contract, idOrUrl: idOrUrl) }
}
