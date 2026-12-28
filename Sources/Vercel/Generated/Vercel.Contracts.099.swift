public import Vercel_Calls_1
public import Vercel_Contracts_10
public import Vercel_Types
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
        _ query: VercelContracts10.AiGateway.Budgets.Request.ReplaceQuery,
        _ request: VercelContracts10.AiGateway.Budgets.Request.Replace
    ) async throws(Vercel.Failure) -> Vercel.AiGatewayBudget {
        try await self.contract.aiGateway.budgets.replace(query, request)
    }

    public func delete(
        scopeType: VercelContracts10.AiGateway.Budgets.Request.DeleteQuery.ScopeType,
        projectId: String? = nil,
        userId: String? = nil,
        appId: String? = nil,
        justification: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.AiGatewayBudget {
        try await self.contract.aiGateway.budgets.delete(
            VercelContracts10.AiGateway.Budgets.Request.DeleteQuery(scopeType: scopeType, projectId: projectId, userId: userId, appId: appId, justification: justification, teamId: teamId, slug: slug)
        )
    }
}
