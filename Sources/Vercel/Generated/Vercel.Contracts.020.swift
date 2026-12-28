public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1.Drive.Fs {
    public struct List: Sendable {
        package let contract: VercelContracts.API
        package let name: String
    }
}

extension Vercel.Path.V1.Drive.Fs {
    public var list: Vercel.Path.V1.Drive.Fs.List { .init(contract: contract, name: name) }
}

extension Vercel.Path.V1.Drive.Fs.List {
    public func get(
        projectId: String? = nil,
        ref: String? = nil,
        path: String? = nil,
        recursive: Bool? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts5.V1.Drives.Fs.List.Reply.Get {
        try await self.contract.v1.drives.fs.list.get(
            name: self.name,
            VercelContracts5.V1.Drives.Fs.List.Request.GetQuery(projectId: projectId, ref: ref, path: path, recursive: recursive, limit: limit, cursor: cursor, teamId: teamId, slug: slug)
        )
    }
}
