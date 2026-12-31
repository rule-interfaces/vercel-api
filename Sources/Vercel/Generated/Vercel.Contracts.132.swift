public import HTTP
public import HTTP_Router_Reply
public import Vercel_Calls_1
public import Vercel_Contracts_5
public import Vercel_Types_3

extension Vercel.Path.V2.Sandboxes {
    public struct Drive: Sendable {
        package let contract: VercelContracts.API
        package let name: String
    }
}

extension Vercel.Path.V2.Sandboxes {
    public func drive(_ name: String) -> Vercel.Path.V2.Sandboxes.Drive { .init(contract: contract, name: name) }
}

extension Vercel.Path.V2.Sandboxes.Drive {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.GetDriveV1Reply {
        try await self.contract.v2.sandboxes.drives.get(name: self.name, VercelContracts5.V2.Sandboxes.Drives.Request.GetQuery(projectId: projectId, teamId: teamId, slug: slug))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(
        teamId: String? = nil,
        slug: String? = nil,
        projectId: String? = nil,
        maxSizeBytes: Int64? = nil,
        region: VercelContracts5.V2.Sandboxes.Drives.Request.Update.Region? = nil
    ) async throws(Vercel.Failure) -> Vercel.GetDriveV1Reply {
        try await self.contract.v2.sandboxes.drives.update(
            name: self.name,
            VercelContracts5.V2.Sandboxes.Drives.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts5.V2.Sandboxes.Drives.Request.Update(projectId: projectId, maxSizeBytes: maxSizeBytes, region: region)
        ).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.GetDriveV1Reply {
        try await self.contract.v2.sandboxes.drives.delete(name: self.name, VercelContracts5.V2.Sandboxes.Drives.Request.DeleteQuery(projectId: projectId, teamId: teamId, slug: slug))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func fork(name: String, projectId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.GetDriveV1Reply {
        try await self.contract.v2.sandboxes.drives.fork(
            name: self.name,
            VercelContracts5.V2.Sandboxes.Drives.Request.ForkQuery(projectId: projectId, teamId: teamId, slug: slug),
            VercelContracts5.V2.Sandboxes.Drives.Request.Fork(name: name)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func updateReply(
        teamId: String? = nil,
        slug: String? = nil,
        projectId: String? = nil,
        maxSizeBytes: Int64? = nil,
        region: VercelContracts5.V2.Sandboxes.Drives.Request.Update.Region? = nil
    ) async throws(Vercel.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Vercel.GetDriveV1Reply> {
        try await self.contract.v2.sandboxes.drives.update(
            name: self.name,
            VercelContracts5.V2.Sandboxes.Drives.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts5.V2.Sandboxes.Drives.Request.Update(projectId: projectId, maxSizeBytes: maxSizeBytes, region: region)
        )
    }
}
