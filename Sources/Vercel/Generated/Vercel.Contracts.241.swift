public import Vercel_Calls_1
public import Vercel_Contracts_6
public import Vercel_Types_1
public import Vercel_Types_2
public import Vercel_Types_3

extension Vercel.Path.V4 {
    public struct Sandboxes: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V4 {
    public var sandboxes: Vercel.Path.V4.Sandboxes { .init(contract: contract) }
}

extension Vercel.Path.V4.Sandboxes {
    public func create(
        teamId: String? = nil,
        slug: String? = nil,
        networkPolicy: Vercel.NetworkPolicy? = nil,
        architecture: VercelContracts6.V4.Sandboxes.Request.Create.Architecture? = nil,
        resources: Vercel.Resources2? = nil,
        source: Vercel.Source4? = nil,
        credentials: Vercel.Credentials? = nil,
        projectId: String? = nil,
        ports: [Int64]? = nil,
        image: String? = nil,
        timeout: Int64? = nil,
        env: [String: String]? = nil,
        mounts: [String: Vercel.Mounts]? = nil,
        region: VercelContracts6.V4.Sandboxes.Request.Create.Region? = nil,
        failoverRegions: [VercelContracts6.V4.Sandboxes.Request.Create.FailoverRegions]? = nil,
        networkId: String? = nil,
        name: String? = nil,
        persistent: Bool? = nil,
        snapshotExpiration: Int64? = nil,
        expiryNotificationLeadTime: Int64? = nil,
        keepLastSnapshots: Vercel.KeepLastSnapshots2? = nil,
        tags: [String: String]? = nil
    ) async throws(Vercel.Failure) -> Vercel.CreateSandboxesV2Reply {
        try await self.contract.v4.sandboxes.create(
            VercelContracts6.V4.Sandboxes.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts6.V4.Sandboxes.Request.Create(
                networkPolicy: networkPolicy,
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
