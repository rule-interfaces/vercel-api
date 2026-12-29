import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterV2: Hashable, Sendable, JSON.Coded {
        public var filter: Vercel.FilterV2.Filter
        public let version: Vercel.FilterV2.Version

        public init(filter: Vercel.FilterV2.Filter) {
            self.filter = filter
            self.version = .v2
        }

        private init(filter: Vercel.FilterV2.Filter, version: Vercel.FilterV2.Version) {
            self.filter = filter
            self.version = version
        }
    }
}

extension Vercel.FilterV2.Filter.Basic.Deployment.Environments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension Vercel.FilterV2.Filter.Basic.Deployment {
    public enum Environments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension Vercel.FilterV2.Filter.Basic.Log.Sources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build": .build
            case "edge": .edge
            case "external": .external
            case "firewall": .firewall
            case "lambda": .lambda
            case "redirect": .redirect
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .build: "build"
        case .edge: "edge"
        case .external: "external"
        case .firewall: "firewall"
        case .lambda: "lambda"
        case .redirect: "redirect"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension Vercel.FilterV2.Filter.Basic.Log {
    public enum Sources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case build
        case edge
        case external
        case firewall
        case lambda
        case redirect
        case `static`
        case other(String)
    }
}

extension Vercel.FilterV2.Filter.Basic.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.FilterV2.Filter.Basic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        public var environments: [Vercel.FilterV2.Filter.Basic.Deployment.Environments]?

        public init(environments: [Vercel.FilterV2.Filter.Basic.Deployment.Environments]? = nil) {
            self.environments = environments
        }
    }
}

extension Vercel.FilterV2.Filter.Basic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Log: Hashable, Sendable, JSON.Coded {
        @Named("legacy_excludeCachedStaticAssetLogs")
        public var legacyExcludeCachedStaticAssetLogs: Bool?
        public var sources: [Vercel.FilterV2.Filter.Basic.Log.Sources]?

        public init(legacyExcludeCachedStaticAssetLogs: Bool? = nil, sources: [Vercel.FilterV2.Filter.Basic.Log.Sources]? = nil) {
            self.legacyExcludeCachedStaticAssetLogs = legacyExcludeCachedStaticAssetLogs
            self.sources = sources
        }
    }
}

extension Vercel.FilterV2.Filter.Basic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?

        public init(ids: [String]? = nil) {
            self.ids = ids
        }
    }
}

extension Vercel.FilterV2.Filter.Basic {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basic
    }
}

extension Vercel.FilterV2.Filter.Odata.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.FilterV2.Filter.Odata {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case odata
    }
}

extension Vercel.FilterV2.Filter.Kql.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.FilterV2.Filter.Kql {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case kql
    }
}

extension Vercel.FilterV2.Filter {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("odata") { return .odata(try Vercel.FilterV2.Filter.Odata.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("kql") { return .kql(try Vercel.FilterV2.Filter.Kql.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("basic") { return .basic(try Vercel.FilterV2.Filter.Basic.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .basic(let value): try Vercel.FilterV2.Filter.Basic.coder.json(value)
                case .odata(let value): try Vercel.FilterV2.Filter.Odata.coder.json(value)
                case .kql(let value): try Vercel.FilterV2.Filter.Kql.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.FilterV2.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Basic: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.FilterV2.Filter.Basic.TypeValue
        public var deployment: Vercel.FilterV2.Filter.Basic.Deployment?
        public var log: Vercel.FilterV2.Filter.Basic.Log?
        public var project: Vercel.FilterV2.Filter.Basic.Project?

        public init(deployment: Vercel.FilterV2.Filter.Basic.Deployment? = nil, log: Vercel.FilterV2.Filter.Basic.Log? = nil, project: Vercel.FilterV2.Filter.Basic.Project? = nil) {
            self.deployment = deployment
            self.log = log
            self.project = project
            self.type = .basic
        }

        private init(
            type: Vercel.FilterV2.Filter.Basic.TypeValue,
            deployment: Vercel.FilterV2.Filter.Basic.Deployment?,
            log: Vercel.FilterV2.Filter.Basic.Log?,
            project: Vercel.FilterV2.Filter.Basic.Project?
        ) {
            self.type = type
            self.deployment = deployment
            self.log = log
            self.project = project
        }
    }
}

extension Vercel.FilterV2.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Odata: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: Vercel.FilterV2.Filter.Odata.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .odata
        }

        private init(text: String, type: Vercel.FilterV2.Filter.Odata.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension Vercel.FilterV2.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kql: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: Vercel.FilterV2.Filter.Kql.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .kql
        }

        private init(text: String, type: Vercel.FilterV2.Filter.Kql.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension Vercel.FilterV2.Version {
    public var description: String { rawValue }
}

extension Vercel.FilterV2 {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case basic(Vercel.FilterV2.Filter.Basic)
        indirect case odata(Vercel.FilterV2.Filter.Odata)
        indirect case kql(Vercel.FilterV2.Filter.Kql)
        case other(JSON)
    }
}

extension Vercel.FilterV2 {
    public enum Version: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2
    }
}
