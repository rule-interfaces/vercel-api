import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts1.V1.Deployments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FeatureFlags: FeatureFlags.Interface, Sendable {
        public protocol Interface {
            func list(
                deploymentId: String,
                _ query: VercelContracts1.V1.Deployments.FeatureFlags.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Deployments.FeatureFlags.Reply.List
        }
    }
}

extension VercelContracts1.V1.Deployments.FeatureFlags: HTTP.Interface {}

extension VercelContracts1.V1.Deployments.FeatureFlags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/deployments"
        \.deploymentId
        "feature-flags"
        HTTP.Query.form(VercelContracts1.V1.Deployments.FeatureFlags.Request.ListQuery.self)
    }
}

extension VercelContracts1.V1.Deployments.FeatureFlags {
    public enum Request {}
}

extension VercelContracts1.V1.Deployments.FeatureFlags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Deployments.FeatureFlags {
    public enum Reply {}
}

extension VercelContracts1.V1.Deployments.FeatureFlags.Reply {
    @Coded(keys: .snake)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var flags: [VercelContracts1.V1.Deployments.FeatureFlags.Reply.List.Flags]
        public var status: VercelContracts1.V1.Deployments.FeatureFlags.Reply.List.Status?

        public init(flags: [VercelContracts1.V1.Deployments.FeatureFlags.Reply.List.Flags], status: VercelContracts1.V1.Deployments.FeatureFlags.Reply.List.Status? = nil) {
            self.flags = flags
            self.status = status
        }
    }
}

extension VercelContracts1.V1.Deployments.FeatureFlags.Reply.List.Flags.DefaultValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .object(let value): try JSON.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Deployments.FeatureFlags.Reply.List.Flags.Options.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .object(let value): try JSON.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Deployments.FeatureFlags.Reply.List.Flags.Options {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([JSON])
        indirect case object(JSON)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Deployments.FeatureFlags.Reply.List.Flags.Origin {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["provider"]) { return .object(try VercelContracts1.V1.Deployments.FeatureFlags.Reply.List.Flags.Origin.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts1.V1.Deployments.FeatureFlags.Reply.List.Flags.Origin.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Deployments.FeatureFlags.Reply.List.Flags.Origin {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var provider: String

        public init(provider: String) {
            self.provider = provider
        }
    }
}

extension VercelContracts1.V1.Deployments.FeatureFlags.Reply.List.Flags {
    public enum DefaultValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([JSON])
        indirect case object(JSON)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Deployments.FeatureFlags.Reply.List.Flags {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var label: String?
        public var value: VercelContracts1.V1.Deployments.FeatureFlags.Reply.List.Flags.Options.Value?

        public init(label: String? = nil, value: VercelContracts1.V1.Deployments.FeatureFlags.Reply.List.Flags.Options.Value? = nil) {
            self.label = label
            self.value = value
        }
    }
}

extension VercelContracts1.V1.Deployments.FeatureFlags.Reply.List.Flags {
    public enum Origin: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts1.V1.Deployments.FeatureFlags.Reply.List.Flags.Origin.Object)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Deployments.FeatureFlags.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Flags: Hashable, Sendable, JSON.Coded {
        public var slug: String
        @Named("defaultValue")
        public var defaultValue: VercelContracts1.V1.Deployments.FeatureFlags.Reply.List.Flags.DefaultValue?
        public var description: String?
        public var options: [VercelContracts1.V1.Deployments.FeatureFlags.Reply.List.Flags.Options]?
        public var origin: VercelContracts1.V1.Deployments.FeatureFlags.Reply.List.Flags.Origin?
        @Named("projectMismatch")
        public var projectMismatch: Bool?

        public init(
            slug: String,
            defaultValue: VercelContracts1.V1.Deployments.FeatureFlags.Reply.List.Flags.DefaultValue? = nil,
            description: String? = nil,
            options: [VercelContracts1.V1.Deployments.FeatureFlags.Reply.List.Flags.Options]? = nil,
            origin: VercelContracts1.V1.Deployments.FeatureFlags.Reply.List.Flags.Origin? = nil,
            projectMismatch: Bool? = nil
        ) {
            self.slug = slug
            self.defaultValue = defaultValue
            self.description = description
            self.options = options
            self.origin = origin
            self.projectMismatch = projectMismatch
        }
    }
}

extension VercelContracts1.V1.Deployments.FeatureFlags.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Status: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("deploymentId")
        public var deploymentId: String
        @Named("flagCount")
        public var flagCount: Double
        @Named("projectId")
        public var projectId: String
        @Named("responseStatus")
        public var responseStatus: Double

        public init(createdAt: Double, deploymentId: String, flagCount: Double, projectId: String, responseStatus: Double) {
            self.createdAt = createdAt
            self.deploymentId = deploymentId
            self.flagCount = flagCount
            self.projectId = projectId
            self.responseStatus = responseStatus
        }
    }
}
