public import Byte
public import Vercel_Calls_1
import Vercel_Contracts_20
import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1.Drive.Fs {
    public struct Export: Sendable {
        package let contract: VercelContracts.API
        package let name: String
    }
}

extension Vercel.Path.V1.Drive.Fs {
    public var export: Vercel.Path.V1.Drive.Fs.Export { .init(contract: contract, name: name) }
}

extension Vercel.Path.V1.Drive.Fs.Export {
    public func get(
        projectId: String? = nil,
        path: String? = nil,
        since: String? = nil,
        expiration: [String: String]? = nil,
        format: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> [Byte] {
        try await self.contract.v1.drives.fs.export.get(
            name: self.name,
            VercelContracts5.V1.Drives.Fs.Export.Request.GetQuery(projectId: projectId, path: path, since: since, expiration: expiration, format: format, teamId: teamId, slug: slug)
        )
    }
}
