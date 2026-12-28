public import Vercel_Calls_1
public import Vercel_Contracts_11
public import Vercel_Types

extension Vercel.Path.V12.Deployment {
    public struct Cancel: Sendable {
        package let contract: VercelContracts.API
        package let id: String
    }
}

extension Vercel.Path.V12.Deployment {
    public var cancel: Vercel.Path.V12.Deployment.Cancel { .init(contract: contract, id: id) }
}

extension Vercel.Path.V12.Deployment.Cancel {
    public func update(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts11.V12.Deployments.Cancel.Reply.Update {
        try await self.contract.v12.deployments.cancel.update(id: self.id, VercelContracts11.V12.Deployments.Cancel.Request.UpdateQuery(teamId: teamId, slug: slug))
    }
}
