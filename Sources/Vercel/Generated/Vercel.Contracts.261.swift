public import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Drive.Fs {
    public struct Batch: Sendable {
        package let contract: VercelContracts.API
        package let name: String
    }
}

extension Vercel.Path.V1.Drive.Fs {
    public var batch: Vercel.Path.V1.Drive.Fs.Batch { .init(contract: contract, name: name) }
}

extension Vercel.Path.V1.Drive.Fs.Batch {
    public func create(
        _ query: VercelContracts3.V1.Drives.Fs.Batch.Request.CreateQuery,
        _ request: VercelContracts3.V1.Drives.Fs.Batch.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts3.V1.Drives.Fs.Batch.Reply.Create {
        try await self.contract.v1.drives.fs.batch.create(name: self.name, query, request)
    }
}
