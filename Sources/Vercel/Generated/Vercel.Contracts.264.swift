public import JSON
public import Vercel_Calls_1
import Vercel_Contracts_18
import Vercel_Contracts_9
public import Vercel_Types

extension Vercel.Path.Repository.Blobs {
    public struct Upload: Sendable {
        package let contract: VercelContracts.API
        package let teamSlug: String
        package let projectSlug: String
        package let repositoryName: String
        package let uuid: String
    }
}

extension Vercel.Path.Repository.Blobs {
    public func upload(_ uuid: String) -> Vercel.Path.Repository.Blobs.Upload { .init(contract: contract, teamSlug: teamSlug, projectSlug: projectSlug, repositoryName: repositoryName, uuid: uuid) }
}

extension Vercel.Path.Repository.Blobs.Upload {
    public func get() async throws(Vercel.Failure) -> JSON {
        try await self.contract.v2.blobs.uploads.get(teamSlug: self.teamSlug, projectSlug: self.projectSlug, repositoryName: self.repositoryName, uuid: self.uuid)
    }

    public func replace(digest: String) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v2.blobs.uploads.replace(
            teamSlug: self.teamSlug,
            projectSlug: self.projectSlug,
            repositoryName: self.repositoryName,
            uuid: self.uuid,
            VercelContracts9.V2.Blobs.Uploads.Request.ReplaceQuery(digest: digest)
        )
    }

    public func update() async throws(Vercel.Failure) -> JSON {
        try await self.contract.v2.blobs.uploads.update(teamSlug: self.teamSlug, projectSlug: self.projectSlug, repositoryName: self.repositoryName, uuid: self.uuid)
    }

    public func delete() async throws(Vercel.Failure) -> JSON {
        try await self.contract.v2.blobs.uploads.delete(teamSlug: self.teamSlug, projectSlug: self.projectSlug, repositoryName: self.repositoryName, uuid: self.uuid)
    }
}
