public import Vercel_Calls_1
import Vercel_Contracts_10
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.AiGateway.Budgets.Defaults {
    public struct List: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.AiGateway.Budgets.Defaults {
    public var list: Vercel.Path.AiGateway.Budgets.Defaults.List { .init(contract: contract) }
}

extension Vercel.Path.AiGateway.Budgets.Defaults.List {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.AiGatewayBudgetDefaultList {
        try await self.contract.aiGateway.budgets.defaults.list.get(VercelContracts10.AiGateway.Budgets.Defaults.List.Request.GetQuery(teamId: teamId, slug: slug))
    }
}
