public import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_1

extension Vercel.Path.V1.Registrar.Domain {
    public struct Transfer: Sendable {
        package let contract: VercelContracts.API
        package let domain: String
    }
}

extension Vercel.Path.V1.Registrar.Domain {
    public var transfer: Vercel.Path.V1.Registrar.Domain.Transfer { .init(contract: contract, domain: domain) }
}

extension Vercel.Path.V1.Registrar.Domain.Transfer {
    public func get(teamId: String? = nil) async throws(Vercel.Failure) -> VercelContracts2.V1.Registrar.Domains.Transfer.Reply.Get {
        try await self.contract.v1.registrar.domains.transfer.get(domain: self.domain, VercelContracts2.V1.Registrar.Domains.Transfer.Request.GetQuery(teamId: teamId))
    }

    public func create(
        _ query: VercelContracts2.V1.Registrar.Domains.Transfer.Request.CreateQuery,
        _ request: VercelContracts2.V1.Registrar.Domains.Transfer.Request.Create
    ) async throws(Vercel.Failure) -> Vercel.BuySingleDomainReply {
        try await self.contract.v1.registrar.domains.transfer.create(domain: self.domain, query, request)
    }
}
