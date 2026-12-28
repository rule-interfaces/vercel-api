public import Vercel_Calls_1

extension Vercel.Path.V1 {
    public struct ApiKey: Sendable {
        package let contract: VercelContracts.API
        package let apiKeyId: String
    }
}

extension Vercel.Path.V1 {
    public func apiKey(_ apiKeyId: String) -> Vercel.Path.V1.ApiKey { .init(contract: contract, apiKeyId: apiKeyId) }
}
