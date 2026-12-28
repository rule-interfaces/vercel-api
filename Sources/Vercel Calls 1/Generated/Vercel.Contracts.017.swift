public import HTTP
public import HTTP_Router_Stream
import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types

extension Vercel.Path.V1.Billing {
    public struct Charges: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Billing {
    public var charges: Vercel.Path.V1.Billing.Charges { .init(contract: contract) }
}

extension Vercel.Path.V1.Billing.Charges {
    public func list(
        from: String,
        to: String,
        orgId: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> HTTP.Stream<VercelContracts4.V1.Billing.Charges.Reply.List, Vercel.Failure> {
        try await self.contract.v1.billing.charges.list(VercelContracts4.V1.Billing.Charges.Request.ListQuery(from: from, to: to, orgId: orgId, teamId: teamId, slug: slug))
    }
}
