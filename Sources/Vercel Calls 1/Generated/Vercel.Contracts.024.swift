import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.V1.Connect {
    public struct Networks: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Connect {
    public var networks: Vercel.Path.V1.Connect.Networks { .init(contract: contract) }
}

extension Vercel.Path.V1.Connect.Networks {
    public func list(
        includeHostedZones: Bool? = nil,
        includePeeringConnections: Bool? = nil,
        includeProjects: Bool? = nil,
        search: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> [Vercel.Network] {
        try await self.contract.v1.connect.networks.list(
            VercelContracts4.V1.Connect.Networks.Request.ListQuery(
                includeHostedZones: includeHostedZones,
                includePeeringConnections: includePeeringConnections,
                includeProjects: includeProjects,
                search: search,
                teamId: teamId,
                slug: slug
            )
        )
    }

    public func create(
        _ query: VercelContracts4.V1.Connect.Networks.Request.CreateQuery,
        _ request: VercelContracts4.V1.Connect.Networks.Request.Create
    ) async throws(Vercel.Failure) -> Vercel.Network {
        try await self.contract.v1.connect.networks.create(query, request)
    }
}
