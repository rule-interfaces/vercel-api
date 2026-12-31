public import Vercel_Calls_1

extension Vercel.Path.V6 {
    public struct Deployment: Sendable {
        package let contract: VercelContracts.API
        package let id: String
    }
}

extension Vercel.Path.V6 {
    public func deployment(_ id: String) -> Vercel.Path.V6.Deployment { .init(contract: contract, id: id) }
}
