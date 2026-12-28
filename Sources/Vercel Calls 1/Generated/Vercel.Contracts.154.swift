public import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Security.PageIntegrity.Resources.ConnectSrc {
    public struct PatternSuggestions: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security.PageIntegrity.Resources.ConnectSrc {
    public var patternSuggestions: Vercel.Path.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions { .init(contract: contract) }
}

extension Vercel.Path.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions {
    public func list(
        projectId: String,
        url: String? = nil,
        limit: Int64? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts19.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions.Reply.List {
        try await self.contract.v1.security.pageIntegrity.resources.connectSrc.patternSuggestions.list(
            VercelContracts19.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions.Request.ListQuery(projectId: projectId, url: url, limit: limit, teamId: teamId, slug: slug)
        )
    }
}
