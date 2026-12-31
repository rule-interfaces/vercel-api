public import Vercel_Calls_1
public import Vercel_Contracts_5
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel.Path.V2 {
    public struct Sandbox: Sendable {
        package let contract: VercelContracts.API
        package let name: String
    }
}

extension Vercel.Path.V2 {
    public func sandbox(_ name: String) -> Vercel.Path.V2.Sandbox { .init(contract: contract, name: name) }
}

extension Vercel.Path.V2.Sandbox {
    public func get(projectId: String? = nil, resume: Bool? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V2.Sandboxes.Reply.Get {
        try await self.contract.v2.sandboxes.get(name: self.name, VercelContracts5.V2.Sandboxes.Request.GetQuery(projectId: projectId, resume: resume, teamId: teamId, slug: slug))
    }

    public func update(
        projectId: String? = nil,
        resume: Bool? = nil,
        teamId: String? = nil,
        slug: String? = nil,
        resources: VercelContracts5.V2.Sandboxes.Request.Update.Resources? = nil,
        runtime: VercelContracts5.V2.Sandboxes.Request.Update.Runtime? = nil,
        timeout: Int64? = nil,
        persistent: Bool? = nil,
        snapshotExpiration: Int64? = nil,
        expiryNotificationLeadTime: Int64? = nil,
        keepLastSnapshots: Vercel.KeepLastSnapshots2? = nil,
        networkPolicy: Vercel.NetworkPolicy? = nil,
        region: VercelContracts5.V2.Sandboxes.Request.Update.Region? = nil,
        failoverRegions: [VercelContracts5.V2.Sandboxes.Request.Update.FailoverRegions]? = nil,
        mounts: [String: Vercel.Mounts]? = nil,
        networkId: VercelContracts5.V2.Sandboxes.Request.Update.NetworkId? = nil,
        env: [String: String]? = nil,
        ports: [Int64]? = nil,
        currentSnapshotId: String? = nil,
        tags: [String: String]? = nil
    ) async throws(Vercel.Failure) -> VercelContracts5.V2.Sandboxes.Reply.Update {
        try await self.contract.v2.sandboxes.update(
            name: self.name,
            VercelContracts5.V2.Sandboxes.Request.UpdateQuery(projectId: projectId, resume: resume, teamId: teamId, slug: slug),
            VercelContracts5.V2.Sandboxes.Request.Update(
                resources: resources,
                runtime: runtime,
                timeout: timeout,
                persistent: persistent,
                snapshotExpiration: snapshotExpiration,
                expiryNotificationLeadTime: expiryNotificationLeadTime,
                keepLastSnapshots: keepLastSnapshots,
                networkPolicy: networkPolicy,
                region: region,
                failoverRegions: failoverRegions,
                mounts: mounts,
                networkId: networkId,
                env: env,
                ports: ports,
                currentSnapshotId: currentSnapshotId,
                tags: tags
            )
        )
    }

    public func delete(
        projectId: String? = nil,
        deleteOrphanSnapshots: Bool? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts5.V2.Sandboxes.Reply.Delete {
        try await self.contract.v2.sandboxes.delete(
            name: self.name,
            VercelContracts5.V2.Sandboxes.Request.DeleteQuery(projectId: projectId, deleteOrphanSnapshots: deleteOrphanSnapshots, teamId: teamId, slug: slug)
        )
    }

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
        region: VercelContracts5.V2.Sandboxes.Request.Fork.Region? = nil,
        failoverRegions: [VercelContracts5.V2.Sandboxes.Request.Fork.FailoverRegions]? = nil,
        networkId: String? = nil,
        name: String? = nil,
        persistent: Bool? = nil,
        snapshotExpiration: Int64? = nil,
        expiryNotificationLeadTime: Int64? = nil,
        keepLastSnapshots: Vercel.KeepLastSnapshots? = nil,
        tags: [String: String]? = nil
    ) async throws(Vercel.Failure) -> Vercel.CreateSandboxesV2Reply {
        try await self.contract.v2.sandboxes.fork(
            name: self.name,
            VercelContracts5.V2.Sandboxes.Request.ForkQuery(projectId: projectId, teamId: teamId, slug: slug),
            VercelContracts5.V2.Sandboxes.Request.Fork(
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
