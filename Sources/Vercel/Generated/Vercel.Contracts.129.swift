public import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Security.PageIntegrity.Resources.ScriptSrc {
    public struct PatternSuggestions: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security.PageIntegrity.Resources.ScriptSrc {
    public var patternSuggestions: Vercel.Path.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions { .init(contract: contract) }
}

extension Vercel.Path.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions {
    public func list(
        projectId: String,
        url: String? = nil,
        limit: Int64? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions.Reply.List {
        try await self.contract.v1.security.pageIntegrity.resources.scriptSrc.patternSuggestions.list(
            VercelContracts4.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions.Request.ListQuery(projectId: projectId, url: url, limit: limit, teamId: teamId, slug: slug)
        )
    }
}
