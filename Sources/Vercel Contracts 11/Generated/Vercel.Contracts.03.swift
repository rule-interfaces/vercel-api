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

extension VercelContracts11.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            func update(
                domain: String,
                _ query: VercelContracts11.V3.Domains.Request.UpdateQuery,
                _ request: VercelContracts11.V3.Domains.Request.UpdateBody
            ) async throws(Vercel.Failure) -> VercelContracts11.V3.Domains.Reply.Update
        }
    }
}

extension VercelContracts11.V3.Domains: HTTP.Interface {}

extension VercelContracts11.V3.Domains.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/domains"
        \.domain
        HTTP.Query.form(VercelContracts11.V3.Domains.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts11.V3.Domains.Request.UpdateBody.self)
    }
}

extension VercelContracts11.V3.Domains {
    public enum Request {}
}

extension VercelContracts11.V3.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts11.V3.Domains.Request {
    public enum UpdateBody: Hashable, Sendable, JSON.Coded {
        indirect case renew(VercelContracts11.V3.Domains.Request.UpdateBody.Renew)
        indirect case destination(VercelContracts11.V3.Domains.Request.UpdateBody.Destination)
        case other(JSON)
    }
}

extension VercelContracts11.V3.Domains {
    public enum Reply {}
}

extension VercelContracts11.V3.Domains.Reply {
    public enum Update: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts11.V3.Domains.Reply.Update.Object)
        indirect case token(VercelContracts11.V3.Domains.Reply.Update.Token)
        indirect case echMode(VercelContracts11.V3.Domains.Reply.Update.EchMode)
        case other(JSON)
    }
}

extension VercelContracts11.V3.Domains.Request.UpdateBody.Renew.EchMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Domains.Request.UpdateBody.Renew {
    public enum EchMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case other(String)
    }
}

extension VercelContracts11.V3.Domains.Request.UpdateBody {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .renew(try VercelContracts11.V3.Domains.Request.UpdateBody.Renew.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .destination(try VercelContracts11.V3.Domains.Request.UpdateBody.Destination.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .renew(let value): try VercelContracts11.V3.Domains.Request.UpdateBody.Renew.coder.json(value)
                case .destination(let value): try VercelContracts11.V3.Domains.Request.UpdateBody.Destination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V3.Domains.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Renew: Hashable, Sendable, JSON.Coded {
        public var op: String?
        public var renew: Bool?
        @Named("customNameservers")
        public var customNameservers: [String]?
        public var zone: Bool?
        @Named("echMode")
        public var echMode: VercelContracts11.V3.Domains.Request.UpdateBody.Renew.EchMode?

        public init(op: String? = nil, renew: Bool? = nil, customNameservers: [String]? = nil, zone: Bool? = nil, echMode: VercelContracts11.V3.Domains.Request.UpdateBody.Renew.EchMode? = nil) {
            self.op = op
            self.renew = renew
            self.customNameservers = customNameservers
            self.zone = zone
            self.echMode = echMode
        }
    }
}

extension VercelContracts11.V3.Domains.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Destination: Hashable, Sendable, JSON.Coded {
        public var op: String?
        public var destination: String?

        public init(op: String? = nil, destination: String? = nil) {
            self.op = op
            self.destination = destination
        }
    }
}

extension VercelContracts11.V3.Domains.Reply.Update.EchMode.EchModeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Domains.Reply.Update.EchMode {
    public enum EchModeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts11.V3.Domains.Reply.Update {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["moved", "token"]) { return .token(try VercelContracts11.V3.Domains.Reply.Update.Token.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["moved"]) { return .object(try VercelContracts11.V3.Domains.Reply.Update.Object.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["echMode"]) { return .echMode(try VercelContracts11.V3.Domains.Reply.Update.EchMode.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts11.V3.Domains.Reply.Update.Object.coder.json(value)
                case .token(let value): try VercelContracts11.V3.Domains.Reply.Update.Token.coder.json(value)
                case .echMode(let value): try VercelContracts11.V3.Domains.Reply.Update.EchMode.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V3.Domains.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var moved: Bool

        public init(moved: Bool) {
            self.moved = moved
        }
    }
}

extension VercelContracts11.V3.Domains.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Token: Hashable, Sendable, JSON.Coded {
        public var moved: Bool
        public var token: String

        public init(moved: Bool, token: String) {
            self.moved = moved
            self.token = token
        }
    }
}

extension VercelContracts11.V3.Domains.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EchMode: Hashable, Sendable, JSON.Coded {
        @Named("echMode")
        public var echMode: VercelContracts11.V3.Domains.Reply.Update.EchMode.EchModeValue
        @Named("customNameservers")
        public var customNameservers: [String]?
        public var renew: Bool?
        public var zone: Bool?

        public init(echMode: VercelContracts11.V3.Domains.Reply.Update.EchMode.EchModeValue, customNameservers: [String]? = nil, renew: Bool? = nil, zone: Bool? = nil) {
            self.echMode = echMode
            self.customNameservers = customNameservers
            self.renew = renew
            self.zone = zone
        }
    }
}
