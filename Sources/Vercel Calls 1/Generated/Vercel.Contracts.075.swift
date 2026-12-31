public import Coder
public import IETF_RFC_3986
public import JSON
public import Vercel_Contracts_2
import Vercel_Contracts_7

extension Vercel.Path.V1 {
    public struct LogDrains: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var logDrains: Vercel.Path.V1.LogDrains { .init(contract: contract) }
}

extension Vercel.Path.V1.LogDrains {
    public func list(
        projectId: String? = nil,
        projectIdOrName: String? = nil,
        includeSecrets: Bool? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> [VercelContracts2.V1.LogDrains.Reply.List] {
        try await self.contract.v1.logDrains.list(
            VercelContracts2.V1.LogDrains.Request.ListQuery(projectId: projectId, projectIdOrName: projectIdOrName, includeSecrets: includeSecrets, teamId: teamId, slug: slug)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        deliveryFormat: VercelContracts2.V1.LogDrains.Request.Create.DeliveryFormat,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        sources: [VercelContracts2.V1.LogDrains.Request.Create.Sources],
        includeSecrets: Bool? = nil,
        teamId: String? = nil,
        slug: String? = nil,
        headers: [String: String]? = nil,
        projectIds: [String]? = nil,
        environments: [VercelContracts2.V1.LogDrains.Request.Create.Environments]? = nil,
        secret: String? = nil,
        samplingRate: Double? = nil,
        name: String? = nil
    ) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v1.logDrains.create(
            VercelContracts2.V1.LogDrains.Request.CreateQuery(includeSecrets: includeSecrets, teamId: teamId, slug: slug),
            VercelContracts2.V1.LogDrains.Request.Create(
                deliveryFormat: deliveryFormat,
                url: url,
                sources: sources,
                headers: headers,
                projectIds: projectIds,
                environments: environments,
                secret: secret,
                samplingRate: samplingRate,
                name: name
            )
        )
    }
}
