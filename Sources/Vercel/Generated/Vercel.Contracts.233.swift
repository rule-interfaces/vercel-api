public import Vercel_Calls_1
public import Vercel_Contracts_11
public import Vercel_Types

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
        _ query: VercelContracts11.V7.Domains.Request.CreateQuery,
        _ request: VercelContracts11.V7.Domains.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts11.V7.Domains.Reply.Create {
        try await self.contract.v7.domains.create(query, request)
    }
}
