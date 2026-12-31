public import Vercel_Calls_1

extension Vercel.Path.V1.Drive {
    public struct Fs: Sendable {
        package let contract: VercelContracts.API
        package let name: String
    }
}

extension Vercel.Path.V1.Drive {
    public var fs: Vercel.Path.V1.Drive.Fs { .init(contract: contract, name: name) }
}
