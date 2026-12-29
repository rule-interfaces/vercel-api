public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Vercel_Types

extension VercelContracts5.V1.Query.WebAnalytics.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aggregate: Aggregate.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get
        }
    }
}

extension VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate: HTTP.Interface {}

extension VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/query/web-analytics/events/aggregate"
        HTTP.Query.form(VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Request.GetQuery.self).minimum(1, "by") { $0.by.count }
    }
}

extension VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate {
    public enum Request {}
}

extension VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        public var by: [VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Request.GetQuery.By]
        public var since: VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Request.GetQuery.Since
        public var until: VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Request.GetQuery.Until
        public var limit: Int64?
        public var filter: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            projectId: String,
            by: [VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Request.GetQuery.By],
            since: VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Request.GetQuery.Since,
            until: VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Request.GetQuery.Until,
            limit: Int64? = nil,
            filter: String? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.projectId = projectId
            self.by = by
            self.since = since
            self.until = until
            self.limit = limit
            self.filter = filter
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate {
    public enum Reply {}
}

extension VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get.Data
        public var query: VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get.Query
        public var version: Double

        public init(data: VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get.Data, query: VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get.Query, version: Double) {
            self.data = data
            self.query = query
            self.version = version
        }
    }
}

extension VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Request.GetQuery.By.Choice {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Request.GetQuery.By {
    public static var fields: Vercel.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Vercel.read(VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Request.GetQuery.By.Choice.fields, node) { return .choice(value) }
                if let value = Vercel.read(Form.Dictionary(String.fields), node) { return .any(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Request.GetQuery.By.Choice.fields.serialize(value, into: &node)
                case .any(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Request.GetQuery.By {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hour
        case day
        case week
        case month
        case year
        case country
        case deviceType
        case environment
        case requestPath
        case referrerHostname
        case osName
        case browserName
        case route
        case utmSource
        case utmMedium
        case utmCampaign
        case utmContent
        case utmTerm
        case eventName
        case flags
        case eventData
    }
}

extension VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Request.GetQuery.Since {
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

extension VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Request.GetQuery.Until {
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

extension VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Request.GetQuery {
    public indirect enum By: Hashable, Sendable, Form.Coded {
        case choice(VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Request.GetQuery.By.Choice)
        case any([String: String])
    }
}

extension VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Request.GetQuery {
    public indirect enum Since: Hashable, Sendable, Form.Coded {
        case number(Double)
        case text(String)
        case other(String)
    }
}

extension VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Request.GetQuery {
    public indirect enum Until: Hashable, Sendable, Form.Coded {
        case number(Double)
        case text(String)
        case other(String)
    }
}

extension VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get.Data {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .objectList(try JSON.Array(VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get.Data.ObjectList.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .objectList2(try JSON.Array(VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get.Data.ObjectList2.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .objectList(let value): try JSON.Array(VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get.Data.ObjectList.coder).json(value)
                case .objectList2(let value): try JSON.Array(VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get.Data.ObjectList2.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList: Hashable, Sendable, JSON.Coded {
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("botCategory")
        public var botCategory: String?
        @Named("botName")
        public var botName: String?
        @Named("botStatus")
        public var botStatus: String?
        @Named("browserName")
        public var browserName: String?
        public var country: String?
        @Named("deviceType")
        public var deviceType: String?
        public var environment: String?
        @Named("eventData")
        public var eventData: String?
        @Named("eventName")
        public var eventName: String?
        public var flags: String?
        @Named("groupId")
        public var groupId: String?
        @Named("isBot")
        public var isBot: String?
        @Named("osName")
        public var osName: String?
        @Named("projectId")
        public var projectId: String?
        @Named("projectName")
        public var projectName: String?
        @Named("referrerHostname")
        public var referrerHostname: String?
        @Named("requestHostname")
        public var requestHostname: String?
        @Named("requestPath")
        public var requestPath: String?
        public var route: String?
        @Named("userId")
        public var userId: String?
        @Named("utmCampaign")
        public var utmCampaign: String?
        @Named("utmContent")
        public var utmContent: String?
        @Named("utmMedium")
        public var utmMedium: String?
        @Named("utmSource")
        public var utmSource: String?
        @Named("utmTerm")
        public var utmTerm: String?
        @Named("visitorId")
        public var visitorId: String?

        public init(
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            botCategory: String? = nil,
            botName: String? = nil,
            botStatus: String? = nil,
            browserName: String? = nil,
            country: String? = nil,
            deviceType: String? = nil,
            environment: String? = nil,
            eventData: String? = nil,
            eventName: String? = nil,
            flags: String? = nil,
            groupId: String? = nil,
            isBot: String? = nil,
            osName: String? = nil,
            projectId: String? = nil,
            projectName: String? = nil,
            referrerHostname: String? = nil,
            requestHostname: String? = nil,
            requestPath: String? = nil,
            route: String? = nil,
            userId: String? = nil,
            utmCampaign: String? = nil,
            utmContent: String? = nil,
            utmMedium: String? = nil,
            utmSource: String? = nil,
            utmTerm: String? = nil,
            visitorId: String? = nil
        ) {
            self.timestamp = timestamp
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
        }
    }
}

extension VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList2: Hashable, Sendable, JSON.Coded {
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

extension VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get.Query.GroupBy.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "browserName": .browserName
            case "country": .country
            case "deviceType": .deviceType
            case "environment": .environment
            case "eventData": .eventData
            case "eventName": .eventName
            case "flags": .flags
            case "osName": .osName
            case "referrerHostname": .referrerHostname
            case "requestPath": .requestPath
            case "route": .route
            case "utmCampaign": .utmCampaign
            case "utmContent": .utmContent
            case "utmMedium": .utmMedium
            case "utmSource": .utmSource
            case "utmTerm": .utmTerm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .browserName: "browserName"
        case .country: "country"
        case .deviceType: "deviceType"
        case .environment: "environment"
        case .eventData: "eventData"
        case .eventName: "eventName"
        case .flags: "flags"
        case .osName: "osName"
        case .referrerHostname: "referrerHostname"
        case .requestPath: "requestPath"
        case .route: "route"
        case .utmCampaign: "utmCampaign"
        case .utmContent: "utmContent"
        case .utmMedium: "utmMedium"
        case .utmSource: "utmSource"
        case .utmTerm: "utmTerm"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get.Query.GroupBy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString
                    && [
                        .string("browserName"),
                        .string("country"),
                        .string("deviceType"),
                        .string("environment"),
                        .string("eventData"),
                        .string("eventName"),
                        .string("flags"),
                        .string("osName"),
                        .string("referrerHostname"),
                        .string("requestPath"),
                        .string("route"),
                        .string("utmCampaign"),
                        .string("utmContent"),
                        .string("utmMedium"),
                        .string("utmSource"),
                        .string("utmTerm"),
                    ].contains(json)
                {
                    return .choice(try VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get.Query.GroupBy.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get.Query.GroupBy.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get.Query.GroupBy {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case browserName
        case country
        case deviceType
        case environment
        case eventData
        case eventName
        case flags
        case osName
        case referrerHostname
        case requestPath
        case route
        case utmCampaign
        case utmContent
        case utmMedium
        case utmSource
        case utmTerm
        case other(String)
    }
}

extension VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get.Query {
    public enum GroupBy: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get.Query.GroupBy.Choice)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case objectList([VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get.Data.ObjectList])
        indirect case objectList2([VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get.Data.ObjectList2])
        case other(JSON)
    }
}

extension VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var since: String
        public var until: String
        public var filter: String?
        @Named("groupBy")
        public var groupBy: [VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get.Query.GroupBy]?

        public init(limit: Double, since: String, until: String, filter: String? = nil, groupBy: [VercelContracts5.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get.Query.GroupBy]? = nil) {
            self.limit = limit
            self.since = since
            self.until = until
            self.filter = filter
            self.groupBy = groupBy
        }
    }
}
