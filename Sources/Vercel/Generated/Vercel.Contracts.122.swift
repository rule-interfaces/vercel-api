public import Coder
public import IETF_RFC_3986
public import Vercel_Calls_1
public import Vercel_Contracts_5
public import Vercel_Types_3

extension Vercel.Path.V2.Integrations {
    public struct LogDrains: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2.Integrations {
    public var logDrains: Vercel.Path.V2.Integrations.LogDrains { .init(contract: contract) }
}

extension Vercel.Path.V2.Integrations.LogDrains {
    public func list(includeSecrets: Bool? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> [Vercel.GetIntegrationLogDrainsReply] {
        try await self.contract.v2.integrations.logDrains.list(VercelContracts5.V2.Integrations.LogDrains.Request.ListQuery(includeSecrets: includeSecrets, teamId: teamId, slug: slug))
    }

    public func create(
        name: String,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        teamId: String? = nil,
        slug: String? = nil,
        projectIds: [String]? = nil,
        secret: String? = nil,
        deliveryFormat: VercelContracts5.V2.Integrations.LogDrains.Request.Create.DeliveryFormat? = nil,
        sources: [VercelContracts5.V2.Integrations.LogDrains.Request.Create.Sources]? = nil,
        headers: [String: String]? = nil,
        environments: [VercelContracts5.V2.Integrations.LogDrains.Request.Create.Environments]? = nil
    ) async throws(Vercel.Failure) -> Vercel.GetIntegrationLogDrainsReply {
        try await self.contract.v2.integrations.logDrains.create(
            VercelContracts5.V2.Integrations.LogDrains.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts5.V2.Integrations.LogDrains.Request.Create(
                name: name,
                url: url,
                projectIds: projectIds,
                secret: secret,
                deliveryFormat: deliveryFormat,
                sources: sources,
                headers: headers,
                environments: environments
            )
        )
    }
}
