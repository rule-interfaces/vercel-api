public import JSON
public import Vercel_Calls_1
public import Vercel_Contracts_5
public import Vercel_Types_1
public import Vercel_Types_3
public import Vercel_Types_4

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
        includeDisabled: VercelContracts5.AiGateway.Rules.Request.ListQuery.IncludeDisabled? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.AiGatewayRuleList {
        try await self.contract.aiGateway.rules.list(VercelContracts5.AiGateway.Rules.Request.ListQuery(includeDisabled: includeDisabled, limit: limit, cursor: cursor, teamId: teamId, slug: slug))
    }

    public func create(
        type: VercelContracts5.AiGateway.Rules.Request.Create.TypeValue,
        match: VercelContracts5.AiGateway.Rules.Request.Create.Match,
        teamId: String? = nil,
        slug: String? = nil,
        action: Vercel.Action2? = nil,
        enabled: Bool? = nil,
        description: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.AiGatewayRule {
        try await self.contract.aiGateway.rules.create(
            VercelContracts5.AiGateway.Rules.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts5.AiGateway.Rules.Request.Create(type: type, match: match, action: action, enabled: enabled, description: description)
        )
    }

    public func update(
        ruleId: String,
        teamId: String? = nil,
        slug: String? = nil,
        enabled: Bool? = nil,
        description: String? = nil,
        action: Vercel.Action2? = nil
    ) async throws(Vercel.Failure) -> Vercel.AiGatewayRule {
        try await self.contract.aiGateway.rules.update(
            VercelContracts5.AiGateway.Rules.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts5.AiGateway.Rules.Request.Update(ruleId: ruleId, enabled: enabled, description: description, action: action)
        )
    }

    public func delete(ruleId: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> JSON {
        try await self.contract.aiGateway.rules.delete(VercelContracts5.AiGateway.Rules.Request.DeleteQuery(ruleId: ruleId, teamId: teamId, slug: slug))
    }
}
