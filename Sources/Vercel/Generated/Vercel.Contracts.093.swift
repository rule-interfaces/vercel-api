public import Vercel_Calls_1
public import Vercel_Contracts_5
public import Vercel_Types_1

extension Vercel.Path.AiGateway {
    public struct Budgets: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.AiGateway {
    public var budgets: Vercel.Path.AiGateway.Budgets { .init(contract: contract) }
}

extension Vercel.Path.AiGateway.Budgets {
    public func replace(
        scopeType: VercelContracts5.AiGateway.Budgets.Request.Replace.ScopeType,
        teamId: String? = nil,
        slug: String? = nil,
        projectId: String? = nil,
        userId: String? = nil,
        appId: String? = nil,
        limitAmount: Double? = nil,
        increaseBy: Double? = nil,
        refreshPeriod: VercelContracts5.AiGateway.Budgets.Request.Replace.RefreshPeriod? = nil,
        includeByokInQuota: Bool? = nil,
        alertThresholds: [Double]? = nil,
        justification: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.AiGatewayBudget {
        try await self.contract.aiGateway.budgets.replace(
            VercelContracts5.AiGateway.Budgets.Request.ReplaceQuery(teamId: teamId, slug: slug),
            VercelContracts5.AiGateway.Budgets.Request.Replace(
                scopeType: scopeType,
                projectId: projectId,
                userId: userId,
                appId: appId,
                limitAmount: limitAmount,
                increaseBy: increaseBy,
                refreshPeriod: refreshPeriod,
                includeByokInQuota: includeByokInQuota,
                alertThresholds: alertThresholds,
                justification: justification
            )
        )
    }

    public func delete(
        scopeType: VercelContracts5.AiGateway.Budgets.Request.DeleteQuery.ScopeType,
        projectId: String? = nil,
        userId: String? = nil,
        appId: String? = nil,
        justification: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.AiGatewayBudget {
        try await self.contract.aiGateway.budgets.delete(
            VercelContracts5.AiGateway.Budgets.Request.DeleteQuery(scopeType: scopeType, projectId: projectId, userId: userId, appId: appId, justification: justification, teamId: teamId, slug: slug)
        )
    }
}
