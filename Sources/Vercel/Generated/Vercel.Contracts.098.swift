public import JSON
public import Vercel_Calls_1
public import Vercel_Contracts_10
public import Vercel_Types
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel.Path.AiGateway {
    public struct Rules: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.AiGateway {
    public var rules: Vercel.Path.AiGateway.Rules { .init(contract: contract) }
}

extension Vercel.Path.AiGateway.Rules {
    public func list(
        includeDisabled: VercelContracts10.AiGateway.Rules.Request.ListQuery.IncludeDisabled? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.AiGatewayRuleList {
        try await self.contract.aiGateway.rules.list(VercelContracts10.AiGateway.Rules.Request.ListQuery(includeDisabled: includeDisabled, limit: limit, cursor: cursor, teamId: teamId, slug: slug))
    }

    public func create(
        _ query: VercelContracts10.AiGateway.Rules.Request.CreateQuery,
        _ request: VercelContracts10.AiGateway.Rules.Request.Create
    ) async throws(Vercel.Failure) -> Vercel.AiGatewayRule {
        try await self.contract.aiGateway.rules.create(query, request)
    }

    public func update(
        _ query: VercelContracts10.AiGateway.Rules.Request.UpdateQuery,
        _ request: VercelContracts10.AiGateway.Rules.Request.Update
    ) async throws(Vercel.Failure) -> Vercel.AiGatewayRule {
        try await self.contract.aiGateway.rules.update(query, request)
    }

    public func delete(ruleId: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> JSON {
        try await self.contract.aiGateway.rules.delete(VercelContracts10.AiGateway.Rules.Request.DeleteQuery(ruleId: ruleId, teamId: teamId, slug: slug))
    }
}
