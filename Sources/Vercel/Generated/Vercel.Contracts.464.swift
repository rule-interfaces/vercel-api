public import Vercel_Contracts_6
public import Vercel_Types
public import Vercel_Types_4

extension Vercel.Path.V7 {
    public struct Domains: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V7 {
    public var domains: Vercel.Path.V7.Domains { .init(contract: contract) }
}

extension Vercel.Path.V7.Domains {
    public func create(
        _ query: VercelContracts6.V7.Domains.Request.CreateQuery,
        _ request: VercelContracts6.V7.Domains.Request.Create
    ) async throws(Vercel.Failure) -> Vercel.ClaimDomainOwnershipReply {
        try await self.contract.v7.domains.create(query, request)
    }
}
