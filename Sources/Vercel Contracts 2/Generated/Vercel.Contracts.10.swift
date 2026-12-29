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

extension VercelContracts2.V1.Projects.RollingRelease {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Billing: Billing.Interface, Sendable {
        public protocol Interface {
            func get(
                idOrName: String,
                _ query: VercelContracts2.V1.Projects.RollingRelease.Billing.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get
        }
    }
}

extension VercelContracts2.V1.Projects.RollingRelease.Billing: HTTP.Interface {}

extension VercelContracts2.V1.Projects.RollingRelease.Billing.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "rolling-release/billing"
        HTTP.Query.form(VercelContracts2.V1.Projects.RollingRelease.Billing.Request.GetQuery.self)
    }
}

extension VercelContracts2.V1.Projects.RollingRelease.Billing {
    public enum Request {}
}

extension VercelContracts2.V1.Projects.RollingRelease.Billing.Request {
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

extension VercelContracts2.V1.Projects.RollingRelease.Billing {
    public enum Reply {}
}

extension VercelContracts2.V1.Projects.RollingRelease.Billing.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case planNotSupported(VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.PlanNotSupported)
        indirect case unlimitedSlots(VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.UnlimitedSlots)
        indirect case noAvailableSlots(VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.NoAvailableSlots)
        indirect case availableSlots(VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.AvailableSlots)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.PlanNotSupported.Reason {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.PlanNotSupported {
    public enum Reason: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case planNotSupported = "plan_not_supported"
    }
}

extension VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.UnlimitedSlots.AvailableSlots {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.UnlimitedSlots.Reason {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.UnlimitedSlots {
    public enum AvailableSlots: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unlimited
    }
}

extension VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.UnlimitedSlots {
    public enum Reason: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unlimitedSlots = "unlimited_slots"
    }
}

extension VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.NoAvailableSlots.Reason {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.NoAvailableSlots {
    public enum Reason: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noAvailableSlots = "no_available_slots"
    }
}

extension VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.AvailableSlots.Reason {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.AvailableSlots {
    public enum Reason: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case availableSlots = "available_slots"
    }
}

extension VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["availableSlots"] == .string("unlimited") && json["reason"] == .string("unlimited_slots") {
                    return .unlimitedSlots(try VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.UnlimitedSlots.coder.parse(json: json))
                }
                if json.isObject && json["reason"] == .string("no_available_slots") {
                    return .noAvailableSlots(try VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.NoAvailableSlots.coder.parse(json: json))
                }
                if json.isObject && json["reason"] == .string("plan_not_supported") {
                    return .planNotSupported(try VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.PlanNotSupported.coder.parse(json: json))
                }
                if json.isObject && json["reason"] == .string("available_slots") {
                    return .availableSlots(try VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.AvailableSlots.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .planNotSupported(let value): try VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.PlanNotSupported.coder.json(value)
                case .unlimitedSlots(let value): try VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.UnlimitedSlots.coder.json(value)
                case .noAvailableSlots(let value): try VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.NoAvailableSlots.coder.json(value)
                case .availableSlots(let value): try VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.AvailableSlots.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlanNotSupported: Hashable, Sendable, JSON.Coded {
        @Named("availableSlots")
        public var availableSlots: Double
        public var message: String
        public let reason: VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.PlanNotSupported.Reason

        public init(availableSlots: Double, message: String) {
            self.availableSlots = availableSlots
            self.message = message
            self.reason = .planNotSupported
        }

        private init(availableSlots: Double, message: String, reason: VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.PlanNotSupported.Reason) {
            self.availableSlots = availableSlots
            self.message = message
            self.reason = reason
        }
    }
}

extension VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnlimitedSlots: Hashable, Sendable, JSON.Coded {
        @Named("availableSlots")
        public let availableSlots: VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.UnlimitedSlots.AvailableSlots
        public var message: String
        public let reason: VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.UnlimitedSlots.Reason

        public init(message: String) {
            self.message = message
            self.availableSlots = .unlimited
            self.reason = .unlimitedSlots
        }

        private init(
            availableSlots: VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.UnlimitedSlots.AvailableSlots,
            message: String,
            reason: VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.UnlimitedSlots.Reason
        ) {
            self.availableSlots = availableSlots
            self.message = message
            self.reason = reason
        }
    }
}

extension VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NoAvailableSlots: Hashable, Sendable, JSON.Coded {
        @Named("availableSlots")
        public var availableSlots: Double
        @Named("enabledProjects")
        public var enabledProjects: [String]
        public var message: String
        public let reason: VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.NoAvailableSlots.Reason

        public init(availableSlots: Double, enabledProjects: [String], message: String) {
            self.availableSlots = availableSlots
            self.enabledProjects = enabledProjects
            self.message = message
            self.reason = .noAvailableSlots
        }

        private init(availableSlots: Double, enabledProjects: [String], message: String, reason: VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.NoAvailableSlots.Reason) {
            self.availableSlots = availableSlots
            self.enabledProjects = enabledProjects
            self.message = message
            self.reason = reason
        }
    }
}

extension VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailableSlots: Hashable, Sendable, JSON.Coded {
        @Named("availableSlots")
        public var availableSlots: Double
        public var message: String
        public let reason: VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.AvailableSlots.Reason

        public init(availableSlots: Double, message: String) {
            self.availableSlots = availableSlots
            self.message = message
            self.reason = .availableSlots
        }

        private init(availableSlots: Double, message: String, reason: VercelContracts2.V1.Projects.RollingRelease.Billing.Reply.Get.AvailableSlots.Reason) {
            self.availableSlots = availableSlots
            self.message = message
            self.reason = reason
        }
    }
}
