public import Vercel_Calls_1
public import Vercel_Contracts_5

extension Vercel.Path.V2.Domain {
    public struct Records: Sendable {
        package let contract: VercelContracts.API
        package let domain: String
    }
}

extension Vercel.Path.V2.Domain {
    public var records: Vercel.Path.V2.Domain.Records { .init(contract: contract, domain: domain) }
}

extension Vercel.Path.V2.Domain.Records {
    public func create(
        type: VercelContracts5.V2.Domains.Records.Request.Create.TypeValue,
        name: String,
        teamId: String? = nil,
        slug: String? = nil,
        ttl: Double? = nil,
        value: VercelContracts5.V2.Domains.Records.Request.Create.Value? = nil,
        comment: String? = nil,
        mxPriority: Double? = nil,
        srv: VercelContracts5.V2.Domains.Records.Request.Create.Srv? = nil,
        https: VercelContracts5.V2.Domains.Records.Request.Create.Https? = nil
    ) async throws(Vercel.Failure) -> VercelContracts5.V2.Domains.Records.Reply.Create {
        try await self.contract.v2.domains.records.create(
            domain: self.domain,
            VercelContracts5.V2.Domains.Records.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts5.V2.Domains.Records.Request.Create(type: type, name: name, ttl: ttl, value: value, comment: comment, mxPriority: mxPriority, srv: srv, https: https)
        )
    }
}
