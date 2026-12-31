public import Vercel_Calls_1
public import Vercel_Contracts_3
import Vercel_Contracts_7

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
        refreshPeriod: VercelContracts3.V1.ApiKeys.Quota.Request.Update.RefreshPeriod? = nil,
        active: Bool? = nil,
        archived: Bool? = nil,
        alertThresholds: [Double]? = nil,
        justification: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts3.V1.ApiKeys.Quota.Reply.Update {
        try await self.contract.v1.apiKeys.quota.update(
            apiKeyId: self.apiKeyId,
            VercelContracts3.V1.ApiKeys.Quota.Request.Update(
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
