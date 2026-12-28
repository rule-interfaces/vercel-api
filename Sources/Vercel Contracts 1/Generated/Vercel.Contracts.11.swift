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

extension VercelContracts1.V1.Projects.RollingRelease {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            func get(
                idOrName: String,
                _ query: VercelContracts1.V1.Projects.RollingRelease.Config.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Get
            func update(
                idOrName: String,
                _ query: VercelContracts1.V1.Projects.RollingRelease.Config.Request.UpdateQuery
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Update
            func delete(
                idOrName: String,
                _ query: VercelContracts1.V1.Projects.RollingRelease.Config.Request.DeleteQuery
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Delete
        }
    }
}

extension VercelContracts1.V1.Projects.RollingRelease.Config: HTTP.Interface {}

extension VercelContracts1.V1.Projects.RollingRelease.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "rolling-release/config"
        HTTP.Query.form(VercelContracts1.V1.Projects.RollingRelease.Config.Request.GetQuery.self)
    }
}

extension VercelContracts1.V1.Projects.RollingRelease.Config.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.idOrName
        "rolling-release/config"
        HTTP.Query.form(VercelContracts1.V1.Projects.RollingRelease.Config.Request.UpdateQuery.self)
    }
}

extension VercelContracts1.V1.Projects.RollingRelease.Config.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.idOrName
        "rolling-release/config"
        HTTP.Query.form(VercelContracts1.V1.Projects.RollingRelease.Config.Request.DeleteQuery.self)
    }
}

extension VercelContracts1.V1.Projects.RollingRelease.Config {
    public enum Request {}
}

extension VercelContracts1.V1.Projects.RollingRelease.Config.Request {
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

extension VercelContracts1.V1.Projects.RollingRelease.Config.Request {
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

extension VercelContracts1.V1.Projects.RollingRelease.Config.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Projects.RollingRelease.Config {
    public enum Reply {}
}

extension VercelContracts1.V1.Projects.RollingRelease.Config.Reply {
    @Coded(keys: .snake)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("rollingRelease")
        public var rollingRelease: VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Get.RollingRelease?

        public init(rollingRelease: VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Get.RollingRelease? = nil) {
            self.rollingRelease = rollingRelease
        }
    }
}

extension VercelContracts1.V1.Projects.RollingRelease.Config.Reply {
    public enum Update: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Update.Object)
        indirect case object2(VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Update.Object2)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.RollingRelease.Config.Reply {
    @Coded(keys: .snake)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("rollingRelease")
        public var rollingRelease: JSON?

        public init(rollingRelease: JSON? = nil) {
            self.rollingRelease = rollingRelease
        }
    }
}

extension VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Get.RollingRelease {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stages: Hashable, Sendable, JSON.Coded {
        @Named("targetPercentage")
        public var targetPercentage: Double
        public var duration: Double?
        @Named("linearShift")
        public var linearShift: Bool?
        @Named("requireApproval")
        public var requireApproval: Bool?

        public init(targetPercentage: Double, duration: Double? = nil, linearShift: Bool? = nil, requireApproval: Bool? = nil) {
            self.targetPercentage = targetPercentage
            self.duration = duration
            self.linearShift = linearShift
            self.requireApproval = requireApproval
        }
    }
}

extension VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollingRelease: Hashable, Sendable, JSON.Coded {
        public var target: String
        @Named("canaryResponseHeader")
        public var canaryResponseHeader: Bool?
        public var stages: [VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Get.RollingRelease.Stages]?

        public init(target: String, canaryResponseHeader: Bool? = nil, stages: [VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Get.RollingRelease.Stages]? = nil) {
            self.target = target
            self.canaryResponseHeader = canaryResponseHeader
            self.stages = stages
        }
    }
}

extension VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Update.Object2.RollingRelease {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stages: Hashable, Sendable, JSON.Coded {
        @Named("targetPercentage")
        public var targetPercentage: Double
        public var duration: Double?
        @Named("linearShift")
        public var linearShift: Bool?
        @Named("requireApproval")
        public var requireApproval: Bool?

        public init(targetPercentage: Double, duration: Double? = nil, linearShift: Bool? = nil, requireApproval: Bool? = nil) {
            self.targetPercentage = targetPercentage
            self.duration = duration
            self.linearShift = linearShift
            self.requireApproval = requireApproval
        }
    }
}

extension VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Update.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollingRelease: Hashable, Sendable, JSON.Coded {
        public var stages: [VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Update.Object2.RollingRelease.Stages]?

        public init(stages: [VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Update.Object2.RollingRelease.Stages]? = nil) {
            self.stages = stages
        }
    }
}

extension VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Update {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .object(try VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Update.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .object2(try VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Update.Object2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Update.Object.coder.json(value)
                case .object2(let value): try VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Update.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Update {
    @Coded(keys: .snake)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("rollingRelease")
        public var rollingRelease: JSON?

        public init(rollingRelease: JSON? = nil) {
            self.rollingRelease = rollingRelease
        }
    }
}

extension VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Update {
    @Coded(keys: .snake)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        @Named("rollingRelease")
        public var rollingRelease: VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Update.Object2.RollingRelease?

        public init(rollingRelease: VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Update.Object2.RollingRelease? = nil) {
            self.rollingRelease = rollingRelease
        }
    }
}
