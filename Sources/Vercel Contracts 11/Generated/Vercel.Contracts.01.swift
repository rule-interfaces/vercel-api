import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts11.V3.Deployments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func listStream(
                idOrUrl: String,
                _ query: VercelContracts11.V3.Deployments.Events.Request.ListQuery
            ) async throws(Vercel.Failure) -> HTTP.Stream<VercelContracts11.V3.Deployments.Events.Reply.ListStream, Vercel.Failure>
            func list(idOrUrl: String, _ query: VercelContracts11.V3.Deployments.Events.Request.ListQuery) async throws(Vercel.Failure) -> [VercelContracts11.V3.Deployments.Events.Reply.List]
        }
    }
}

extension VercelContracts11.V3.Deployments.Events: HTTP.Interface {}

extension VercelContracts11.V3.Deployments.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/deployments"
        \.idOrUrl
        "events"
        HTTP.Query.form(VercelContracts11.V3.Deployments.Events.Request.ListQuery.self)
    }
}

extension VercelContracts11.V3.Deployments.Events.ListStream: HTTP.Streaming {
    public typealias Part = VercelContracts11.V3.Deployments.Events.Reply.ListStream

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/deployments"
        \.idOrUrl
        "events"
        HTTP.Query.Pair("follow", "1")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/stream+json"))
        HTTP.Query.form(VercelContracts11.V3.Deployments.Events.Request.ListQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension VercelContracts11.V3.Deployments.Events {
    public enum Request {}
}

extension VercelContracts11.V3.Deployments.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var direction: VercelContracts11.V3.Deployments.Events.Request.ListQuery.Direction?
        public var limit: Double?
        public var name: String?
        public var since: Double?
        public var until: Double?
        @Named("statusCode")
        public var statusCode: VercelContracts11.V3.Deployments.Events.Request.ListQuery.StatusCode?
        public var delimiter: Double?
        public var builds: Double?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            direction: VercelContracts11.V3.Deployments.Events.Request.ListQuery.Direction? = nil,
            limit: Double? = nil,
            name: String? = nil,
            since: Double? = nil,
            until: Double? = nil,
            statusCode: VercelContracts11.V3.Deployments.Events.Request.ListQuery.StatusCode? = nil,
            delimiter: Double? = nil,
            builds: Double? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.direction = direction
            self.limit = limit
            self.name = name
            self.since = since
            self.until = until
            self.statusCode = statusCode
            self.delimiter = delimiter
            self.builds = builds
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts11.V3.Deployments.Events {
    public enum Reply {}
}

extension VercelContracts11.V3.Deployments.Events.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case payload(VercelContracts11.V3.Deployments.Events.Reply.List.Payload)
        indirect case date(VercelContracts11.V3.Deployments.Events.Reply.List.Date)
        indirect case any(VercelContracts11.V3.Deployments.Events.Reply.List.`Any`)
        case other(JSON)
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply {
    public enum ListStream: Hashable, Sendable, JSON.Coded {
        indirect case payload(VercelContracts11.V3.Deployments.Events.Reply.ListStream.Payload)
        indirect case date(VercelContracts11.V3.Deployments.Events.Reply.ListStream.Date)
        indirect case any(VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`)
        case other(JSON)
    }
}

extension VercelContracts11.V3.Deployments.Events.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension VercelContracts11.V3.Deployments.Events.Request.ListQuery.StatusCode {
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

extension VercelContracts11.V3.Deployments.Events.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case backward
        case forward
    }
}

extension VercelContracts11.V3.Deployments.Events.Request.ListQuery {
    public indirect enum StatusCode: Hashable, Sendable, Form.Coded {
        case number(Double)
        case text(String)
        case other(String)
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.Payload.PayloadValue.Proxy.VercelCache {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BYPASS": .bypass
            case "HIT": .hit
            case "MISS": .miss
            case "PRERENDER": .prerender
            case "REVALIDATED": .revalidated
            case "STALE": .stale
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bypass: "BYPASS"
        case .hit: "HIT"
        case .miss: "MISS"
        case .prerender: "PRERENDER"
        case .revalidated: "REVALIDATED"
        case .stale: "STALE"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.Payload.PayloadValue.Proxy.WafAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.Payload.PayloadValue.Proxy {
    public enum VercelCache: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bypass
        case hit
        case miss
        case prerender
        case revalidated
        case stale
        case other(String)
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.Payload.PayloadValue.Proxy {
    public enum WafAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.Payload.PayloadValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var entrypoint: String?
        public var path: String?
        @Named("readyState")
        public var readyState: String?
        @Named("serviceName")
        public var serviceName: String?
        public var step: String?

        public init(name: String, type: String, entrypoint: String? = nil, path: String? = nil, readyState: String? = nil, serviceName: String? = nil, step: String? = nil) {
            self.name = name
            self.type = type
            self.entrypoint = entrypoint
            self.path = path
            self.readyState = readyState
            self.serviceName = serviceName
            self.step = step
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.Payload.PayloadValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Proxy: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var method: String
        public var timestamp: Double
        @Named("cacheId")
        public var cacheId: String?
        @Named("clientIp")
        public var clientIp: String?
        @Named("lambdaRegion")
        public var lambdaRegion: String?
        public var path: String?
        @Named("pathType")
        public var pathType: String?
        @Named("pathTypeVariant")
        public var pathTypeVariant: String?
        public var referer: String?
        public var region: String?
        @Named("responseByteSize")
        public var responseByteSize: Double?
        public var scheme: String?
        @Named("statusCode")
        public var statusCode: Double?
        @Named("userAgent")
        public var userAgent: [String]?
        @Named("vercelCache")
        public var vercelCache: VercelContracts11.V3.Deployments.Events.Reply.List.Payload.PayloadValue.Proxy.VercelCache?
        @Named("vercelId")
        public var vercelId: String?
        @Named("wafAction")
        public var wafAction: VercelContracts11.V3.Deployments.Events.Reply.List.Payload.PayloadValue.Proxy.WafAction?
        @Named("wafRuleId")
        public var wafRuleId: String?

        public init(
            host: String,
            method: String,
            timestamp: Double,
            cacheId: String? = nil,
            clientIp: String? = nil,
            lambdaRegion: String? = nil,
            path: String? = nil,
            pathType: String? = nil,
            pathTypeVariant: String? = nil,
            referer: String? = nil,
            region: String? = nil,
            responseByteSize: Double? = nil,
            scheme: String? = nil,
            statusCode: Double? = nil,
            userAgent: [String]? = nil,
            vercelCache: VercelContracts11.V3.Deployments.Events.Reply.List.Payload.PayloadValue.Proxy.VercelCache? = nil,
            vercelId: String? = nil,
            wafAction: VercelContracts11.V3.Deployments.Events.Reply.List.Payload.PayloadValue.Proxy.WafAction? = nil,
            wafRuleId: String? = nil
        ) {
            self.host = host
            self.method = method
            self.timestamp = timestamp
            self.cacheId = cacheId
            self.clientIp = clientIp
            self.lambdaRegion = lambdaRegion
            self.path = path
            self.pathType = pathType
            self.pathTypeVariant = pathTypeVariant
            self.referer = referer
            self.region = region
            self.responseByteSize = responseByteSize
            self.scheme = scheme
            self.statusCode = statusCode
            self.userAgent = userAgent
            self.vercelCache = vercelCache
            self.vercelId = vercelId
            self.wafAction = wafAction
            self.wafRuleId = wafRuleId
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.Payload.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "command": .command
            case "delimiter": .delimiter
            case "deployment-state": .deploymentState
            case "edge-function-invocation": .edgeFunctionInvocation
            case "exit": .exit
            case "fatal": .fatal
            case "metric": .metric
            case "middleware": .middleware
            case "middleware-invocation": .middlewareInvocation
            case "report": .report
            case "stderr": .stderr
            case "stdout": .stdout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .command: "command"
        case .delimiter: "delimiter"
        case .deploymentState: "deployment-state"
        case .edgeFunctionInvocation: "edge-function-invocation"
        case .exit: "exit"
        case .fatal: "fatal"
        case .metric: "metric"
        case .middleware: "middleware"
        case .middlewareInvocation: "middleware-invocation"
        case .report: "report"
        case .stderr: "stderr"
        case .stdout: "stdout"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.Payload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayloadValue: Hashable, Sendable, JSON.Coded {
        public var date: Double
        @Named("deploymentId")
        public var deploymentId: String
        public var id: String
        public var serial: String
        public var created: Double?
        public var info: VercelContracts11.V3.Deployments.Events.Reply.List.Payload.PayloadValue.Info?
        public var proxy: VercelContracts11.V3.Deployments.Events.Reply.List.Payload.PayloadValue.Proxy?
        @Named("requestId")
        public var requestId: String?
        @Named("statusCode")
        public var statusCode: Double?
        public var text: String?

        public init(
            date: Double,
            deploymentId: String,
            id: String,
            serial: String,
            created: Double? = nil,
            info: VercelContracts11.V3.Deployments.Events.Reply.List.Payload.PayloadValue.Info? = nil,
            proxy: VercelContracts11.V3.Deployments.Events.Reply.List.Payload.PayloadValue.Proxy? = nil,
            requestId: String? = nil,
            statusCode: Double? = nil,
            text: String? = nil
        ) {
            self.date = date
            self.deploymentId = deploymentId
            self.id = id
            self.serial = serial
            self.created = created
            self.info = info
            self.proxy = proxy
            self.requestId = requestId
            self.statusCode = statusCode
            self.text = text
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.Payload {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case command
        case delimiter
        case deploymentState
        case edgeFunctionInvocation
        case exit
        case fatal
        case metric
        case middleware
        case middlewareInvocation
        case report
        case stderr
        case stdout
        case other(String)
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.Date.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "warning": .warning
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .warning: "warning"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.Date.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "command": .command
            case "delimiter": .delimiter
            case "deployment-state": .deploymentState
            case "edge-function-invocation": .edgeFunctionInvocation
            case "exit": .exit
            case "fatal": .fatal
            case "metric": .metric
            case "middleware": .middleware
            case "middleware-invocation": .middlewareInvocation
            case "report": .report
            case "stderr": .stderr
            case "stdout": .stdout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .command: "command"
        case .delimiter: "delimiter"
        case .deploymentState: "deployment-state"
        case .edgeFunctionInvocation: "edge-function-invocation"
        case .exit: "exit"
        case .fatal: "fatal"
        case .metric: "metric"
        case .middleware: "middleware"
        case .middlewareInvocation: "middleware-invocation"
        case .report: "report"
        case .stderr: "stderr"
        case .stdout: "stdout"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.Date {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var entrypoint: String?
        public var path: String?
        @Named("readyState")
        public var readyState: String?
        @Named("serviceName")
        public var serviceName: String?
        public var step: String?

        public init(name: String, type: String, entrypoint: String? = nil, path: String? = nil, readyState: String? = nil, serviceName: String? = nil, step: String? = nil) {
            self.name = name
            self.type = type
            self.entrypoint = entrypoint
            self.path = path
            self.readyState = readyState
            self.serviceName = serviceName
            self.step = step
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.Date {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case warning
        case other(String)
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.Date {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case command
        case delimiter
        case deploymentState
        case edgeFunctionInvocation
        case exit
        case fatal
        case metric
        case middleware
        case middlewareInvocation
        case report
        case stderr
        case stdout
        case other(String)
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Payload.PayloadValue.Proxy.VercelCache {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BYPASS": .bypass
            case "HIT": .hit
            case "MISS": .miss
            case "PRERENDER": .prerender
            case "REVALIDATED": .revalidated
            case "STALE": .stale
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bypass: "BYPASS"
        case .hit: "HIT"
        case .miss: "MISS"
        case .prerender: "PRERENDER"
        case .revalidated: "REVALIDATED"
        case .stale: "STALE"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Payload.PayloadValue.Proxy.WafAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Payload.PayloadValue.Proxy {
    public enum VercelCache: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bypass
        case hit
        case miss
        case prerender
        case revalidated
        case stale
        case other(String)
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Payload.PayloadValue.Proxy {
    public enum WafAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Payload.PayloadValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var entrypoint: String?
        public var path: String?
        @Named("readyState")
        public var readyState: String?
        @Named("serviceName")
        public var serviceName: String?
        public var step: String?

        public init(name: String, type: String, entrypoint: String? = nil, path: String? = nil, readyState: String? = nil, serviceName: String? = nil, step: String? = nil) {
            self.name = name
            self.type = type
            self.entrypoint = entrypoint
            self.path = path
            self.readyState = readyState
            self.serviceName = serviceName
            self.step = step
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Payload.PayloadValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Proxy: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var method: String
        public var timestamp: Double
        @Named("cacheId")
        public var cacheId: String?
        @Named("clientIp")
        public var clientIp: String?
        @Named("lambdaRegion")
        public var lambdaRegion: String?
        public var path: String?
        @Named("pathType")
        public var pathType: String?
        @Named("pathTypeVariant")
        public var pathTypeVariant: String?
        public var referer: String?
        public var region: String?
        @Named("responseByteSize")
        public var responseByteSize: Double?
        public var scheme: String?
        @Named("statusCode")
        public var statusCode: Double?
        @Named("userAgent")
        public var userAgent: [String]?
        @Named("vercelCache")
        public var vercelCache: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Payload.PayloadValue.Proxy.VercelCache?
        @Named("vercelId")
        public var vercelId: String?
        @Named("wafAction")
        public var wafAction: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Payload.PayloadValue.Proxy.WafAction?
        @Named("wafRuleId")
        public var wafRuleId: String?

        public init(
            host: String,
            method: String,
            timestamp: Double,
            cacheId: String? = nil,
            clientIp: String? = nil,
            lambdaRegion: String? = nil,
            path: String? = nil,
            pathType: String? = nil,
            pathTypeVariant: String? = nil,
            referer: String? = nil,
            region: String? = nil,
            responseByteSize: Double? = nil,
            scheme: String? = nil,
            statusCode: Double? = nil,
            userAgent: [String]? = nil,
            vercelCache: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Payload.PayloadValue.Proxy.VercelCache? = nil,
            vercelId: String? = nil,
            wafAction: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Payload.PayloadValue.Proxy.WafAction? = nil,
            wafRuleId: String? = nil
        ) {
            self.host = host
            self.method = method
            self.timestamp = timestamp
            self.cacheId = cacheId
            self.clientIp = clientIp
            self.lambdaRegion = lambdaRegion
            self.path = path
            self.pathType = pathType
            self.pathTypeVariant = pathTypeVariant
            self.referer = referer
            self.region = region
            self.responseByteSize = responseByteSize
            self.scheme = scheme
            self.statusCode = statusCode
            self.userAgent = userAgent
            self.vercelCache = vercelCache
            self.vercelId = vercelId
            self.wafAction = wafAction
            self.wafRuleId = wafRuleId
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Payload.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "command": .command
            case "delimiter": .delimiter
            case "deployment-state": .deploymentState
            case "edge-function-invocation": .edgeFunctionInvocation
            case "exit": .exit
            case "fatal": .fatal
            case "metric": .metric
            case "middleware": .middleware
            case "middleware-invocation": .middlewareInvocation
            case "report": .report
            case "stderr": .stderr
            case "stdout": .stdout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .command: "command"
        case .delimiter: "delimiter"
        case .deploymentState: "deployment-state"
        case .edgeFunctionInvocation: "edge-function-invocation"
        case .exit: "exit"
        case .fatal: "fatal"
        case .metric: "metric"
        case .middleware: "middleware"
        case .middlewareInvocation: "middleware-invocation"
        case .report: "report"
        case .stderr: "stderr"
        case .stdout: "stdout"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Payload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayloadValue: Hashable, Sendable, JSON.Coded {
        public var date: Double
        @Named("deploymentId")
        public var deploymentId: String
        public var id: String
        public var serial: String
        public var created: Double?
        public var info: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Payload.PayloadValue.Info?
        public var proxy: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Payload.PayloadValue.Proxy?
        @Named("requestId")
        public var requestId: String?
        @Named("statusCode")
        public var statusCode: Double?
        public var text: String?

        public init(
            date: Double,
            deploymentId: String,
            id: String,
            serial: String,
            created: Double? = nil,
            info: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Payload.PayloadValue.Info? = nil,
            proxy: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Payload.PayloadValue.Proxy? = nil,
            requestId: String? = nil,
            statusCode: Double? = nil,
            text: String? = nil
        ) {
            self.date = date
            self.deploymentId = deploymentId
            self.id = id
            self.serial = serial
            self.created = created
            self.info = info
            self.proxy = proxy
            self.requestId = requestId
            self.statusCode = statusCode
            self.text = text
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Payload {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case command
        case delimiter
        case deploymentState
        case edgeFunctionInvocation
        case exit
        case fatal
        case metric
        case middleware
        case middlewareInvocation
        case report
        case stderr
        case stdout
        case other(String)
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Id.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "warning": .warning
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .warning: "warning"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Id.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "command": .command
            case "delimiter": .delimiter
            case "deployment-state": .deploymentState
            case "edge-function-invocation": .edgeFunctionInvocation
            case "exit": .exit
            case "fatal": .fatal
            case "metric": .metric
            case "middleware": .middleware
            case "middleware-invocation": .middlewareInvocation
            case "report": .report
            case "stderr": .stderr
            case "stdout": .stdout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .command: "command"
        case .delimiter: "delimiter"
        case .deploymentState: "deployment-state"
        case .edgeFunctionInvocation: "edge-function-invocation"
        case .exit: "exit"
        case .fatal: "fatal"
        case .metric: "metric"
        case .middleware: "middleware"
        case .middlewareInvocation: "middleware-invocation"
        case .report: "report"
        case .stderr: "stderr"
        case .stdout: "stdout"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Id {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var entrypoint: String?
        public var path: String?
        @Named("readyState")
        public var readyState: String?
        @Named("serviceName")
        public var serviceName: String?
        public var step: String?

        public init(name: String, type: String, entrypoint: String? = nil, path: String? = nil, readyState: String? = nil, serviceName: String? = nil, step: String? = nil) {
            self.name = name
            self.type = type
            self.entrypoint = entrypoint
            self.path = path
            self.readyState = readyState
            self.serviceName = serviceName
            self.step = step
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Id {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case warning
        case other(String)
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Id {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case command
        case delimiter
        case deploymentState
        case edgeFunctionInvocation
        case exit
        case fatal
        case metric
        case middleware
        case middlewareInvocation
        case report
        case stderr
        case stdout
        case other(String)
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.AliasAssigned.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.AliasAssigned {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aliasAssigned = "alias-assigned"
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.AliasAssigned {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AliasError: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String

        public init(code: String, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.AliasAssigned {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AliasWarning: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var action: String?
        public var link: String?

        public init(code: String, message: String, action: String? = nil, link: String? = nil) {
            self.code = code
            self.message = message
            self.action = action
            self.link = link
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.`Any` {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("alias-assigned") {
                    return .aliasAssigned(try VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.AliasAssigned.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["created", "date", "deploymentId", "id", "info", "serial", "type"]) {
                    return .id(try VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Id.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["created", "payload", "type"]) { return .payload(try VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Payload.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .payload(let value): try VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Payload.coder.json(value)
                case .id(let value): try VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Id.coder.json(value)
                case .aliasAssigned(let value): try VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.AliasAssigned.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        public var created: Double
        public var payload: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Payload.PayloadValue
        public var type: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Payload.TypeValue

        public init(
            created: Double,
            payload: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Payload.PayloadValue,
            type: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Payload.TypeValue
        ) {
            self.created = created
            self.payload = payload
            self.type = type
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Id: Hashable, Sendable, JSON.Coded {
        public var created: Double
        public var date: Double
        @Named("deploymentId")
        public var deploymentId: String
        public var id: String
        public var info: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Id.Info
        public var serial: String
        public var type: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Id.TypeValue
        public var level: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Id.Level?
        public var text: String?

        public init(
            created: Double,
            date: Double,
            deploymentId: String,
            id: String,
            info: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Id.Info,
            serial: String,
            type: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Id.TypeValue,
            level: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Id.Level? = nil,
            text: String? = nil
        ) {
            self.created = created
            self.date = date
            self.deploymentId = deploymentId
            self.id = id
            self.info = info
            self.serial = serial
            self.type = type
            self.level = level
            self.text = text
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List.`Any` {
    @Coded(keys: .snake)
    public struct AliasAssigned: Hashable, Sendable, JSON.Coded {
        public var date: Double
        @Named("deploymentId")
        public var deploymentId: String
        public let type: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.AliasAssigned.TypeValue
        public var alias: [String]
        @Named("aliasError")
        public var aliasError: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.AliasAssigned.AliasError?
        @Named("aliasWarning")
        public var aliasWarning: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.AliasAssigned.AliasWarning?

        public init(
            date: Double,
            deploymentId: String,
            alias: [String],
            aliasError: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.AliasAssigned.AliasError? = nil,
            aliasWarning: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.AliasAssigned.AliasWarning? = nil
        ) {
            self.date = date
            self.deploymentId = deploymentId
            self.alias = alias
            self.aliasError = aliasError
            self.aliasWarning = aliasWarning
            self.type = .aliasAssigned
        }

        private init(
            date: Double,
            deploymentId: String,
            type: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.AliasAssigned.TypeValue,
            alias: [String],
            aliasError: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.AliasAssigned.AliasError?,
            aliasWarning: VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.AliasAssigned.AliasWarning?
        ) {
            self.date = date
            self.deploymentId = deploymentId
            self.type = type
            self.alias = alias
            self.aliasError = aliasError
            self.aliasWarning = aliasWarning
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["created", "date", "deploymentId", "id", "info", "serial", "type"]) {
                    return .date(try VercelContracts11.V3.Deployments.Events.Reply.List.Date.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["created", "payload", "type"]) { return .payload(try VercelContracts11.V3.Deployments.Events.Reply.List.Payload.coder.parse(json: json)) }
                if json.isObject { return .any(try VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .payload(let value): try VercelContracts11.V3.Deployments.Events.Reply.List.Payload.coder.json(value)
                case .date(let value): try VercelContracts11.V3.Deployments.Events.Reply.List.Date.coder.json(value)
                case .any(let value): try VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        public var created: Double
        public var payload: VercelContracts11.V3.Deployments.Events.Reply.List.Payload.PayloadValue
        public var type: VercelContracts11.V3.Deployments.Events.Reply.List.Payload.TypeValue

        public init(created: Double, payload: VercelContracts11.V3.Deployments.Events.Reply.List.Payload.PayloadValue, type: VercelContracts11.V3.Deployments.Events.Reply.List.Payload.TypeValue) {
            self.created = created
            self.payload = payload
            self.type = type
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Date: Hashable, Sendable, JSON.Coded {
        public var created: Double
        public var date: Double
        @Named("deploymentId")
        public var deploymentId: String
        public var id: String
        public var info: VercelContracts11.V3.Deployments.Events.Reply.List.Date.Info
        public var serial: String
        public var type: VercelContracts11.V3.Deployments.Events.Reply.List.Date.TypeValue
        public var level: VercelContracts11.V3.Deployments.Events.Reply.List.Date.Level?
        public var text: String?

        public init(
            created: Double,
            date: Double,
            deploymentId: String,
            id: String,
            info: VercelContracts11.V3.Deployments.Events.Reply.List.Date.Info,
            serial: String,
            type: VercelContracts11.V3.Deployments.Events.Reply.List.Date.TypeValue,
            level: VercelContracts11.V3.Deployments.Events.Reply.List.Date.Level? = nil,
            text: String? = nil
        ) {
            self.created = created
            self.date = date
            self.deploymentId = deploymentId
            self.id = id
            self.info = info
            self.serial = serial
            self.type = type
            self.level = level
            self.text = text
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.List {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case payload(VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Payload)
        indirect case id(VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.Id)
        indirect case aliasAssigned(VercelContracts11.V3.Deployments.Events.Reply.List.`Any`.AliasAssigned)
        case other(JSON)
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.Payload.PayloadValue.Proxy.VercelCache {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BYPASS": .bypass
            case "HIT": .hit
            case "MISS": .miss
            case "PRERENDER": .prerender
            case "REVALIDATED": .revalidated
            case "STALE": .stale
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bypass: "BYPASS"
        case .hit: "HIT"
        case .miss: "MISS"
        case .prerender: "PRERENDER"
        case .revalidated: "REVALIDATED"
        case .stale: "STALE"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.Payload.PayloadValue.Proxy.WafAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.Payload.PayloadValue.Proxy {
    public enum VercelCache: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bypass
        case hit
        case miss
        case prerender
        case revalidated
        case stale
        case other(String)
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.Payload.PayloadValue.Proxy {
    public enum WafAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.Payload.PayloadValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var entrypoint: String?
        public var path: String?
        @Named("readyState")
        public var readyState: String?
        @Named("serviceName")
        public var serviceName: String?
        public var step: String?

        public init(name: String, type: String, entrypoint: String? = nil, path: String? = nil, readyState: String? = nil, serviceName: String? = nil, step: String? = nil) {
            self.name = name
            self.type = type
            self.entrypoint = entrypoint
            self.path = path
            self.readyState = readyState
            self.serviceName = serviceName
            self.step = step
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.Payload.PayloadValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Proxy: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var method: String
        public var timestamp: Double
        @Named("cacheId")
        public var cacheId: String?
        @Named("clientIp")
        public var clientIp: String?
        @Named("lambdaRegion")
        public var lambdaRegion: String?
        public var path: String?
        @Named("pathType")
        public var pathType: String?
        @Named("pathTypeVariant")
        public var pathTypeVariant: String?
        public var referer: String?
        public var region: String?
        @Named("responseByteSize")
        public var responseByteSize: Double?
        public var scheme: String?
        @Named("statusCode")
        public var statusCode: Double?
        @Named("userAgent")
        public var userAgent: [String]?
        @Named("vercelCache")
        public var vercelCache: VercelContracts11.V3.Deployments.Events.Reply.ListStream.Payload.PayloadValue.Proxy.VercelCache?
        @Named("vercelId")
        public var vercelId: String?
        @Named("wafAction")
        public var wafAction: VercelContracts11.V3.Deployments.Events.Reply.ListStream.Payload.PayloadValue.Proxy.WafAction?
        @Named("wafRuleId")
        public var wafRuleId: String?

        public init(
            host: String,
            method: String,
            timestamp: Double,
            cacheId: String? = nil,
            clientIp: String? = nil,
            lambdaRegion: String? = nil,
            path: String? = nil,
            pathType: String? = nil,
            pathTypeVariant: String? = nil,
            referer: String? = nil,
            region: String? = nil,
            responseByteSize: Double? = nil,
            scheme: String? = nil,
            statusCode: Double? = nil,
            userAgent: [String]? = nil,
            vercelCache: VercelContracts11.V3.Deployments.Events.Reply.ListStream.Payload.PayloadValue.Proxy.VercelCache? = nil,
            vercelId: String? = nil,
            wafAction: VercelContracts11.V3.Deployments.Events.Reply.ListStream.Payload.PayloadValue.Proxy.WafAction? = nil,
            wafRuleId: String? = nil
        ) {
            self.host = host
            self.method = method
            self.timestamp = timestamp
            self.cacheId = cacheId
            self.clientIp = clientIp
            self.lambdaRegion = lambdaRegion
            self.path = path
            self.pathType = pathType
            self.pathTypeVariant = pathTypeVariant
            self.referer = referer
            self.region = region
            self.responseByteSize = responseByteSize
            self.scheme = scheme
            self.statusCode = statusCode
            self.userAgent = userAgent
            self.vercelCache = vercelCache
            self.vercelId = vercelId
            self.wafAction = wafAction
            self.wafRuleId = wafRuleId
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.Payload.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "command": .command
            case "delimiter": .delimiter
            case "deployment-state": .deploymentState
            case "edge-function-invocation": .edgeFunctionInvocation
            case "exit": .exit
            case "fatal": .fatal
            case "metric": .metric
            case "middleware": .middleware
            case "middleware-invocation": .middlewareInvocation
            case "report": .report
            case "stderr": .stderr
            case "stdout": .stdout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .command: "command"
        case .delimiter: "delimiter"
        case .deploymentState: "deployment-state"
        case .edgeFunctionInvocation: "edge-function-invocation"
        case .exit: "exit"
        case .fatal: "fatal"
        case .metric: "metric"
        case .middleware: "middleware"
        case .middlewareInvocation: "middleware-invocation"
        case .report: "report"
        case .stderr: "stderr"
        case .stdout: "stdout"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.Payload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayloadValue: Hashable, Sendable, JSON.Coded {
        public var date: Double
        @Named("deploymentId")
        public var deploymentId: String
        public var id: String
        public var serial: String
        public var created: Double?
        public var info: VercelContracts11.V3.Deployments.Events.Reply.ListStream.Payload.PayloadValue.Info?
        public var proxy: VercelContracts11.V3.Deployments.Events.Reply.ListStream.Payload.PayloadValue.Proxy?
        @Named("requestId")
        public var requestId: String?
        @Named("statusCode")
        public var statusCode: Double?
        public var text: String?

        public init(
            date: Double,
            deploymentId: String,
            id: String,
            serial: String,
            created: Double? = nil,
            info: VercelContracts11.V3.Deployments.Events.Reply.ListStream.Payload.PayloadValue.Info? = nil,
            proxy: VercelContracts11.V3.Deployments.Events.Reply.ListStream.Payload.PayloadValue.Proxy? = nil,
            requestId: String? = nil,
            statusCode: Double? = nil,
            text: String? = nil
        ) {
            self.date = date
            self.deploymentId = deploymentId
            self.id = id
            self.serial = serial
            self.created = created
            self.info = info
            self.proxy = proxy
            self.requestId = requestId
            self.statusCode = statusCode
            self.text = text
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.Payload {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case command
        case delimiter
        case deploymentState
        case edgeFunctionInvocation
        case exit
        case fatal
        case metric
        case middleware
        case middlewareInvocation
        case report
        case stderr
        case stdout
        case other(String)
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.Date.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "warning": .warning
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .warning: "warning"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.Date.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "command": .command
            case "delimiter": .delimiter
            case "deployment-state": .deploymentState
            case "edge-function-invocation": .edgeFunctionInvocation
            case "exit": .exit
            case "fatal": .fatal
            case "metric": .metric
            case "middleware": .middleware
            case "middleware-invocation": .middlewareInvocation
            case "report": .report
            case "stderr": .stderr
            case "stdout": .stdout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .command: "command"
        case .delimiter: "delimiter"
        case .deploymentState: "deployment-state"
        case .edgeFunctionInvocation: "edge-function-invocation"
        case .exit: "exit"
        case .fatal: "fatal"
        case .metric: "metric"
        case .middleware: "middleware"
        case .middlewareInvocation: "middleware-invocation"
        case .report: "report"
        case .stderr: "stderr"
        case .stdout: "stdout"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.Date {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var entrypoint: String?
        public var path: String?
        @Named("readyState")
        public var readyState: String?
        @Named("serviceName")
        public var serviceName: String?
        public var step: String?

        public init(name: String, type: String, entrypoint: String? = nil, path: String? = nil, readyState: String? = nil, serviceName: String? = nil, step: String? = nil) {
            self.name = name
            self.type = type
            self.entrypoint = entrypoint
            self.path = path
            self.readyState = readyState
            self.serviceName = serviceName
            self.step = step
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.Date {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case warning
        case other(String)
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.Date {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case command
        case delimiter
        case deploymentState
        case edgeFunctionInvocation
        case exit
        case fatal
        case metric
        case middleware
        case middlewareInvocation
        case report
        case stderr
        case stdout
        case other(String)
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Payload.PayloadValue.Proxy.VercelCache {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BYPASS": .bypass
            case "HIT": .hit
            case "MISS": .miss
            case "PRERENDER": .prerender
            case "REVALIDATED": .revalidated
            case "STALE": .stale
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bypass: "BYPASS"
        case .hit: "HIT"
        case .miss: "MISS"
        case .prerender: "PRERENDER"
        case .revalidated: "REVALIDATED"
        case .stale: "STALE"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Payload.PayloadValue.Proxy.WafAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Payload.PayloadValue.Proxy {
    public enum VercelCache: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bypass
        case hit
        case miss
        case prerender
        case revalidated
        case stale
        case other(String)
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Payload.PayloadValue.Proxy {
    public enum WafAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Payload.PayloadValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var entrypoint: String?
        public var path: String?
        @Named("readyState")
        public var readyState: String?
        @Named("serviceName")
        public var serviceName: String?
        public var step: String?

        public init(name: String, type: String, entrypoint: String? = nil, path: String? = nil, readyState: String? = nil, serviceName: String? = nil, step: String? = nil) {
            self.name = name
            self.type = type
            self.entrypoint = entrypoint
            self.path = path
            self.readyState = readyState
            self.serviceName = serviceName
            self.step = step
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Payload.PayloadValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Proxy: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var method: String
        public var timestamp: Double
        @Named("cacheId")
        public var cacheId: String?
        @Named("clientIp")
        public var clientIp: String?
        @Named("lambdaRegion")
        public var lambdaRegion: String?
        public var path: String?
        @Named("pathType")
        public var pathType: String?
        @Named("pathTypeVariant")
        public var pathTypeVariant: String?
        public var referer: String?
        public var region: String?
        @Named("responseByteSize")
        public var responseByteSize: Double?
        public var scheme: String?
        @Named("statusCode")
        public var statusCode: Double?
        @Named("userAgent")
        public var userAgent: [String]?
        @Named("vercelCache")
        public var vercelCache: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Payload.PayloadValue.Proxy.VercelCache?
        @Named("vercelId")
        public var vercelId: String?
        @Named("wafAction")
        public var wafAction: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Payload.PayloadValue.Proxy.WafAction?
        @Named("wafRuleId")
        public var wafRuleId: String?

        public init(
            host: String,
            method: String,
            timestamp: Double,
            cacheId: String? = nil,
            clientIp: String? = nil,
            lambdaRegion: String? = nil,
            path: String? = nil,
            pathType: String? = nil,
            pathTypeVariant: String? = nil,
            referer: String? = nil,
            region: String? = nil,
            responseByteSize: Double? = nil,
            scheme: String? = nil,
            statusCode: Double? = nil,
            userAgent: [String]? = nil,
            vercelCache: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Payload.PayloadValue.Proxy.VercelCache? = nil,
            vercelId: String? = nil,
            wafAction: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Payload.PayloadValue.Proxy.WafAction? = nil,
            wafRuleId: String? = nil
        ) {
            self.host = host
            self.method = method
            self.timestamp = timestamp
            self.cacheId = cacheId
            self.clientIp = clientIp
            self.lambdaRegion = lambdaRegion
            self.path = path
            self.pathType = pathType
            self.pathTypeVariant = pathTypeVariant
            self.referer = referer
            self.region = region
            self.responseByteSize = responseByteSize
            self.scheme = scheme
            self.statusCode = statusCode
            self.userAgent = userAgent
            self.vercelCache = vercelCache
            self.vercelId = vercelId
            self.wafAction = wafAction
            self.wafRuleId = wafRuleId
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Payload.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "command": .command
            case "delimiter": .delimiter
            case "deployment-state": .deploymentState
            case "edge-function-invocation": .edgeFunctionInvocation
            case "exit": .exit
            case "fatal": .fatal
            case "metric": .metric
            case "middleware": .middleware
            case "middleware-invocation": .middlewareInvocation
            case "report": .report
            case "stderr": .stderr
            case "stdout": .stdout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .command: "command"
        case .delimiter: "delimiter"
        case .deploymentState: "deployment-state"
        case .edgeFunctionInvocation: "edge-function-invocation"
        case .exit: "exit"
        case .fatal: "fatal"
        case .metric: "metric"
        case .middleware: "middleware"
        case .middlewareInvocation: "middleware-invocation"
        case .report: "report"
        case .stderr: "stderr"
        case .stdout: "stdout"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Payload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayloadValue: Hashable, Sendable, JSON.Coded {
        public var date: Double
        @Named("deploymentId")
        public var deploymentId: String
        public var id: String
        public var serial: String
        public var created: Double?
        public var info: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Payload.PayloadValue.Info?
        public var proxy: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Payload.PayloadValue.Proxy?
        @Named("requestId")
        public var requestId: String?
        @Named("statusCode")
        public var statusCode: Double?
        public var text: String?

        public init(
            date: Double,
            deploymentId: String,
            id: String,
            serial: String,
            created: Double? = nil,
            info: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Payload.PayloadValue.Info? = nil,
            proxy: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Payload.PayloadValue.Proxy? = nil,
            requestId: String? = nil,
            statusCode: Double? = nil,
            text: String? = nil
        ) {
            self.date = date
            self.deploymentId = deploymentId
            self.id = id
            self.serial = serial
            self.created = created
            self.info = info
            self.proxy = proxy
            self.requestId = requestId
            self.statusCode = statusCode
            self.text = text
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Payload {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case command
        case delimiter
        case deploymentState
        case edgeFunctionInvocation
        case exit
        case fatal
        case metric
        case middleware
        case middlewareInvocation
        case report
        case stderr
        case stdout
        case other(String)
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Id.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "warning": .warning
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .warning: "warning"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Id.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "command": .command
            case "delimiter": .delimiter
            case "deployment-state": .deploymentState
            case "edge-function-invocation": .edgeFunctionInvocation
            case "exit": .exit
            case "fatal": .fatal
            case "metric": .metric
            case "middleware": .middleware
            case "middleware-invocation": .middlewareInvocation
            case "report": .report
            case "stderr": .stderr
            case "stdout": .stdout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .command: "command"
        case .delimiter: "delimiter"
        case .deploymentState: "deployment-state"
        case .edgeFunctionInvocation: "edge-function-invocation"
        case .exit: "exit"
        case .fatal: "fatal"
        case .metric: "metric"
        case .middleware: "middleware"
        case .middlewareInvocation: "middleware-invocation"
        case .report: "report"
        case .stderr: "stderr"
        case .stdout: "stdout"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Id {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var entrypoint: String?
        public var path: String?
        @Named("readyState")
        public var readyState: String?
        @Named("serviceName")
        public var serviceName: String?
        public var step: String?

        public init(name: String, type: String, entrypoint: String? = nil, path: String? = nil, readyState: String? = nil, serviceName: String? = nil, step: String? = nil) {
            self.name = name
            self.type = type
            self.entrypoint = entrypoint
            self.path = path
            self.readyState = readyState
            self.serviceName = serviceName
            self.step = step
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Id {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case warning
        case other(String)
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Id {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case command
        case delimiter
        case deploymentState
        case edgeFunctionInvocation
        case exit
        case fatal
        case metric
        case middleware
        case middlewareInvocation
        case report
        case stderr
        case stdout
        case other(String)
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.AliasAssigned.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.AliasAssigned {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aliasAssigned = "alias-assigned"
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.AliasAssigned {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AliasError: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String

        public init(code: String, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.AliasAssigned {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AliasWarning: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var action: String?
        public var link: String?

        public init(code: String, message: String, action: String? = nil, link: String? = nil) {
            self.code = code
            self.message = message
            self.action = action
            self.link = link
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any` {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("alias-assigned") {
                    return .aliasAssigned(try VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.AliasAssigned.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["created", "date", "deploymentId", "id", "info", "serial", "type"]) {
                    return .id(try VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Id.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["created", "payload", "type"]) {
                    return .payload(try VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Payload.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .payload(let value): try VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Payload.coder.json(value)
                case .id(let value): try VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Id.coder.json(value)
                case .aliasAssigned(let value): try VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.AliasAssigned.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        public var created: Double
        public var payload: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Payload.PayloadValue
        public var type: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Payload.TypeValue

        public init(
            created: Double,
            payload: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Payload.PayloadValue,
            type: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Payload.TypeValue
        ) {
            self.created = created
            self.payload = payload
            self.type = type
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Id: Hashable, Sendable, JSON.Coded {
        public var created: Double
        public var date: Double
        @Named("deploymentId")
        public var deploymentId: String
        public var id: String
        public var info: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Id.Info
        public var serial: String
        public var type: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Id.TypeValue
        public var level: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Id.Level?
        public var text: String?

        public init(
            created: Double,
            date: Double,
            deploymentId: String,
            id: String,
            info: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Id.Info,
            serial: String,
            type: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Id.TypeValue,
            level: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Id.Level? = nil,
            text: String? = nil
        ) {
            self.created = created
            self.date = date
            self.deploymentId = deploymentId
            self.id = id
            self.info = info
            self.serial = serial
            self.type = type
            self.level = level
            self.text = text
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any` {
    @Coded(keys: .snake)
    public struct AliasAssigned: Hashable, Sendable, JSON.Coded {
        public var date: Double
        @Named("deploymentId")
        public var deploymentId: String
        public let type: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.AliasAssigned.TypeValue
        public var alias: [String]
        @Named("aliasError")
        public var aliasError: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.AliasAssigned.AliasError?
        @Named("aliasWarning")
        public var aliasWarning: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.AliasAssigned.AliasWarning?

        public init(
            date: Double,
            deploymentId: String,
            alias: [String],
            aliasError: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.AliasAssigned.AliasError? = nil,
            aliasWarning: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.AliasAssigned.AliasWarning? = nil
        ) {
            self.date = date
            self.deploymentId = deploymentId
            self.alias = alias
            self.aliasError = aliasError
            self.aliasWarning = aliasWarning
            self.type = .aliasAssigned
        }

        private init(
            date: Double,
            deploymentId: String,
            type: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.AliasAssigned.TypeValue,
            alias: [String],
            aliasError: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.AliasAssigned.AliasError?,
            aliasWarning: VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.AliasAssigned.AliasWarning?
        ) {
            self.date = date
            self.deploymentId = deploymentId
            self.type = type
            self.alias = alias
            self.aliasError = aliasError
            self.aliasWarning = aliasWarning
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["created", "date", "deploymentId", "id", "info", "serial", "type"]) {
                    return .date(try VercelContracts11.V3.Deployments.Events.Reply.ListStream.Date.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["created", "payload", "type"]) { return .payload(try VercelContracts11.V3.Deployments.Events.Reply.ListStream.Payload.coder.parse(json: json)) }
                if json.isObject { return .any(try VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .payload(let value): try VercelContracts11.V3.Deployments.Events.Reply.ListStream.Payload.coder.json(value)
                case .date(let value): try VercelContracts11.V3.Deployments.Events.Reply.ListStream.Date.coder.json(value)
                case .any(let value): try VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        public var created: Double
        public var payload: VercelContracts11.V3.Deployments.Events.Reply.ListStream.Payload.PayloadValue
        public var type: VercelContracts11.V3.Deployments.Events.Reply.ListStream.Payload.TypeValue

        public init(
            created: Double,
            payload: VercelContracts11.V3.Deployments.Events.Reply.ListStream.Payload.PayloadValue,
            type: VercelContracts11.V3.Deployments.Events.Reply.ListStream.Payload.TypeValue
        ) {
            self.created = created
            self.payload = payload
            self.type = type
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Date: Hashable, Sendable, JSON.Coded {
        public var created: Double
        public var date: Double
        @Named("deploymentId")
        public var deploymentId: String
        public var id: String
        public var info: VercelContracts11.V3.Deployments.Events.Reply.ListStream.Date.Info
        public var serial: String
        public var type: VercelContracts11.V3.Deployments.Events.Reply.ListStream.Date.TypeValue
        public var level: VercelContracts11.V3.Deployments.Events.Reply.ListStream.Date.Level?
        public var text: String?

        public init(
            created: Double,
            date: Double,
            deploymentId: String,
            id: String,
            info: VercelContracts11.V3.Deployments.Events.Reply.ListStream.Date.Info,
            serial: String,
            type: VercelContracts11.V3.Deployments.Events.Reply.ListStream.Date.TypeValue,
            level: VercelContracts11.V3.Deployments.Events.Reply.ListStream.Date.Level? = nil,
            text: String? = nil
        ) {
            self.created = created
            self.date = date
            self.deploymentId = deploymentId
            self.id = id
            self.info = info
            self.serial = serial
            self.type = type
            self.level = level
            self.text = text
        }
    }
}

extension VercelContracts11.V3.Deployments.Events.Reply.ListStream {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case payload(VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Payload)
        indirect case id(VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.Id)
        indirect case aliasAssigned(VercelContracts11.V3.Deployments.Events.Reply.ListStream.`Any`.AliasAssigned)
        case other(JSON)
    }
}
