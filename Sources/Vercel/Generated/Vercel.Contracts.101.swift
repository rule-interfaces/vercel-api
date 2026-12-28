public import Vercel_Calls_1
public import Vercel_Contracts_10
public import Vercel_Types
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
        _ query: VercelContracts10.AiGateway.Budgets.Defaults.Request.ReplaceQuery,
        _ request: VercelContracts10.AiGateway.Budgets.Defaults.Request.Replace
    ) async throws(Vercel.Failure) -> Vercel.AiGatewayBudgetDefault {
        try await self.contract.aiGateway.budgets.defaults.replace(query, request)
    }

    public func delete(
        scopeType: VercelContracts10.AiGateway.Budgets.Defaults.Request.DeleteQuery.ScopeType,
        justification: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) {
        try await self.contract.aiGateway.budgets.defaults.delete(
            VercelContracts10.AiGateway.Budgets.Defaults.Request.DeleteQuery(scopeType: scopeType, justification: justification, teamId: teamId, slug: slug)
        )
    }
}
