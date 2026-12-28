public import Vercel_Calls_1
public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project {
    public struct Domain: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let domain: String
    }
}

extension Vercel.Path.V1.Project {
    public func domain(_ domain: String) -> Vercel.Path.V1.Project.Domain { .init(contract: contract, idOrName: idOrName, domain: domain) }
}

extension Vercel.Path.V1.Project.Domain {
    public func move(
        _ query: VercelContracts1.V1.Projects.Domains.Request.MoveQuery,
        _ request: VercelContracts1.V1.Projects.Domains.Request.Move
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.Domains.Reply.Move {
        try await self.contract.v1.projects.domains.move(idOrName: self.idOrName, domain: self.domain, query, request)
    }
}
