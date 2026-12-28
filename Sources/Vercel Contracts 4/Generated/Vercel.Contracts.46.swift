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

extension VercelContracts4.V1.Security.Firewall {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AttackStatus: AttackStatus.Interface, Sendable {
        public protocol Interface {
            func get(_ query: VercelContracts4.V1.Security.Firewall.AttackStatus.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts4.V1.Security.Firewall.AttackStatus.Reply.Get
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.AttackStatus: HTTP.Interface {}

extension VercelContracts4.V1.Security.Firewall.AttackStatus.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/security/firewall/attack-status"
        HTTP.Query.form(VercelContracts4.V1.Security.Firewall.AttackStatus.Request.GetQuery.self)
    }
}

extension VercelContracts4.V1.Security.Firewall.AttackStatus {
    public enum Request {}
}

extension VercelContracts4.V1.Security.Firewall.AttackStatus.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        public var since: Double?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String, since: Double? = nil, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.since = since
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.AttackStatus {
    public enum Reply {}
}

extension VercelContracts4.V1.Security.Firewall.AttackStatus.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var anomalies: [VercelContracts4.V1.Security.Firewall.AttackStatus.Reply.Get.Anomalies]

        public init(anomalies: [VercelContracts4.V1.Security.Firewall.AttackStatus.Reply.Get.Anomalies]) {
            self.anomalies = anomalies
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.AttackStatus.Reply.Get.Anomalies.AffectedHostMap {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnomalyAlerts: Hashable, Sendable, JSON.Coded {
        public var atMinute: String
        public var avgRequests: Double
        public var stddevRequests: Double
        public var totalRequestsMinute: Double
        public var zscore: Double

        public init(atMinute: String, avgRequests: Double, stddevRequests: Double, totalRequestsMinute: Double, zscore: Double) {
            self.atMinute = atMinute
            self.avgRequests = avgRequests
            self.stddevRequests = stddevRequests
            self.totalRequestsMinute = totalRequestsMinute
            self.zscore = zscore
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.AttackStatus.Reply.Get.Anomalies.AffectedHostMap {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DdosAlerts: Hashable, Sendable, JSON.Coded {
        @Named("atMinute")
        public var atMinute: String
        @Named("totalReqs")
        public var totalReqs: Double

        public init(atMinute: String, totalReqs: Double) {
            self.atMinute = atMinute
            self.totalReqs = totalReqs
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.AttackStatus.Reply.Get.Anomalies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AffectedHostMap: Hashable, Sendable, JSON.Coded {
        @Named("anomalyAlerts")
        public var anomalyAlerts: [String: VercelContracts4.V1.Security.Firewall.AttackStatus.Reply.Get.Anomalies.AffectedHostMap.AnomalyAlerts]?
        @Named("ddosAlerts")
        public var ddosAlerts: [String: VercelContracts4.V1.Security.Firewall.AttackStatus.Reply.Get.Anomalies.AffectedHostMap.DdosAlerts]?

        public init(
            anomalyAlerts: [String: VercelContracts4.V1.Security.Firewall.AttackStatus.Reply.Get.Anomalies.AffectedHostMap.AnomalyAlerts]? = nil,
            ddosAlerts: [String: VercelContracts4.V1.Security.Firewall.AttackStatus.Reply.Get.Anomalies.AffectedHostMap.DdosAlerts]? = nil
        ) {
            self.anomalyAlerts = anomalyAlerts
            self.ddosAlerts = ddosAlerts
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.AttackStatus.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Anomalies: Hashable, Sendable, JSON.Coded {
        @Named("affectedHostMap")
        public var affectedHostMap: [String: VercelContracts4.V1.Security.Firewall.AttackStatus.Reply.Get.Anomalies.AffectedHostMap]
        @Named("atMinute")
        public var atMinute: Double
        @Named("ownerId")
        public var ownerId: String
        @Named("projectId")
        public var projectId: String
        @Named("startTime")
        public var startTime: Double
        @Named("endTime")
        public var endTime: Double?
        public var state: String?

        public init(
            affectedHostMap: [String: VercelContracts4.V1.Security.Firewall.AttackStatus.Reply.Get.Anomalies.AffectedHostMap],
            atMinute: Double,
            ownerId: String,
            projectId: String,
            startTime: Double,
            endTime: Double? = nil,
            state: String? = nil
        ) {
            self.affectedHostMap = affectedHostMap
            self.atMinute = atMinute
            self.ownerId = ownerId
            self.projectId = projectId
            self.startTime = startTime
            self.endTime = endTime
            self.state = state
        }
    }
}
