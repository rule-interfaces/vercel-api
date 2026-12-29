public import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_1

extension Vercel.Path.V1 {
    public struct Teams: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var teams: Vercel.Path.V1.Teams { .init(contract: contract) }
}

extension Vercel.Path.V1.Teams {
    public func create(slug: String, name: String? = nil, attribution: VercelContracts3.V1.Teams.RequestValues.Create.Attribution? = nil) async throws(Vercel.Failure) -> Vercel.CustomEnvironments {
        try await self.contract.v1.teams.create(VercelContracts3.V1.Teams.RequestValues.Create(slug: slug, name: name, attribution: attribution))
    }
}
