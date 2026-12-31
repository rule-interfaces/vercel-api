import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.V1.Networking.Privatelink {
    public struct Endpoints: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Networking.Privatelink {
    public var endpoints: Vercel.Path.V1.Networking.Privatelink.Endpoints { .init(contract: contract) }
}

extension Vercel.Path.V1.Networking.Privatelink.Endpoints {
    public func list(projectId: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> [Vercel.PrivateLinkEndpoint] {
        try await self.contract.v1.networking.privatelink.endpoints.list(VercelContracts1.V1.Networking.Privatelink.Endpoints.Request.ListQuery(projectId: projectId, teamId: teamId, slug: slug))
    }

    public func create(
        projectId: String,
        name: String,
        vercelRegion: String,
        awsServiceName: String,
        teamId: String? = nil,
        slug: String? = nil,
        enablePrivateDns: Bool? = nil
    ) async throws(Vercel.Failure) -> Vercel.PrivateLinkEndpoint {
        try await self.contract.v1.networking.privatelink.endpoints.create(
            VercelContracts1.V1.Networking.Privatelink.Endpoints.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts1.V1.Networking.Privatelink.Endpoints.Request.Create(
                projectId: projectId,
                name: name,
                vercelRegion: vercelRegion,
                awsServiceName: awsServiceName,
                enablePrivateDns: enablePrivateDns
            )
        )
    }
}
