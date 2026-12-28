public import JSON
public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1.Drive.Fs {
    public struct Rm: Sendable {
        package let contract: VercelContracts.API
        package let name: String
    }
}

extension Vercel.Path.V1.Drive.Fs {
    public var rm: Vercel.Path.V1.Drive.Fs.Rm { .init(contract: contract, name: name) }
}

extension Vercel.Path.V1.Drive.Fs.Rm {
    public func create(_ query: VercelContracts5.V1.Drives.Fs.Rm.Request.CreateQuery, _ request: VercelContracts5.V1.Drives.Fs.Rm.Request.Create) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v1.drives.fs.rm.create(name: self.name, query, request)
    }
}
