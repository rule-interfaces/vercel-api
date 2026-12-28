public import HTTP
public import HTTP_Router_Reply
public import Vercel_Calls_1
import Vercel_Contracts_18
public import Vercel_Contracts_9
public import Vercel_Types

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
    public func get(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Drives.Reply.Get {
        try await self.contract.v2.sandboxes.drives.get(name: self.name, VercelContracts9.V2.Sandboxes.Drives.Request.GetQuery(projectId: projectId, teamId: teamId, slug: slug))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(
        _ query: VercelContracts9.V2.Sandboxes.Drives.Request.UpdateQuery,
        _ request: VercelContracts9.V2.Sandboxes.Drives.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Drives.Reply.Update {
        try await self.contract.v2.sandboxes.drives.update(name: self.name, query, request).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Drives.Reply.Delete {
        try await self.contract.v2.sandboxes.drives.delete(name: self.name, VercelContracts9.V2.Sandboxes.Drives.Request.DeleteQuery(projectId: projectId, teamId: teamId, slug: slug))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func fork(
        _ query: VercelContracts9.V2.Sandboxes.Drives.Request.ForkQuery,
        _ request: VercelContracts9.V2.Sandboxes.Drives.Request.Fork
    ) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Drives.Reply.Fork {
        try await self.contract.v2.sandboxes.drives.fork(name: self.name, query, request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func updateReply(
        _ query: VercelContracts9.V2.Sandboxes.Drives.Request.UpdateQuery,
        _ request: VercelContracts9.V2.Sandboxes.Drives.Request.Update
    ) async throws(Vercel.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, VercelContracts9.V2.Sandboxes.Drives.Reply.Update> {
        try await self.contract.v2.sandboxes.drives.update(name: self.name, query, request)
    }
}
