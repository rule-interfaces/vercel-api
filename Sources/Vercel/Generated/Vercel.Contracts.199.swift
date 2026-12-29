public import Byte
public import Vercel_Contracts_2
import Vercel_Contracts_7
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
    public func create(_ query: VercelContracts2.V1.Projects.Avatar.Request.CreateQuery, _ request: [Byte]) async throws(Vercel.Failure) -> Vercel.Projects2 {
        try await self.contract.v1.projects.avatar.create(idOrName: self.idOrName, query, request)
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.Projects2 {
        try await self.contract.v1.projects.avatar.delete(idOrName: self.idOrName, VercelContracts2.V1.Projects.Avatar.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}
