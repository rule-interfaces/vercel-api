import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1.Registrar.Domains {
    public struct Availability: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Registrar.Domains {
    public var availability: Vercel.Path.V1.Registrar.Domains.Availability { .init(contract: contract) }
}

extension Vercel.Path.V1.Registrar.Domains.Availability {
    public func create(
        _ query: VercelContracts5.V1.Registrar.Domains.Availability.Request.CreateQuery,
        _ request: VercelContracts5.V1.Registrar.Domains.Availability.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts5.V1.Registrar.Domains.Availability.Reply.Create {
        try await self.contract.v1.registrar.domains.availability.create(query, request)
    }
}
