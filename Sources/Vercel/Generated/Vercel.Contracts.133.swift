public import Vercel_Calls_1

extension Vercel.Path.V2 {
    public struct Projects: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2 {
    public var projects: Vercel.Path.V2.Projects { .init(contract: contract) }
}
