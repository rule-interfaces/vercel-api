public import JSON
import Vercel_Contracts_20
public import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1 {
    public struct ApiKeys: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var apiKeys: Vercel.Path.V1.ApiKeys { .init(contract: contract) }
}

extension Vercel.Path.V1.ApiKeys {
    public func create(
        purpose: String,
        projectId: String? = nil,
        name: String? = nil,
        expiresAt: Double? = nil,
        aiGatewayQuota: VercelContracts7.V1.ApiKeys.Request.Create.AiGatewayQuota? = nil,
        metadata: JSON? = nil
    ) async throws(Vercel.Failure) -> VercelContracts7.V1.ApiKeys.Reply.Create {
        try await self.contract.v1.apiKeys.create(
            VercelContracts7.V1.ApiKeys.Request.Create(purpose: purpose, projectId: projectId, name: name, expiresAt: expiresAt, aiGatewayQuota: aiGatewayQuota, metadata: metadata)
        )
    }
}
