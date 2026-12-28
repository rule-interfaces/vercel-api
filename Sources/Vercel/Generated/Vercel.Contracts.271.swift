public import Vercel_Calls_1
public import Vercel_Contracts_11
public import Vercel_Types

extension Vercel.Path.Domain {
    public struct Records: Sendable {
        package let contract: VercelContracts.API
        package let domain: String
    }
}

extension Vercel.Path.Domain {
    public var records: Vercel.Path.Domain.Records { .init(contract: contract, domain: domain) }
}

extension Vercel.Path.Domain.Records {
    public func replace(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts11.Domains.Records.Reply.Replace {
        try await self.contract.domains.records.replace(domain: self.domain, VercelContracts11.Domains.Records.Request.ReplaceQuery(teamId: teamId, slug: slug))
    }
}
