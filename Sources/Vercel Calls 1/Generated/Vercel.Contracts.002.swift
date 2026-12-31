public import Vercel_Types

extension Vercel {
    public struct Path: Sendable {
        package let contract: VercelContracts.API

        public init(_ api: VercelContracts.API) { contract = api }
    }
}

extension Vercel.Path {
    public struct V1: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path {
    public var v1: Vercel.Path.V1 { .init(contract: contract) }
}
