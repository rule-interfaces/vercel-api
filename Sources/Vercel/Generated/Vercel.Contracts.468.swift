public import Vercel_Contracts_6
public import Vercel_Types
public import Vercel_Types_1

extension Vercel.Path.V10 {
    public struct Project: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V10 {
    public func project(_ idOrName: String) -> Vercel.Path.V10.Project { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V10.Project {
    public func add(_ query: VercelContracts6.V10.Projects.Request.AddQuery, _ request: VercelContracts6.V10.Projects.Request.Add) async throws(Vercel.Failure) -> Vercel.Domains {
        try await self.contract.v10.projects.add(idOrName: self.idOrName, query, request)
    }
}
