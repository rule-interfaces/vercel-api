public import JSON
import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.V1.Networking.Privatelink {
    public struct Endpoint: Sendable {
        package let contract: VercelContracts.API
        package let endpointId: String
    }
}

extension Vercel.Path.V1.Networking.Privatelink {
    public func endpoint(_ endpointId: String) -> Vercel.Path.V1.Networking.Privatelink.Endpoint { .init(contract: contract, endpointId: endpointId) }
}

extension Vercel.Path.V1.Networking.Privatelink.Endpoint {
    public func get(projectId: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.PrivateLinkEndpoint {
        try await self.contract.v1.networking.privatelink.endpoints.get(
            endpointId: self.endpointId,
            VercelContracts1.V1.Networking.Privatelink.Endpoints.Request.GetQuery(projectId: projectId, teamId: teamId, slug: slug)
        )
    }

    public func update(projectId: String, teamId: String? = nil, slug: String? = nil, name: String? = nil, enablePrivateDns: Bool? = nil) async throws(Vercel.Failure) -> Vercel.PrivateLinkEndpoint {
        try await self.contract.v1.networking.privatelink.endpoints.update(
            endpointId: self.endpointId,
            VercelContracts1.V1.Networking.Privatelink.Endpoints.Request.UpdateQuery(projectId: projectId, teamId: teamId, slug: slug),
            VercelContracts1.V1.Networking.Privatelink.Endpoints.Request.Update(name: name, enablePrivateDns: enablePrivateDns)
        )
    }

    public func delete(projectId: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v1.networking.privatelink.endpoints.delete(
            endpointId: self.endpointId,
            VercelContracts1.V1.Networking.Privatelink.Endpoints.Request.DeleteQuery(projectId: projectId, teamId: teamId, slug: slug)
        )
    }
}
