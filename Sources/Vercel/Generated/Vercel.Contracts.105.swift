public import Vercel_Calls_1

extension Vercel.Path {
    public struct V8: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path {
    public var v8: Vercel.Path.V8 { .init(contract: contract) }
}
