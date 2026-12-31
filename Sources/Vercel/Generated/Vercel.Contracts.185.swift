public import Vercel_Calls_1
public import Vercel_Contracts_6
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel.Path.V3 {
    public struct Sandbox: Sendable {
        package let contract: VercelContracts.API
        package let name: String
    }
}

extension Vercel.Path.V3 {
    public func sandbox(_ name: String) -> Vercel.Path.V3.Sandbox { .init(contract: contract, name: name) }
}

extension Vercel.Path.V3.Sandbox {
    public func fork(
        projectId: String? = nil,
        teamId: String? = nil,
        slug: String? = nil,
        networkPolicy: Vercel.NetworkPolicy? = nil,
        resources: Vercel.Resources2? = nil,
        ports: [Int64]? = nil,
        image: String? = nil,
        timeout: Int64? = nil,
        env: [String: String]? = nil,
        mounts: [String: Vercel.Mounts]? = nil,
        region: VercelContracts6.V3.Sandboxes.Request.Fork.Region? = nil,
        failoverRegions: [VercelContracts6.V3.Sandboxes.Request.Fork.FailoverRegions]? = nil,
        networkId: String? = nil,
        name: String? = nil,
        persistent: Bool? = nil,
        snapshotExpiration: Int64? = nil,
        expiryNotificationLeadTime: Int64? = nil,
        keepLastSnapshots: Vercel.KeepLastSnapshots2? = nil,
        tags: [String: String]? = nil
    ) async throws(Vercel.Failure) -> Vercel.CreateSandboxesV2Reply {
        try await self.contract.v3.sandboxes.fork(
            name: self.name,
            VercelContracts6.V3.Sandboxes.Request.ForkQuery(projectId: projectId, teamId: teamId, slug: slug),
            VercelContracts6.V3.Sandboxes.Request.Fork(
                networkPolicy: networkPolicy,
                resources: resources,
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
