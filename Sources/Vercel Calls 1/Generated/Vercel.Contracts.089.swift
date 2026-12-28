import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Teams: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var teams: Vercel.Path.V1.Teams { .init(contract: contract) }
}

extension Vercel.Path.V1.Teams {
    public func create(
        slug: String,
        name: String? = nil,
        attribution: VercelContracts6.V1.Teams.RequestValues.Create.Attribution? = nil
    ) async throws(Vercel.Failure) -> VercelContracts6.V1.Teams.Reply.Create {
        try await self.contract.v1.teams.create(VercelContracts6.V1.Teams.RequestValues.Create(slug: slug, name: name, attribution: attribution))
    }
}
