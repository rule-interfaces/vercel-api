public import JSON
import Vercel_Contracts_20
import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1.Registrar.Domain.ContactInfo {
    public struct Schema: Sendable {
        package let contract: VercelContracts.API
        package let domain: String
    }
}

extension Vercel.Path.V1.Registrar.Domain.ContactInfo {
    public var schema: Vercel.Path.V1.Registrar.Domain.ContactInfo.Schema { .init(contract: contract, domain: domain) }
}

extension Vercel.Path.V1.Registrar.Domain.ContactInfo.Schema {
    public func get(teamId: String? = nil) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v1.registrar.domains.contactInfo.schema.get(domain: self.domain, VercelContracts5.V1.Registrar.Domains.ContactInfo.Schema.Request.GetQuery(teamId: teamId))
    }
}
