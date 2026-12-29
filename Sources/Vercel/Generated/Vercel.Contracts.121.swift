public import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types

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
        _ query: VercelContracts4.V1.Security.PageIntegrity.Config.Request.ReplaceQuery,
        _ request: VercelContracts4.V1.Security.PageIntegrity.Config.Request.Replace
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Security.PageIntegrity.Config.Reply.Replace {
        try await self.contract.v1.security.pageIntegrity.config.replace(query, request)
    }
}
