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

extension VercelContracts8.V1.Query.WebAnalytics.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Count: Count.Interface, Sendable {
        public protocol Interface {
            func get(_ query: VercelContracts8.V1.Query.WebAnalytics.Events.Count.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts8.V1.Query.WebAnalytics.Events.Count.Reply.Get
        }
    }
}

extension VercelContracts8.V1.Query.WebAnalytics.Events.Count: HTTP.Interface {}

extension VercelContracts8.V1.Query.WebAnalytics.Events.Count.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/query/web-analytics/events/count"
        HTTP.Query.form(VercelContracts8.V1.Query.WebAnalytics.Events.Count.Request.GetQuery.self)
    }
}

extension VercelContracts8.V1.Query.WebAnalytics.Events.Count {
    public enum Request {}
}

extension VercelContracts8.V1.Query.WebAnalytics.Events.Count.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        public var since: VercelContracts8.V1.Query.WebAnalytics.Events.Count.Request.GetQuery.Since?
        public var until: VercelContracts8.V1.Query.WebAnalytics.Events.Count.Request.GetQuery.Until?
        public var filter: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            projectId: String,
            since: VercelContracts8.V1.Query.WebAnalytics.Events.Count.Request.GetQuery.Since? = nil,
            until: VercelContracts8.V1.Query.WebAnalytics.Events.Count.Request.GetQuery.Until? = nil,
            filter: String? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.projectId = projectId
            self.since = since
            self.until = until
            self.filter = filter
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts8.V1.Query.WebAnalytics.Events.Count {
    public enum Reply {}
}

extension VercelContracts8.V1.Query.WebAnalytics.Events.Count.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: VercelContracts8.V1.Query.WebAnalytics.Events.Count.Reply.Get.Data
        public var query: VercelContracts8.V1.Query.WebAnalytics.Events.Count.Reply.Get.Query
        public var version: Double

        public init(data: VercelContracts8.V1.Query.WebAnalytics.Events.Count.Reply.Get.Data, query: VercelContracts8.V1.Query.WebAnalytics.Events.Count.Reply.Get.Query, version: Double) {
            self.data = data
            self.query = query
            self.version = version
        }
    }
}

