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

extension VercelContracts11.V6.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            func get(domain: String, _ query: VercelContracts11.V6.Domains.Config.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts11.V6.Domains.Config.Reply.Get
        }
    }
}

extension VercelContracts11.V6.Domains.Config: HTTP.Interface {}

extension VercelContracts11.V6.Domains.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v6/domains"
        \.domain
        "config"
        HTTP.Query.form(VercelContracts11.V6.Domains.Config.Request.GetQuery.self)
    }
}

extension VercelContracts11.V6.Domains.Config {
    public enum Request {}
}

extension VercelContracts11.V6.Domains.Config.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("projectIdOrName")
        public var projectIdOrName: String?
        public var strict: VercelContracts11.V6.Domains.Config.Request.GetQuery.Strict?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectIdOrName: String? = nil, strict: VercelContracts11.V6.Domains.Config.Request.GetQuery.Strict? = nil, teamId: String? = nil, slug: String? = nil) {
            self.projectIdOrName = projectIdOrName
            self.strict = strict
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts11.V6.Domains.Config {
    public enum Reply {}
}

extension VercelContracts11.V6.Domains.Config.Reply {
    @Coded(keys: .snake)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("acceptedChallenges")
        public var acceptedChallenges: [VercelContracts11.V6.Domains.Config.Reply.Get.AcceptedChallenges]
        @Named("recommendedCNAME")
        public var recommendedCname: [VercelContracts11.V6.Domains.Config.Reply.Get.RecommendedCNAME]
        @Named("recommendedIPv4")
        public var recommendedIpv4: [VercelContracts11.V6.Domains.Config.Reply.Get.RecommendedIPv4]
        public var misconfigured: Bool
        @Named("configuredBy")
        public var configuredBy: VercelContracts11.V6.Domains.Config.Reply.Get.ConfiguredBy?

        public init(
            acceptedChallenges: [VercelContracts11.V6.Domains.Config.Reply.Get.AcceptedChallenges],
            recommendedCname: [VercelContracts11.V6.Domains.Config.Reply.Get.RecommendedCNAME],
            recommendedIpv4: [VercelContracts11.V6.Domains.Config.Reply.Get.RecommendedIPv4],
            misconfigured: Bool,
            configuredBy: VercelContracts11.V6.Domains.Config.Reply.Get.ConfiguredBy? = nil
        ) {
            self.acceptedChallenges = acceptedChallenges
            self.recommendedCname = recommendedCname
            self.recommendedIpv4 = recommendedIpv4
            self.misconfigured = misconfigured
            self.configuredBy = configuredBy
        }
    }
}

extension VercelContracts11.V6.Domains.Config.Request.GetQuery.Strict {
    public var description: String { rawValue }
}

extension VercelContracts11.V6.Domains.Config.Request.GetQuery {
    public enum Strict: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension VercelContracts11.V6.Domains.Config.Reply.Get.AcceptedChallenges {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dns-01": .dns01
            case "http-01": .http01
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dns01: "dns-01"
        case .http01: "http-01"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V6.Domains.Config.Reply.Get.ConfiguredBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A": .a
            case "CNAME": .cname
            case "dns-01": .dns01
            case "http": .http
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "A"
        case .cname: "CNAME"
        case .dns01: "dns-01"
        case .http: "http"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V6.Domains.Config.Reply.Get {
    public enum AcceptedChallenges: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dns01
        case http01
        case other(String)
    }
}

extension VercelContracts11.V6.Domains.Config.Reply.Get {
    public enum ConfiguredBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case cname
        case dns01
        case http
        case other(String)
    }
}

extension VercelContracts11.V6.Domains.Config.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendedCNAME: Hashable, Sendable, JSON.Coded {
        public var rank: Double
        public var value: String

        public init(rank: Double, value: String) {
            self.rank = rank
            self.value = value
        }
    }
}

extension VercelContracts11.V6.Domains.Config.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendedIPv4: Hashable, Sendable, JSON.Coded {
        public var rank: Double
        public var value: [String]

        public init(rank: Double, value: [String]) {
            self.rank = rank
            self.value = value
        }
    }
}
