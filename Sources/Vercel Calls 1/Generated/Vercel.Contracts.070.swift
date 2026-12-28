import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1.Registrar.Domain {
    public struct AutoRenew: Sendable {
        package let contract: VercelContracts.API
        package let domain: String
    }
}

extension Vercel.Path.V1.Registrar.Domain {
    public var autoRenew: Vercel.Path.V1.Registrar.Domain.AutoRenew { .init(contract: contract, domain: domain) }
}

extension Vercel.Path.V1.Registrar.Domain.AutoRenew {
    public func update(
        _ query: VercelContracts5.V1.Registrar.Domains.AutoRenew.Request.UpdateQuery,
        _ request: VercelContracts5.V1.Registrar.Domains.AutoRenew.Request.Update
    ) async throws(Vercel.Failure) {
        try await self.contract.v1.registrar.domains.autoRenew.update(domain: self.domain, query, request)
    }
}
