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

extension VercelContracts19.V1.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AttackMode: AttackMode.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts19.V1.Security.AttackMode.Request.CreateQuery,
                _ request: VercelContracts19.V1.Security.AttackMode.Request.CreateBody
            ) async throws(Vercel.Failure) -> VercelContracts19.V1.Security.AttackMode.Reply.Create
        }
    }
}

extension VercelContracts19.V1.Security.AttackMode: HTTP.Interface {}

extension VercelContracts19.V1.Security.AttackMode.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/security/attack-mode"
        HTTP.Query.form(VercelContracts19.V1.Security.AttackMode.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts19.V1.Security.AttackMode.Request.CreateBody.self)
    }
}

extension VercelContracts19.V1.Security.AttackMode {
    public enum Request {}
}

extension VercelContracts19.V1.Security.AttackMode.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts19.V1.Security.AttackMode.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case attackModeActiveUntil(VercelContracts19.V1.Security.AttackMode.Request.CreateBody.AttackModeActiveUntil)
        indirect case object(VercelContracts19.V1.Security.AttackMode.Request.CreateBody.Object)
        case other(JSON)
    }
}

extension VercelContracts19.V1.Security.AttackMode {
    public enum Reply {}
}

extension VercelContracts19.V1.Security.AttackMode.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("attackModeEnabled")
        public var attackModeEnabled: Bool
        @Named("attackModeUpdatedAt")
        public var attackModeUpdatedAt: Double

        public init(attackModeEnabled: Bool, attackModeUpdatedAt: Double) {
            self.attackModeEnabled = attackModeEnabled
            self.attackModeUpdatedAt = attackModeUpdatedAt
        }
    }
}

extension VercelContracts19.V1.Security.AttackMode.Request.CreateBody.AttackModeActiveUntil.AttackModeEnabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension VercelContracts19.V1.Security.AttackMode.Request.CreateBody.AttackModeActiveUntil {
    public enum AttackModeEnabled: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts19.V1.Security.AttackMode.Request.CreateBody.Object.AttackModeEnabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(false) else { throw .typeMismatch(expected: "false", got: "another value") }
                return .`false`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(false) }
        )
    }
}

extension VercelContracts19.V1.Security.AttackMode.Request.CreateBody.Object {
    public enum AttackModeEnabled: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension VercelContracts19.V1.Security.AttackMode.Request.CreateBody {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["attackModeEnabled"] == .bool(true) {
                    return .attackModeActiveUntil(try VercelContracts19.V1.Security.AttackMode.Request.CreateBody.AttackModeActiveUntil.coder.parse(json: json))
                }
                if json.isObject && json["attackModeEnabled"] == .bool(false) { return .object(try VercelContracts19.V1.Security.AttackMode.Request.CreateBody.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .attackModeActiveUntil(let value): try VercelContracts19.V1.Security.AttackMode.Request.CreateBody.AttackModeActiveUntil.coder.json(value)
                case .object(let value): try VercelContracts19.V1.Security.AttackMode.Request.CreateBody.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts19.V1.Security.AttackMode.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttackModeActiveUntil: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("attackModeEnabled")
        public let attackModeEnabled: VercelContracts19.V1.Security.AttackMode.Request.CreateBody.AttackModeActiveUntil.AttackModeEnabled
        @Named("attackModeActiveUntil")
        public var attackModeActiveUntil: Double

        public init(projectId: String, attackModeActiveUntil: Double) {
            self.projectId = projectId
            self.attackModeActiveUntil = attackModeActiveUntil
            self.attackModeEnabled = .`true`
        }

        private init(projectId: String, attackModeEnabled: VercelContracts19.V1.Security.AttackMode.Request.CreateBody.AttackModeActiveUntil.AttackModeEnabled, attackModeActiveUntil: Double) {
            self.projectId = projectId
            self.attackModeEnabled = attackModeEnabled
            self.attackModeActiveUntil = attackModeActiveUntil
        }
    }
}

extension VercelContracts19.V1.Security.AttackMode.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("attackModeEnabled")
        public let attackModeEnabled: VercelContracts19.V1.Security.AttackMode.Request.CreateBody.Object.AttackModeEnabled

        public init(projectId: String) {
            self.projectId = projectId
            self.attackModeEnabled = .`false`
        }

        private init(projectId: String, attackModeEnabled: VercelContracts19.V1.Security.AttackMode.Request.CreateBody.Object.AttackModeEnabled) {
            self.projectId = projectId
            self.attackModeEnabled = attackModeEnabled
        }
    }
}
