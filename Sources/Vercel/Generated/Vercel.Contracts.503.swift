public import Vercel_Contracts_6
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
        _ query: VercelContracts6.Projects.Request.TransferRequestIdOrNameQuery,
        _ request: VercelContracts6.Projects.Request.TransferRequestIdOrName
    ) async throws(Vercel.Failure) -> VercelContracts6.Projects.Reply.TransferRequestIdOrName {
        try await self.contract.projects.transferRequestIdOrName(idOrName: self.idOrName, query, request)
    }
}
