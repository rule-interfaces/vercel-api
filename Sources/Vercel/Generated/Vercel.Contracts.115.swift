public import Vercel_Calls_1
import Vercel_Contracts_10
public import Vercel_Types

extension Vercel.Path.V8.Deployment {
    public struct File: Sendable {
        package let contract: VercelContracts.API
        package let id: String
        package let fileId: String
    }
}

extension Vercel.Path.V8.Deployment {
    public func file(_ fileId: String) -> Vercel.Path.V8.Deployment.File { .init(contract: contract, id: id, fileId: fileId) }
}

extension Vercel.Path.V8.Deployment.File {
    public func get(path: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v8.deployments.files.get(id: self.id, fileId: self.fileId, VercelContracts10.V8.Deployments.Files.Request.GetQuery(path: path, teamId: teamId, slug: slug))
    }
}
