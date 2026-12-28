public import Vercel_Calls_1
public import Vercel_Contracts_12
public import Vercel_Types

extension Vercel.Path.V11 {
    public struct Projects: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V11 {
    public var projects: Vercel.Path.V11.Projects { .init(contract: contract) }
}

extension Vercel.Path.V11.Projects {
    public func create(
        _ query: VercelContracts12.V11.Projects.Request.CreateQuery,
        _ request: VercelContracts12.V11.Projects.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts12.V11.Projects.Reply.Create {
        try await self.contract.v11.projects.create(query, request)
    }
}
