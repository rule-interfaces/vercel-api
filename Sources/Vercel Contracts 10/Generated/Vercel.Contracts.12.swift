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

extension VercelContracts10.V8.Artifacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(_ query: VercelContracts10.V8.Artifacts.Status.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts10.V8.Artifacts.Status.Reply.Get
        }
    }
}

extension VercelContracts10.V8.Artifacts.Status: HTTP.Interface {}

extension VercelContracts10.V8.Artifacts.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v8/artifacts/status"
        HTTP.Query.form(VercelContracts10.V8.Artifacts.Status.Request.GetQuery.self)
    }
}

extension VercelContracts10.V8.Artifacts.Status {
    public enum Request {}
}

extension VercelContracts10.V8.Artifacts.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.V8.Artifacts.Status {
    public enum Reply {}
}

extension VercelContracts10.V8.Artifacts.Status.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts10.V8.Artifacts.Status.Reply.Get.Object)
        indirect case object2(VercelContracts10.V8.Artifacts.Status.Reply.Get.Object2)
        indirect case readOnly(VercelContracts10.V8.Artifacts.Status.Reply.Get.ReadOnly)
        case other(JSON)
    }
}

extension VercelContracts10.V8.Artifacts.Status.Reply.Get.Object2.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            case "over_limit": .overLimit
            case "paused": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .overLimit: "over_limit"
        case .paused: "paused"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V8.Artifacts.Status.Reply.Get.Object2 {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case overLimit
        case paused
        case other(String)
    }
}

extension VercelContracts10.V8.Artifacts.Status.Reply.Get.ReadOnly.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            case "over_limit": .overLimit
            case "paused": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .overLimit: "over_limit"
        case .paused: "paused"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V8.Artifacts.Status.Reply.Get.ReadOnly {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case overLimit
        case paused
        case other(String)
    }
}

extension VercelContracts10.V8.Artifacts.Status.Reply.Get {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["status"]) {
                    do throws(JSON.Error) {
                        return .object(try VercelContracts10.V8.Artifacts.Status.Reply.Get.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["status"]) {
                    do throws(JSON.Error) {
                        return .object2(try VercelContracts10.V8.Artifacts.Status.Reply.Get.Object2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["status"]) { return .readOnly(try VercelContracts10.V8.Artifacts.Status.Reply.Get.ReadOnly.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts10.V8.Artifacts.Status.Reply.Get.Object.coder.json(value)
                case .object2(let value): try VercelContracts10.V8.Artifacts.Status.Reply.Get.Object2.coder.json(value)
                case .readOnly(let value): try VercelContracts10.V8.Artifacts.Status.Reply.Get.ReadOnly.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V8.Artifacts.Status.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var status: String

        public init(status: String) {
            self.status = status
        }
    }
}

extension VercelContracts10.V8.Artifacts.Status.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var status: VercelContracts10.V8.Artifacts.Status.Reply.Get.Object2.Status

        public init(status: VercelContracts10.V8.Artifacts.Status.Reply.Get.Object2.Status) {
            self.status = status
        }
    }
}

extension VercelContracts10.V8.Artifacts.Status.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReadOnly: Hashable, Sendable, JSON.Coded {
        public var status: VercelContracts10.V8.Artifacts.Status.Reply.Get.ReadOnly.Status
        @Named("readOnly")
        public var readOnly: Bool?

        public init(status: VercelContracts10.V8.Artifacts.Status.Reply.Get.ReadOnly.Status, readOnly: Bool? = nil) {
            self.status = status
            self.readOnly = readOnly
        }
    }
}
