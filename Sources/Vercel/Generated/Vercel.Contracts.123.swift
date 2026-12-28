public import Vercel_Calls_1

extension Vercel.Path.V2.Connect {
    public struct Project: Sendable {
        package let contract: VercelContracts.API
        package let projectId: String
    }
}

extension Vercel.Path.V2.Connect {
    public func project(_ projectId: String) -> Vercel.Path.V2.Connect.Project { .init(contract: contract, projectId: projectId) }
}
