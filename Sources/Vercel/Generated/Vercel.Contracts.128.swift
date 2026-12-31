public import Vercel_Calls_1
public import Vercel_Contracts_5
public import Vercel_Types_1
public import Vercel_Types_2
public import Vercel_Types_3

extension Vercel.Path.V2 {
    public struct Sandboxes: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2 {
    public var sandboxes: Vercel.Path.V2.Sandboxes { .init(contract: contract) }
}

extension Vercel.Path.V2.Sandboxes {
    public func list(
        project: String? = nil,
        limit: Double? = nil,
        sortBy: VercelContracts5.V2.Sandboxes.Request.ListQuery.SortBy? = nil,
        namePrefix: String? = nil,
        cursor: String? = nil,
        sortOrder: VercelContracts5.V2.Sandboxes.Request.ListQuery.SortOrder? = nil,
        status: VercelContracts5.V2.Sandboxes.Request.ListQuery.Status? = nil,
        tags: VercelContracts5.V2.Sandboxes.Request.ListQuery.Tags? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts5.V2.Sandboxes.Reply.List {
        try await self.contract.v2.sandboxes.list(
            VercelContracts5.V2.Sandboxes.Request.ListQuery(
                project: project,
                limit: limit,
                sortBy: sortBy,
                namePrefix: namePrefix,
                cursor: cursor,
                sortOrder: sortOrder,
                status: status,
                tags: tags,
                teamId: teamId,
                slug: slug
            )
        )
    }

    public func create(
        teamId: String? = nil,
        slug: String? = nil,
        networkPolicy: Vercel.NetworkPolicy? = nil,
        runtime: VercelContracts5.V2.Sandboxes.Request.Create.Runtime? = nil,
        architecture: VercelContracts5.V2.Sandboxes.Request.Create.Architecture? = nil,
        resources: Vercel.Resources2? = nil,
        source: Vercel.Source4? = nil,
        credentials: Vercel.Credentials? = nil,
        projectId: String? = nil,
        ports: [Int64]? = nil,
        image: String? = nil,
        timeout: Int64? = nil,
        env: [String: String]? = nil,
        mounts: [String: Vercel.Mounts]? = nil,
        region: VercelContracts5.V2.Sandboxes.Request.Create.Region? = nil,
        failoverRegions: [VercelContracts5.V2.Sandboxes.Request.Create.FailoverRegions]? = nil,
        networkId: String? = nil,
        name: String? = nil,
        persistent: Bool? = nil,
        snapshotExpiration: Int64? = nil,
        expiryNotificationLeadTime: Int64? = nil,
        keepLastSnapshots: Vercel.KeepLastSnapshots? = nil,
        tags: [String: String]? = nil
    ) async throws(Vercel.Failure) -> Vercel.CreateSandboxesV2Reply {
        try await self.contract.v2.sandboxes.create(
            VercelContracts5.V2.Sandboxes.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts5.V2.Sandboxes.Request.Create(
                networkPolicy: networkPolicy,
                runtime: runtime,
                architecture: architecture,
                resources: resources,
                source: source,
                credentials: credentials,
                projectId: projectId,
                ports: ports,
                image: image,
                timeout: timeout,
                env: env,
                mounts: mounts,
                region: region,
                failoverRegions: failoverRegions,
                networkId: networkId,
                name: name,
                persistent: persistent,
                snapshotExpiration: snapshotExpiration,
                expiryNotificationLeadTime: expiryNotificationLeadTime,
                keepLastSnapshots: keepLastSnapshots,
                tags: tags
            )
        )
    }
}
