import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    public enum DefaultRoute2: Hashable, Sendable, JSON.Coded {
        indirect case directInternet(JSON)
        indirect case secureCompute(Vercel.DefaultRoute2.SecureCompute)
        case other(JSON)
    }
}

extension Vercel.DefaultRoute2.SecureCompute {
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

extension Vercel.DefaultRoute2 {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Vercel.has(json, ["directInternet"]) { return .directInternet(try JSON.coder.parse(json: json["directInternet"])) }
                if Vercel.has(json, ["secureCompute"]) { return .secureCompute(try Vercel.DefaultRoute2.SecureCompute.coder.parse(json: json["secureCompute"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .directInternet(let value): .object([("directInternet", try JSON.coder.json(value))])
                case .secureCompute(let value): .object([("secureCompute", try Vercel.DefaultRoute2.SecureCompute.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.DefaultRoute2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureCompute: Hashable, Sendable, JSON.Coded {
        public var networks: [Vercel.DefaultRoute2.SecureCompute.Networks]

        public init(networks: [Vercel.DefaultRoute2.SecureCompute.Networks]) {
            self.networks = networks
        }
    }
}
