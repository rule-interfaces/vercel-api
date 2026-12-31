import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.V1.Project {
    public struct SharedConnectLinks: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project {
    public var sharedConnectLinks: Vercel.Path.V1.Project.SharedConnectLinks { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.SharedConnectLinks {
    public func update(teamId: String? = nil, slug: String? = nil, builds: Bool? = nil, regions: [String]? = nil) async throws(Vercel.Failure) -> [Vercel.NewConnectConfigurations] {
        try await self.contract.v1.projects.sharedConnectLinks.update(
            idOrName: self.idOrName,
            VercelContracts2.V1.Projects.SharedConnectLinks.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts2.V1.Projects.SharedConnectLinks.Request.Update(builds: builds, regions: regions)
        )
    }
}
