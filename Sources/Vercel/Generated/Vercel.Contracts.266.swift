public import Vercel_Calls_1
public import Vercel_Contracts_6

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
        teamId: String? = nil,
        slug: String? = nil,
        callbackUrl: String? = nil,
        callbackSecret: String? = nil,
        appId: String? = nil,
        clientId: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts6.Projects.Reply.TransferRequestIdOrName {
        try await self.contract.projects.transferRequestIdOrName(
            idOrName: self.idOrName,
            VercelContracts6.Projects.Request.TransferRequestIdOrNameQuery(teamId: teamId, slug: slug),
            VercelContracts6.Projects.Request.TransferRequestIdOrName(callbackUrl: callbackUrl, callbackSecret: callbackSecret, appId: appId, clientId: clientId)
        )
    }
}
