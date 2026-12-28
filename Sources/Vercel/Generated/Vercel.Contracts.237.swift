public import Vercel_Calls_1
public import Vercel_Contracts_10
public import Vercel_Contracts_17
import Vercel_Contracts_19
public import Vercel_Types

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
    public func add(
        _ query: VercelContracts10.V10.Projects.Request.AddQuery,
        _ request: VercelContracts10.V10.Projects.Request.Add
    ) async throws(Vercel.Failure) -> VercelContracts17.V10.Projects.Reply.Add {
        try await self.contract.v10.projects.add(idOrName: self.idOrName, query, request)
    }
}
