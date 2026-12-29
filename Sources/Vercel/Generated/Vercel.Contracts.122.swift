public import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Security.PageIntegrity.Config {
    public struct ScriptSrcPreview: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security.PageIntegrity.Config {
    public var scriptSrcPreview: Vercel.Path.V1.Security.PageIntegrity.Config.ScriptSrcPreview { .init(contract: contract) }
}

extension Vercel.Path.V1.Security.PageIntegrity.Config.ScriptSrcPreview {
    public func get(
        projectId: String,
        mode: VercelContracts4.V1.Security.PageIntegrity.Config.ScriptSrcPreview.Request.GetQuery.Mode? = nil,
        newResourceBlockingPolicy: VercelContracts4.V1.Security.PageIntegrity.Config.ScriptSrcPreview.Request.GetQuery.NewResourceBlockingPolicy? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Security.PageIntegrity.Config.ScriptSrcPreview.Reply.Get {
        try await self.contract.v1.security.pageIntegrity.config.scriptSrcPreview.get(
            VercelContracts4.V1.Security.PageIntegrity.Config.ScriptSrcPreview.Request.GetQuery(
                projectId: projectId,
                mode: mode,
                newResourceBlockingPolicy: newResourceBlockingPolicy,
                teamId: teamId,
                slug: slug
            )
        )
    }
}
