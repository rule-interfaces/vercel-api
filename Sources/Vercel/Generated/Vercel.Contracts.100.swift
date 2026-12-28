public import Vercel_Calls_1
public import Vercel_Contracts_10
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.AiGateway.Budgets {
    public struct List: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.AiGateway.Budgets {
    public var list: Vercel.Path.AiGateway.Budgets.List { .init(contract: contract) }
}

extension Vercel.Path.AiGateway.Budgets.List {
    public func get(
        scopeType: VercelContracts10.AiGateway.Budgets.List.Request.GetQuery.ScopeType? = nil,
        includeDefaultCovered: VercelContracts10.AiGateway.Budgets.List.Request.GetQuery.IncludeDefaultCovered? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.AiGatewayBudgetList {
        try await self.contract.aiGateway.budgets.list.get(
            VercelContracts10.AiGateway.Budgets.List.Request.GetQuery(scopeType: scopeType, includeDefaultCovered: includeDefaultCovered, limit: limit, cursor: cursor, teamId: teamId, slug: slug)
        )
    }
}