extension VercelContracts8.V1.Query.WebAnalytics.Events.Count.Request.GetQuery.Since {
    public static var fields: Vercel.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Vercel.read(Double.fields, node) { return .number(value) }
                if let value = Vercel.read(String.fields, node) { return .text(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension VercelContracts8.V1.Query.WebAnalytics.Events.Count.Request.GetQuery.Until {
    public static var fields: Vercel.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Vercel.read(Double.fields, node) { return .number(value) }
                if let value = Vercel.read(String.fields, node) { return .text(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension VercelContracts8.V1.Query.WebAnalytics.Events.Count.Request.GetQuery {
    public indirect enum Since: Hashable, Sendable, Form.Coded {
        case number(Double)
        case text(String)
        case other(String)
    }
}

extension VercelContracts8.V1.Query.WebAnalytics.Events.Count.Request.GetQuery {
    public indirect enum Until: Hashable, Sendable, Form.Coded {
        case number(Double)
        case text(String)
        case other(String)
    }
}

extension VercelContracts8.V1.Query.WebAnalytics.Events.Count.Reply.Get.Data {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject
                    && Vercel.has(
                        json,
                        [
                            "botCategory",
                            "botName",
                            "botStatus",
                            "browserName",
                            "country",
                            "deviceType",
                            "environment",
                            "eventData",
                            "eventName",
                            "flags",
                            "groupId",
                            "isBot",
                            "osName",
                            "projectId",
                            "projectName",
                            "referrerHostname",
                            "requestHostname",
                            "requestPath",
                            "route",
                            "userId",
                            "utmCampaign",
                            "utmContent",
                            "utmMedium",
                            "utmSource",
                            "utmTerm",
                            "visitorId",
                        ]
                    )
                {
                    return .botCategory(try VercelContracts8.V1.Query.WebAnalytics.Events.Count.Reply.Get.Data.BotCategory.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["count", "visitors"]) { return .count(try VercelContracts8.V1.Query.WebAnalytics.Events.Count.Reply.Get.Data.Count.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .botCategory(let value): try VercelContracts8.V1.Query.WebAnalytics.Events.Count.Reply.Get.Data.BotCategory.coder.json(value)
                case .count(let value): try VercelContracts8.V1.Query.WebAnalytics.Events.Count.Reply.Get.Data.Count.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Query.WebAnalytics.Events.Count.Reply.Get.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotCategory: Hashable, Sendable, JSON.Coded {
        @Named("botCategory")
        public var botCategory: String
        @Named("botName")
        public var botName: String
        @Named("botStatus")
        public var botStatus: String
        @Named("browserName")
        public var browserName: String
        public var country: String
        @Named("deviceType")
        public var deviceType: String
        public var environment: String
        @Named("eventData")
        public var eventData: String
        @Named("eventName")
        public var eventName: String
        public var flags: String
        @Named("groupId")
        public var groupId: String
        @Named("isBot")
        public var isBot: String
        @Named("osName")
        public var osName: String
        @Named("projectId")
        public var projectId: String
        @Named("projectName")
        public var projectName: String
        @Named("referrerHostname")
        public var referrerHostname: String
        @Named("requestHostname")
        public var requestHostname: String
        @Named("requestPath")
        public var requestPath: String
        public var route: String
        @Named("userId")
        public var userId: String
        @Named("utmCampaign")
        public var utmCampaign: String
        @Named("utmContent")
        public var utmContent: String
        @Named("utmMedium")
        public var utmMedium: String
        @Named("utmSource")
        public var utmSource: String
        @Named("utmTerm")
        public var utmTerm: String
        @Named("visitorId")
        public var visitorId: String
        @Rest
        public var additional: [String: JSON]

        public init(
            botCategory: String,
            botName: String,
            botStatus: String,
            browserName: String,
            country: String,
            deviceType: String,
            environment: String,
            eventData: String,
            eventName: String,
            flags: String,
            groupId: String,
            isBot: String,
            osName: String,
            projectId: String,
            projectName: String,
            referrerHostname: String,
            requestHostname: String,
            requestPath: String,
            route: String,
            userId: String,
            utmCampaign: String,
            utmContent: String,
            utmMedium: String,
            utmSource: String,
            utmTerm: String,
            visitorId: String,
            additional: [String: JSON] = [:]
        ) {
            self.botCategory = botCategory
            self.botName = botName
            self.botStatus = botStatus
            self.browserName = browserName
            self.country = country
            self.deviceType = deviceType
            self.environment = environment
            self.eventData = eventData
            self.eventName = eventName
            self.flags = flags
            self.groupId = groupId
            self.isBot = isBot
            self.osName = osName
            self.projectId = projectId
            self.projectName = projectName
            self.referrerHostname = referrerHostname
            self.requestHostname = requestHostname
            self.requestPath = requestPath
            self.route = route
            self.userId = userId
            self.utmCampaign = utmCampaign
            self.utmContent = utmContent
            self.utmMedium = utmMedium
            self.utmSource = utmSource
            self.utmTerm = utmTerm
            self.visitorId = visitorId
            self.additional = additional
        }
    }
}

extension VercelContracts8.V1.Query.WebAnalytics.Events.Count.Reply.Get.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Count: Hashable, Sendable, JSON.Coded {
        public var count: Double
        public var visitors: Double

        public init(count: Double, visitors: Double) {
            self.count = count
            self.visitors = visitors
        }
    }
}

extension VercelContracts8.V1.Query.WebAnalytics.Events.Count.Reply.Get {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case botCategory(VercelContracts8.V1.Query.WebAnalytics.Events.Count.Reply.Get.Data.BotCategory)
        indirect case count(VercelContracts8.V1.Query.WebAnalytics.Events.Count.Reply.Get.Data.Count)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Query.WebAnalytics.Events.Count.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        public var since: String
        public var until: String
        public var filter: String?

        public init(since: String, until: String, filter: String? = nil) {
            self.since = since
            self.until = until
            self.filter = filter
        }
    }
}
