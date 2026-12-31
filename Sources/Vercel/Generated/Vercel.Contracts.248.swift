public import Vercel_Calls_1
public import Vercel_Contracts_6

extension Vercel.Path.Storage.Stores {
    public struct Blob: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.Storage.Stores {
    public var blob: Vercel.Path.Storage.Stores.Blob { .init(contract: contract) }
}

extension Vercel.Path.Storage.Stores.Blob {
    public func create(
        name: String,
        teamId: String? = nil,
        slug: String? = nil,
        region: VercelContracts6.Storage.Stores.Blob.Request.Create.Region? = nil,
        access: VercelContracts6.Storage.Stores.Blob.Request.Create.Access? = nil,
        projectId: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts6.Storage.Stores.Blob.Reply.Create {
        try await self.contract.storage.stores.blob.create(
            VercelContracts6.Storage.Stores.Blob.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts6.Storage.Stores.Blob.Request.Create(name: name, region: region, access: access, projectId: projectId)
        )
    }
}
