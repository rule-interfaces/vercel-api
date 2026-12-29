public import Vercel_Types

extension Vercel.Path.V1.Integrations {
    public struct Resources: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Integrations {
    public var resources: Vercel.Path.V1.Integrations.Resources { .init(contract: contract) }
}

extension Vercel.Path.V1.Integrations {
    public struct Integration: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Integrations {
    public var integration: Vercel.Path.V1.Integrations.Integration { .init(contract: contract) }
}
