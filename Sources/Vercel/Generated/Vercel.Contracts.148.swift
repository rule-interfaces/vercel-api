public import Byte
public import Vercel_Calls_1
import Vercel_Contracts_18
public import Vercel_Contracts_9
public import Vercel_Types

extension Vercel.Path.V2 {
    public struct Files: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2 {
    public var files: Vercel.Path.V2.Files { .init(contract: contract) }
}

extension Vercel.Path.V2.Files {
    public func create(
        _ query: VercelContracts9.V2.Files.Request.CreateQuery,
        _ headers: VercelContracts9.V2.Files.Request.CreateHeaders,
        _ request: [Byte]
    ) async throws(Vercel.Failure) -> VercelContracts9.V2.Files.Reply.Create {
        try await self.contract.v2.files.create(query, headers, request)
    }
}
