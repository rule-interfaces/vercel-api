public import HTTP
public import HTTP_Router_Reply
public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Drive: Sendable {
        package let contract: VercelContracts.API
        package let name: String
    }
}

extension Vercel.Path.V1 {
    public func drive(_ name: String) -> Vercel.Path.V1.Drive { .init(contract: contract, name: name) }
}

extension Vercel.Path.V1.Drive {
    public func get(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V1.Drives.Reply.Get {
        try await self.contract.v1.drives.get(name: self.name, VercelContracts5.V1.Drives.Request.GetQuery(projectId: projectId, teamId: teamId, slug: slug))
    }

    public func update(
        _ query: VercelContracts5.V1.Drives.Request.UpdateQuery,
        _ request: VercelContracts5.V1.Drives.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts5.V1.Drives.Reply.Update {
        try await self.contract.v1.drives.update(name: self.name, query, request).body
    }

    public func delete(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V1.Drives.Reply.Delete {
        try await self.contract.v1.drives.delete(name: self.name, VercelContracts5.V1.Drives.Request.DeleteQuery(projectId: projectId, teamId: teamId, slug: slug))
    }

    public func fork(_ query: VercelContracts5.V1.Drives.Request.ForkQuery, _ request: VercelContracts5.V1.Drives.Request.Fork) async throws(Vercel.Failure) -> VercelContracts5.V1.Drives.Reply.Fork {
        try await self.contract.v1.drives.fork(name: self.name, query, request)
    }

    public func updateReply(
        _ query: VercelContracts5.V1.Drives.Request.UpdateQuery,
        _ request: VercelContracts5.V1.Drives.Request.Update
    ) async throws(Vercel.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, VercelContracts5.V1.Drives.Reply.Update> {
        try await self.contract.v1.drives.update(name: self.name, query, request)
    }
}
