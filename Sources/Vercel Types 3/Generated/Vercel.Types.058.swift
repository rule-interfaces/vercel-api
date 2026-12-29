import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    @Coded(keys: .snake)
    public struct GetMicrofrontendsConfigReply: Hashable, Sendable, JSON.Coded {
        public var config: Vercel.GetMicrofrontendsConfigReply.Config?

        public init(config: Vercel.GetMicrofrontendsConfigReply.Config? = nil) {
            self.config = config
        }
    }
}

extension Vercel.GetMicrofrontendsConfigReply.Config.Applications {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["development", "projectId"]) { return .object(try Vercel.GetMicrofrontendsConfigReply.Config.Applications.Object.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["projectId", "routing"]) { return .routing(try Vercel.GetMicrofrontendsConfigReply.Config.Applications.Routing.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.GetMicrofrontendsConfigReply.Config.Applications.Object.coder.json(value)
                case .routing(let value): try Vercel.GetMicrofrontendsConfigReply.Config.Applications.Routing.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.GetMicrofrontendsConfigReply.Config.Applications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var development: Vercel.Development
        @Named("projectId")
        public var projectId: String
        @Named("packageName")
        public var packageName: String?

        public init(development: Vercel.Development, projectId: String, packageName: String? = nil) {
            self.development = development
            self.projectId = projectId
            self.packageName = packageName
        }
    }
}

extension Vercel.GetMicrofrontendsConfigReply.Config.Applications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Routing: Hashable, Sendable, JSON.Coded {
        public var routing: [Vercel.Routing]
        @Named("projectId")
        public var projectId: String
        @Named("assetPrefix")
        public var assetPrefix: String?
        public var development: Vercel.Development2?
        @Named("packageName")
        public var packageName: String?

        public init(routing: [Vercel.Routing], projectId: String, assetPrefix: String? = nil, development: Vercel.Development2? = nil, packageName: String? = nil) {
            self.routing = routing
            self.projectId = projectId
            self.assetPrefix = assetPrefix
            self.development = development
            self.packageName = packageName
        }
    }
}

extension Vercel.GetMicrofrontendsConfigReply.Config {
    public enum Applications: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.GetMicrofrontendsConfigReply.Config.Applications.Object)
        indirect case routing(Vercel.GetMicrofrontendsConfigReply.Config.Applications.Routing)
        case other(JSON)
    }
}

extension Vercel.GetMicrofrontendsConfigReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var applications: [String: Vercel.GetMicrofrontendsConfigReply.Config.Applications]
        @Named("$schema")
        public var schema: String?
        public var options: Vercel.Options3?
        public var version: String?

        public init(applications: [String: Vercel.GetMicrofrontendsConfigReply.Config.Applications], schema: String? = nil, options: Vercel.Options3? = nil, version: String? = nil) {
            self.applications = applications
            self.schema = schema
            self.options = options
            self.version = version
        }
    }
}
