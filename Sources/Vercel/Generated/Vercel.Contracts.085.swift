public import Vercel_Calls_1
import Vercel_Contracts_20
import Vercel_Contracts_8
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.V1 {
    public struct Organization: Sendable {
        package let contract: VercelContracts.API
        package let organizationId: String
    }
}

extension Vercel.Path.V1 {
    public func organization(_ organizationId: String) -> Vercel.Path.V1.Organization { .init(contract: contract, organizationId: organizationId) }
}

extension Vercel.Path.V1.Organization {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.Organization {
        try await self.contract.v1.organizations.get(organizationId: self.organizationId, VercelContracts8.V1.Organizations.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func update(avatar: String? = nil, name: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.Organization {
        try await self.contract.v1.organizations.update(organizationId: self.organizationId, VercelContracts8.V1.Organizations.Request.Update(avatar: avatar, name: name, slug: slug))
    }
}
