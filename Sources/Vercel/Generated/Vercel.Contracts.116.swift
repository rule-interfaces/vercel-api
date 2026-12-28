public import JSON
public import Vercel_Calls_1
import Vercel_Contracts_18
public import Vercel_Types

extension Vercel.Path {
    public struct V2: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path {
    public var v2: Vercel.Path.V2 { .init(contract: contract) }
}

extension Vercel.Path.V2 {
    public func get() async throws(Vercel.Failure) -> JSON { try await self.contract.v2.get() }
}
