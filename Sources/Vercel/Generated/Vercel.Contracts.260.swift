public import JSON
public import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Drive.Fs {
    public struct Rename: Sendable {
        package let contract: VercelContracts.API
        package let name: String
    }
}

extension Vercel.Path.V1.Drive.Fs {
    public var rename: Vercel.Path.V1.Drive.Fs.Rename { .init(contract: contract, name: name) }
}

extension Vercel.Path.V1.Drive.Fs.Rename {
    public func create(_ query: VercelContracts3.V1.Drives.Fs.Rename.Request.CreateQuery, _ request: VercelContracts3.V1.Drives.Fs.Rename.Request.Create) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v1.drives.fs.rename.create(name: self.name, query, request)
    }
}
