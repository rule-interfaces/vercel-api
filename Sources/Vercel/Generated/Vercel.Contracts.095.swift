public import Vercel_Calls_1
public import Vercel_Contracts_5
public import Vercel_Types_1

extension Vercel.Path.AiGateway.Budgets {
    public struct Defaults: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.AiGateway.Budgets {
    public var defaults: Vercel.Path.AiGateway.Budgets.Defaults { .init(contract: contract) }
}

extension Vercel.Path.AiGateway.Budgets.Defaults {
    public func replace(
        scopeType: VercelContracts5.AiGateway.Budgets.Defaults.Request.Replace.ScopeType,
        limitAmount: Double,
        teamId: String? = nil,
        slug: String? = nil,
        refreshPeriod: VercelContracts5.AiGateway.Budgets.Defaults.Request.Replace.RefreshPeriod? = nil,
        alertThresholds: [Double]? = nil,
        appliesTo: [VercelContracts5.AiGateway.Budgets.Defaults.Request.Replace.AppliesTo]? = nil,
        justification: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.AiGatewayBudgetDefault {
        try await self.contract.aiGateway.budgets.defaults.replace(
            VercelContracts5.AiGateway.Budgets.Defaults.Request.ReplaceQuery(teamId: teamId, slug: slug),
            VercelContracts5.AiGateway.Budgets.Defaults.Request.Replace(
                scopeType: scopeType,
                limitAmount: limitAmount,
                refreshPeriod: refreshPeriod,
                alertThresholds: alertThresholds,
                appliesTo: appliesTo,
                justification: justification
            )
        )
    }

    public func delete(
        scopeType: VercelContracts5.AiGateway.Budgets.Defaults.Request.DeleteQuery.ScopeType,
        justification: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) {
        try await self.contract.aiGateway.budgets.defaults.delete(
            VercelContracts5.AiGateway.Budgets.Defaults.Request.DeleteQuery(scopeType: scopeType, justification: justification, teamId: teamId, slug: slug)
        )
    }
}
