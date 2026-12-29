public import HTTP
public import HTTP_Router_Reply
public import Vercel_Contracts_5
public import Vercel_Types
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
        _ query: VercelContracts5.V2.Sandboxes.Drives.Request.UpdateQuery,
        _ request: VercelContracts5.V2.Sandboxes.Drives.Request.Update
    ) async throws(Vercel.Failure) -> Vercel.GetDriveV1Reply {
        try await self.contract.v2.sandboxes.drives.update(name: self.name, query, request).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.GetDriveV1Reply {
        try await self.contract.v2.sandboxes.drives.delete(name: self.name, VercelContracts5.V2.Sandboxes.Drives.Request.DeleteQuery(projectId: projectId, teamId: teamId, slug: slug))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func fork(
        _ query: VercelContracts5.V2.Sandboxes.Drives.Request.ForkQuery,
        _ request: VercelContracts5.V2.Sandboxes.Drives.Request.Fork
    ) async throws(Vercel.Failure) -> Vercel.GetDriveV1Reply {
        try await self.contract.v2.sandboxes.drives.fork(name: self.name, query, request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func updateReply(
        _ query: VercelContracts5.V2.Sandboxes.Drives.Request.UpdateQuery,
        _ request: VercelContracts5.V2.Sandboxes.Drives.Request.Update
    ) async throws(Vercel.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Vercel.GetDriveV1Reply> {
        try await self.contract.v2.sandboxes.drives.update(name: self.name, query, request)
    }
}
