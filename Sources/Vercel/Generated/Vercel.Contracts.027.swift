public import Vercel_Calls_1

extension Vercel.Path.V1.GlobalConfigStep {
    public struct Item: Sendable {
        package let contract: VercelContracts.API
        package let edgeConfigId: String
    }
}

extension Vercel.Path.V1.GlobalConfigStep {
    public var item: Vercel.Path.V1.GlobalConfigStep.Item { .init(contract: contract, edgeConfigId: edgeConfigId) }
}
