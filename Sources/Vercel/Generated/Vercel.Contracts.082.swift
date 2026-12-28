public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.ApiKey {
    public struct Quota: Sendable {
        package let contract: VercelContracts.API
        package let apiKeyId: String
    }
}

extension Vercel.Path.V1.ApiKey {
    public var quota: Vercel.Path.V1.ApiKey.Quota { .init(contract: contract, apiKeyId: apiKeyId) }
}

extension Vercel.Path.V1.ApiKey.Quota {
    public func update(
        limitAmount: Double? = nil,
        includeByokInQuota: Bool? = nil,
        refreshPeriod: VercelContracts7.V1.ApiKeys.Quota.Request.Update.RefreshPeriod? = nil,
        active: Bool? = nil,
        archived: Bool? = nil,
        alertThresholds: [Double]? = nil,
        justification: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts7.V1.ApiKeys.Quota.Reply.Update {
        try await self.contract.v1.apiKeys.quota.update(
            apiKeyId: self.apiKeyId,
            VercelContracts7.V1.ApiKeys.Quota.Request.Update(
                limitAmount: limitAmount,
                includeByokInQuota: includeByokInQuota,
                refreshPeriod: refreshPeriod,
                active: active,
                archived: archived,
                alertThresholds: alertThresholds,
                justification: justification
            )
        )
    }
}
