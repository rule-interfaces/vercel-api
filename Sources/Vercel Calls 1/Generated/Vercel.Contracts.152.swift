public import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Security.PageIntegrity {
    public struct Resources: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security.PageIntegrity {
    public var resources: Vercel.Path.V1.Security.PageIntegrity.Resources { .init(contract: contract) }
}

extension Vercel.Path.V1.Security.PageIntegrity.Resources {
    public func list(
        projectId: String,
        kind: VercelContracts19.V1.Security.PageIntegrity.Resources.Request.ListQuery.Kind? = nil,
        status: String? = nil,
        environment: VercelContracts19.V1.Security.PageIntegrity.Resources.Request.ListQuery.Environment? = nil,
        approvalScope: VercelContracts19.V1.Security.PageIntegrity.Resources.Request.ListQuery.ApprovalScope? = nil,
        q: String? = nil,
        approvalRuleKey: String? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts19.V1.Security.PageIntegrity.Resources.Reply.List {
        try await self.contract.v1.security.pageIntegrity.resources.list(
            VercelContracts19.V1.Security.PageIntegrity.Resources.Request.ListQuery(
                projectId: projectId,
                kind: kind,
                status: status,
                environment: environment,
                approvalScope: approvalScope,
                q: q,
                approvalRuleKey: approvalRuleKey,
                limit: limit,
                cursor: cursor,
                teamId: teamId,
                slug: slug
            )
        )
    }
}
