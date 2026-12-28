public import JSON
public import Vercel_Calls_1
import Vercel_Contracts_10
import Vercel_Contracts_18
public import Vercel_Types

extension Vercel.Path.Repository {
    public struct Manifest: Sendable {
        package let contract: VercelContracts.API
        package let teamSlug: String
        package let projectSlug: String
        package let repositoryName: String
        package let reference: String
    }
}

extension Vercel.Path.Repository {
    public func manifest(_ reference: String) -> Vercel.Path.Repository.Manifest {
        .init(contract: contract, teamSlug: teamSlug, projectSlug: projectSlug, repositoryName: repositoryName, reference: reference)
    }
}

extension Vercel.Path.Repository.Manifest {
    public func get() async throws(Vercel.Failure) {
        try await self.contract.v2.manifests.get(teamSlug: self.teamSlug, projectSlug: self.projectSlug, repositoryName: self.repositoryName, reference: self.reference)
    }

    public func replace() async throws(Vercel.Failure) -> JSON {
        try await self.contract.v2.manifests.replace(teamSlug: self.teamSlug, projectSlug: self.projectSlug, repositoryName: self.repositoryName, reference: self.reference)
    }

    public func delete() async throws(Vercel.Failure) -> JSON {
        try await self.contract.v2.manifests.delete(teamSlug: self.teamSlug, projectSlug: self.projectSlug, repositoryName: self.repositoryName, reference: self.reference)
    }

    public func head() async throws(Vercel.Failure) {
        try await self.contract.v2.manifests.head(teamSlug: self.teamSlug, projectSlug: self.projectSlug, repositoryName: self.repositoryName, reference: self.reference)
    }
}
