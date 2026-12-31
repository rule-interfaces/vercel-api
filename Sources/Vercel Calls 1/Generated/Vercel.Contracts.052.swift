public import Vercel_Contracts_2
import Vercel_Contracts_7

extension Vercel.Path.V1.Domains {
    public struct Record: Sendable {
        package let contract: VercelContracts.API
        package let recordId: String
    }
}

extension Vercel.Path.V1.Domains {
    public func record(_ recordId: String) -> Vercel.Path.V1.Domains.Record { .init(contract: contract, recordId: recordId) }
}

extension Vercel.Path.V1.Domains.Record {
    public func update(
        teamId: String? = nil,
        slug: String? = nil,
        name: String? = nil,
        value: String? = nil,
        type: VercelContracts2.V1.Domains.Records.Request.Update.TypeValue? = nil,
        ttl: Int64? = nil,
        mxPriority: Int64? = nil,
        srv: VercelContracts2.V1.Domains.Records.Request.Update.Srv? = nil,
        https: VercelContracts2.V1.Domains.Records.Request.Update.Https? = nil,
        comment: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts2.V1.Domains.Records.Reply.Update {
        try await self.contract.v1.domains.records.update(
            recordId: self.recordId,
            VercelContracts2.V1.Domains.Records.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts2.V1.Domains.Records.Request.Update(name: name, value: value, type: type, ttl: ttl, mxPriority: mxPriority, srv: srv, https: https, comment: comment)
        )
    }
}
