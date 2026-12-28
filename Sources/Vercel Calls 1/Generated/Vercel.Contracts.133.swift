import Vercel_Contracts_20
public import Vercel_Contracts_8
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.V1 {
    public struct Organizations: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var organizations: Vercel.Path.V1.Organizations { .init(contract: contract) }
}

extension Vercel.Path.V1.Organizations {
    public func list() async throws(Vercel.Failure) -> VercelContracts8.V1.Organizations.Reply.List { try await self.contract.v1.organizations.list() }

    public func create(
        _ query: VercelContracts8.V1.Organizations.Request.CreateQuery,
        _ request: VercelContracts8.V1.Organizations.Request.Create
    ) async throws(Vercel.Failure) -> Vercel.Organization {
        try await self.contract.v1.organizations.create(query, request)
    }
}
