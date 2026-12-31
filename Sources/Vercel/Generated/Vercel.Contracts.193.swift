public import Vercel_Calls_1

extension Vercel.Path.V12 {
    public struct Deployment: Sendable {
        package let contract: VercelContracts.API
        package let id: String
    }
}

extension Vercel.Path.V12 {
    public func deployment(_ id: String) -> Vercel.Path.V12.Deployment { .init(contract: contract, id: id) }
}
