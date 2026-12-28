public import Vercel_Calls_1
import Vercel_Contracts_18
import Vercel_Contracts_9
public import Vercel_Types

extension Vercel.Path.Repository {
    public struct Blob: Sendable {
        package let contract: VercelContracts.API
        package let teamSlug: String
        package let projectSlug: String
        package let repositoryName: String
        package let digest: String
    }
}

extension Vercel.Path.Repository {
    public func blob(_ digest: String) -> Vercel.Path.Repository.Blob { .init(contract: contract, teamSlug: teamSlug, projectSlug: projectSlug, repositoryName: repositoryName, digest: digest) }
}

extension Vercel.Path.Repository.Blob {
    public func get() async throws(Vercel.Failure) {
        try await self.contract.v2.blobs.get(teamSlug: self.teamSlug, projectSlug: self.projectSlug, repositoryName: self.repositoryName, digest: self.digest)
    }

    public func delete() async throws(Vercel.Failure) {
        try await self.contract.v2.blobs.delete(teamSlug: self.teamSlug, projectSlug: self.projectSlug, repositoryName: self.repositoryName, digest: self.digest)
    }

    public func head() async throws(Vercel.Failure) {
        try await self.contract.v2.blobs.head(teamSlug: self.teamSlug, projectSlug: self.projectSlug, repositoryName: self.repositoryName, digest: self.digest)
    }
}
