import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    public enum DefaultRoute: Hashable, Sendable, JSON.Coded {
        indirect case directInternet(Vercel.DefaultRoute.DirectInternet)
        indirect case secureCompute(Vercel.DefaultRoute.SecureCompute)
        case other(JSON)
    }
}

extension Vercel.DefaultRoute.SecureCompute.SecureComputeValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Networks: Hashable, Sendable, JSON.Coded {
        @Named("networkId")
        public var networkId: String
        public var region: String

        public init(networkId: String, region: String) {
            self.networkId = networkId
            self.region = region
        }
    }
}

extension Vercel.DefaultRoute.SecureCompute {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureComputeValue: Hashable, Sendable, JSON.Coded {
        public var networks: [Vercel.DefaultRoute.SecureCompute.SecureComputeValue.Networks]

        public init(networks: [Vercel.DefaultRoute.SecureCompute.SecureComputeValue.Networks]) {
            self.networks = networks
        }
    }
}

extension Vercel.DefaultRoute {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["directInternet"]) { return .directInternet(try Vercel.DefaultRoute.DirectInternet.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["secureCompute"]) { return .secureCompute(try Vercel.DefaultRoute.SecureCompute.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .directInternet(let value): try Vercel.DefaultRoute.DirectInternet.coder.json(value)
                case .secureCompute(let value): try Vercel.DefaultRoute.SecureCompute.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.DefaultRoute {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectInternet: Hashable, Sendable, JSON.Coded {
        @Named("directInternet")
        public var directInternet: JSON

        public init(directInternet: JSON) {
            self.directInternet = directInternet
        }
    }
}

extension Vercel.DefaultRoute {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureCompute: Hashable, Sendable, JSON.Coded {
        @Named("secureCompute")
        public var secureCompute: Vercel.DefaultRoute.SecureCompute.SecureComputeValue

        public init(secureCompute: Vercel.DefaultRoute.SecureCompute.SecureComputeValue) {
            self.secureCompute = secureCompute
        }
    }
}
