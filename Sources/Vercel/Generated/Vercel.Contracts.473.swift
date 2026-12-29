public import Vercel_Contracts_6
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
    public func create(_ query: VercelContracts6.V11.Projects.Request.CreateQuery, _ request: VercelContracts6.V11.Projects.Request.Create) async throws(Vercel.Failure) -> Vercel.Projects2 {
        try await self.contract.v11.projects.create(query, request)
    }
}
