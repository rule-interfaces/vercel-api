public import Vercel_Calls_1
import Vercel_Contracts_11
public import Vercel_Types
public import Vercel_Types_1

extension Vercel.Path.V6.Deployment {
    public struct Files: Sendable {
        package let contract: VercelContracts.API
        package let id: String
    }
}

extension Vercel.Path.V6.Deployment {
    public var files: Vercel.Path.V6.Deployment.Files { .init(contract: contract, id: id) }
}

extension Vercel.Path.V6.Deployment.Files {
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> [Vercel.FileTree] {
        try await self.contract.v6.deployments.files.list(id: self.id, VercelContracts11.V6.Deployments.Files.Request.ListQuery(teamId: teamId, slug: slug))
    }
}
