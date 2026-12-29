public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxPublicRoute: Hashable, Sendable, JSON.Coded {
        public var port: Double
        public var subdomain: String
        public var url: String
        public var system: Bool?

        public init(port: Double, subdomain: String, url: String, system: Bool? = nil) {
            self.port = port
            self.subdomain = subdomain
            self.url = url
            self.system = system
        }
    }
}
