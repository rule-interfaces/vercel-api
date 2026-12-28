public import JSON
public import Vercel_Calls_1
import Vercel_Contracts_18
import Vercel_Contracts_9
public import Vercel_Types

extension Vercel.Path.Repository.Blobs {
    public struct Uploads: Sendable {
        package let contract: VercelContracts.API
        package let teamSlug: String
        package let projectSlug: String
        package let repositoryName: String
    }
}

extension Vercel.Path.Repository.Blobs {
    public var uploads: Vercel.Path.Repository.Blobs.Uploads { .init(contract: contract, teamSlug: teamSlug, projectSlug: projectSlug, repositoryName: repositoryName) }
}

extension Vercel.Path.Repository.Blobs.Uploads {
    public func create(mount: String? = nil, from: String? = nil) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v2.blobs.uploads.create(
            teamSlug: self.teamSlug,
            projectSlug: self.projectSlug,
            repositoryName: self.repositoryName,
            VercelContracts9.V2.Blobs.Uploads.Request.CreateQuery(mount: mount, from: from)
        )
    }
}
