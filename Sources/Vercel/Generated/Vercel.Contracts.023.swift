public import Byte
public import JSON
public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1.Drive.Fs {
    public struct Write: Sendable {
        package let contract: VercelContracts.API
        package let name: String
    }
}

extension Vercel.Path.V1.Drive.Fs {
    public var write: Vercel.Path.V1.Drive.Fs.Write { .init(contract: contract, name: name) }
}

extension Vercel.Path.V1.Drive.Fs.Write {
    public func create(_ query: VercelContracts5.V1.Drives.Fs.Write.Request.CreateQuery, _ request: [Byte]) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v1.drives.fs.write.create(name: self.name, query, request)
    }
}
