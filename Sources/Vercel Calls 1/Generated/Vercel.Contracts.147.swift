public import Vercel_Contracts_4
import Vercel_Contracts_7

extension Vercel.Path.V1.Security.PageIntegrity {
    public struct Config: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security.PageIntegrity {
    public var config: Vercel.Path.V1.Security.PageIntegrity.Config { .init(contract: contract) }
}

extension Vercel.Path.V1.Security.PageIntegrity.Config {
    public func get(projectId: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts4.V1.Security.PageIntegrity.Config.Reply.Get {
        try await self.contract.v1.security.pageIntegrity.config.get(VercelContracts4.V1.Security.PageIntegrity.Config.Request.GetQuery(projectId: projectId, teamId: teamId, slug: slug))
    }

    public func replace(
        projectId: String,
        enabled: Bool,
        mode: VercelContracts4.V1.Security.PageIntegrity.Config.Request.Replace.Mode,
        enabledForPaths: [VercelContracts4.V1.Security.PageIntegrity.Config.Request.Replace.EnabledForPaths],
        teamId: String? = nil,
        slug: String? = nil,
        enforcementScope: VercelContracts4.V1.Security.PageIntegrity.Config.Request.Replace.EnforcementScope? = nil,
        enforcePercentage: Int64? = nil,
        newResourceBlockingPolicy: VercelContracts4.V1.Security.PageIntegrity.Config.Request.Replace.NewResourceBlockingPolicy? = nil,
        allowUnsafeScriptSrcKeywords: Bool? = nil,
        omitScriptNonce: Bool? = nil,
        notifications: VercelContracts4.V1.Security.PageIntegrity.Config.Request.Replace.Notifications? = nil,
        connectSrcNormalizationRules: VercelContracts4.V1.Security.PageIntegrity.Config.Request.Replace.ConnectSrcNormalizationRules? = nil,
        scriptApprovalRules: VercelContracts4.V1.Security.PageIntegrity.Config.Request.Replace.ScriptApprovalRules? = nil
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Security.PageIntegrity.Config.Reply.Replace {
        try await self.contract.v1.security.pageIntegrity.config.replace(
            VercelContracts4.V1.Security.PageIntegrity.Config.Request.ReplaceQuery(projectId: projectId, teamId: teamId, slug: slug),
            VercelContracts4.V1.Security.PageIntegrity.Config.Request.Replace(
                enabled: enabled,
                mode: mode,
                enabledForPaths: enabledForPaths,
                enforcementScope: enforcementScope,
                enforcePercentage: enforcePercentage,
                newResourceBlockingPolicy: newResourceBlockingPolicy,
                allowUnsafeScriptSrcKeywords: allowUnsafeScriptSrcKeywords,
                omitScriptNonce: omitScriptNonce,
                notifications: notifications,
                connectSrcNormalizationRules: connectSrcNormalizationRules,
                scriptApprovalRules: scriptApprovalRules
            )
        )
    }
}
