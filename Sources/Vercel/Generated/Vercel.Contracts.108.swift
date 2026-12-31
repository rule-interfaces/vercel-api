public import Vercel_Calls_1

extension Vercel.Path.V8.Deployment {
    public struct Files: Sendable {
        package let contract: VercelContracts.API
        package let id: String
    }
}

extension Vercel.Path.V8.Deployment {
    public var files: Vercel.Path.V8.Deployment.Files { .init(contract: contract, id: id) }
}
