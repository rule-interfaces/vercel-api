public import Vercel_Calls_1
public import Vercel_Contracts_12
public import Vercel_Types

extension Vercel.Path {
    public struct Project: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path {
    public func project(_ idOrName: String) -> Vercel.Path.Project { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.Project {
    public func transferRequest(
        _ query: VercelContracts12.Projects.Request.TransferRequestIdOrNameQuery,
        _ request: VercelContracts12.Projects.Request.TransferRequestIdOrName
    ) async throws(Vercel.Failure) -> VercelContracts12.Projects.Reply.TransferRequestIdOrName {
        try await self.contract.projects.transferRequestIdOrName(idOrName: self.idOrName, query, request)
    }
}
