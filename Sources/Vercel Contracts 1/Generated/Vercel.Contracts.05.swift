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

extension VercelContracts1.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Traces: Traces.Interface, Sendable {
        public protocol Interface {
            var session: VercelContracts1.V1.Projects.Traces.Session { get }
            func list(_ query: VercelContracts1.V1.Projects.Traces.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.Traces.Reply.List
        }
    }
}

extension VercelContracts1.V1.Projects.Traces: HTTP.Interface {}

extension VercelContracts1.V1.Projects.Traces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects/traces"
        HTTP.Query.form(VercelContracts1.V1.Projects.Traces.Request.ListQuery.self)
    }
}

extension VercelContracts1.V1.Projects.Traces {
    public enum Request {}
}

extension VercelContracts1.V1.Projects.Traces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("requestId")
        public var requestId: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String, requestId: String, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.requestId = requestId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Projects.Traces {
    public enum Reply {}
}

extension VercelContracts1.V1.Projects.Traces.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var trace: VercelContracts1.V1.Projects.Traces.Reply.List.Trace

        public init(trace: VercelContracts1.V1.Projects.Traces.Reply.List.Trace) {
            self.trace = trace
        }
    }
}

extension VercelContracts1.V1.Projects.Traces.Reply.List.Trace.Spans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Events: Hashable, Sendable, JSON.Coded {
        public var attributes: JSON
        public var name: String
        public var timestamp: [Double]

        public init(attributes: JSON, name: String, timestamp: [Double]) {
            self.attributes = attributes
            self.name = name
            self.timestamp = timestamp
        }
    }
}

extension VercelContracts1.V1.Projects.Traces.Reply.List.Trace.Spans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Library: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var version: String?

        public init(name: String, version: String? = nil) {
            self.name = name
            self.version = version
        }
    }
}

extension VercelContracts1.V1.Projects.Traces.Reply.List.Trace.Spans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Status: Hashable, Sendable, JSON.Coded {
        public var code: Double
        public var message: String?

        public init(code: Double, message: String? = nil) {
            self.code = code
            self.message = message
        }
    }
}

extension VercelContracts1.V1.Projects.Traces.Reply.List.Trace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resources: Hashable, Sendable, JSON.Coded {
        public var attributes: [String: String]
        public var name: String

        public init(attributes: [String: String], name: String) {
            self.attributes = attributes
            self.name = name
        }
    }
}

extension VercelContracts1.V1.Projects.Traces.Reply.List.Trace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Spans: Hashable, Sendable, JSON.Coded {
        public var attributes: JSON
        public var duration: [Double]
        @Named("endTime")
        public var endTime: [Double]
        public var events: [VercelContracts1.V1.Projects.Traces.Reply.List.Trace.Spans.Events]
        public var kind: Double
        public var library: VercelContracts1.V1.Projects.Traces.Reply.List.Trace.Spans.Library
        public var links: [JSON]
        public var name: String
        public var resource: String
        @Named("spanId")
        public var spanId: String
        @Named("startTime")
        public var startTime: [Double]
        public var status: VercelContracts1.V1.Projects.Traces.Reply.List.Trace.Spans.Status
        @Named("traceFlags")
        public var traceFlags: Double
        @Named("parentSpanId")
        public var parentSpanId: String?
        @Named("traceState")
        public var traceState: String?

        public init(
            attributes: JSON,
            duration: [Double],
            endTime: [Double],
            events: [VercelContracts1.V1.Projects.Traces.Reply.List.Trace.Spans.Events],
            kind: Double,
            library: VercelContracts1.V1.Projects.Traces.Reply.List.Trace.Spans.Library,
            links: [JSON],
            name: String,
            resource: String,
            spanId: String,
            startTime: [Double],
            status: VercelContracts1.V1.Projects.Traces.Reply.List.Trace.Spans.Status,
            traceFlags: Double,
            parentSpanId: String? = nil,
            traceState: String? = nil
        ) {
            self.attributes = attributes
            self.duration = duration
            self.endTime = endTime
            self.events = events
            self.kind = kind
            self.library = library
            self.links = links
            self.name = name
            self.resource = resource
            self.spanId = spanId
            self.startTime = startTime
            self.status = status
            self.traceFlags = traceFlags
            self.parentSpanId = parentSpanId
            self.traceState = traceState
        }
    }
}

extension VercelContracts1.V1.Projects.Traces.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Trace: Hashable, Sendable, JSON.Coded {
        public var spans: [VercelContracts1.V1.Projects.Traces.Reply.List.Trace.Spans]
        @Named("traceId")
        public var traceId: String
        public var resources: [VercelContracts1.V1.Projects.Traces.Reply.List.Trace.Resources]?
        @Named("rootSpanId")
        public var rootSpanId: String?

        public init(
            spans: [VercelContracts1.V1.Projects.Traces.Reply.List.Trace.Spans],
            traceId: String,
            resources: [VercelContracts1.V1.Projects.Traces.Reply.List.Trace.Resources]? = nil,
            rootSpanId: String? = nil
        ) {
            self.spans = spans
            self.traceId = traceId
            self.resources = resources
            self.rootSpanId = rootSpanId
        }
    }
}
