import Vercel_Contracts_20
public import Vercel_Contracts_8
public import Vercel_Types

extension Vercel.Path.V1.Vcr.RepositoryStep {
    public struct Tag: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let tag: String
    }
}

extension Vercel.Path.V1.Vcr.RepositoryStep {
    public func tag(_ tag: String) -> Vercel.Path.V1.Vcr.RepositoryStep.Tag { .init(contract: contract, idOrName: idOrName, tag: tag) }
}

extension Vercel.Path.V1.Vcr.RepositoryStep.Tag {
    public func get(projectId: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts8.V1.Vcr.Repository.Tags.Reply.Get {
        try await self.contract.v1.vcr.repository.tags.get(
            idOrName: self.idOrName,
            tag: self.tag,
            VercelContracts8.V1.Vcr.Repository.Tags.Request.GetQuery(projectId: projectId, teamId: teamId, slug: slug)
        )
    }
}
