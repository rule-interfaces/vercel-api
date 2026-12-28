public import Byte
public import Vercel_Contracts_1
public import Vercel_Contracts_13
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project {
    public struct Avatar: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project {
    public var avatar: Vercel.Path.V1.Project.Avatar { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.Avatar {
    public func create(_ query: VercelContracts1.V1.Projects.Avatar.Request.CreateQuery, _ request: [Byte]) async throws(Vercel.Failure) -> VercelContracts13.V1.Projects.Avatar.Reply.Create {
        try await self.contract.v1.projects.avatar.create(idOrName: self.idOrName, query, request)
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts13.V1.Projects.Avatar.Reply.Delete {
        try await self.contract.v1.projects.avatar.delete(idOrName: self.idOrName, VercelContracts1.V1.Projects.Avatar.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}
