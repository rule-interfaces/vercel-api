import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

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
    public func get(teamId: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V1.Registrar.Domains.Transfer.Reply.Get {
        try await self.contract.v1.registrar.domains.transfer.get(domain: self.domain, VercelContracts5.V1.Registrar.Domains.Transfer.Request.GetQuery(teamId: teamId))
    }

    public func create(
        _ query: VercelContracts5.V1.Registrar.Domains.Transfer.Request.CreateQuery,
        _ request: VercelContracts5.V1.Registrar.Domains.Transfer.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts5.V1.Registrar.Domains.Transfer.Reply.Create {
        try await self.contract.v1.registrar.domains.transfer.create(domain: self.domain, query, request)
    }
}
