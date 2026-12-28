public import Vercel_Calls_1

extension Vercel.Path.V2.Connect {
    public struct Projects: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2.Connect {
    public var projects: Vercel.Path.V2.Connect.Projects { .init(contract: contract) }
}
