public import Vercel_Calls_1

extension Vercel.Path.Projects {
    public struct TransferRequest: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.Projects {
    public var transferRequest: Vercel.Path.Projects.TransferRequest { .init(contract: contract) }
}
