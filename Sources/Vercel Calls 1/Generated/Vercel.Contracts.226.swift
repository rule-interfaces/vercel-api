import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_1

extension Vercel.Path.V1 {
    public struct Project: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1 {
    public func project(_ idOrName: String) -> Vercel.Path.V1.Project { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project {
    public func token(teamId: String? = nil, slug: String? = nil, source: String? = nil) async throws(Vercel.Failure) -> Vercel.GetProjectTokenReply {
        try await self.contract.v1.projects.token(
            idOrName: self.idOrName,
            VercelContracts2.V1.Projects.Request.TokenQuery(teamId: teamId, slug: slug),
            VercelContracts2.V1.Projects.Request.Token(source: source)
        )
    }

    public func pause(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.projects.pause(idOrName: self.idOrName, VercelContracts2.V1.Projects.Request.PauseQuery(teamId: teamId, slug: slug))
    }

    public func unpause(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.projects.unpause(idOrName: self.idOrName, VercelContracts2.V1.Projects.Request.UnpauseQuery(teamId: teamId, slug: slug))
    }
}
