public import Byte
public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1.Drive.Fs {
    public struct Import: Sendable {
        package let contract: VercelContracts.API
        package let name: String
    }
}

extension Vercel.Path.V1.Drive.Fs {
    public var `import`: Vercel.Path.V1.Drive.Fs.Import { .init(contract: contract, name: name) }
}

extension Vercel.Path.V1.Drive.Fs.Import {
    public func create(_ query: VercelContracts5.V1.Drives.Fs.Import.Request.CreateQuery, _ request: [Byte]) async throws(Vercel.Failure) -> VercelContracts5.V1.Drives.Fs.Import.Reply.Create {
        try await self.contract.v1.drives.fs.`import`.create(name: self.name, query, request)
    }
}
