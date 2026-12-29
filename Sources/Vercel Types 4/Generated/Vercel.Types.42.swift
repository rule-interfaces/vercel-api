import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    public enum GetDeploymentEventsReply: Hashable, Sendable, JSON.Coded {
        indirect case payload(Vercel.GetDeploymentEventsReply.Payload)
        indirect case date(Vercel.GetDeploymentEventsReply.Date)
        indirect case any(Vercel.GetDeploymentEventsReply.`Any`)
        case other(JSON)
    }
}

extension Vercel.GetDeploymentEventsReply.Payload.TypeValue {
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

extension Vercel.GetDeploymentEventsReply.Payload {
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

extension Vercel.GetDeploymentEventsReply.Date.Level {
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

extension Vercel.GetDeploymentEventsReply.Date.TypeValue {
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

extension Vercel.GetDeploymentEventsReply.Date {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case warning
        case other(String)
    }
}

extension Vercel.GetDeploymentEventsReply.Date {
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

extension Vercel.GetDeploymentEventsReply.`Any`.Payload.TypeValue {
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

extension Vercel.GetDeploymentEventsReply.`Any`.Payload {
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

extension Vercel.GetDeploymentEventsReply.`Any`.Id.Level {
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

extension Vercel.GetDeploymentEventsReply.`Any`.Id.TypeValue {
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

extension Vercel.GetDeploymentEventsReply.`Any`.Id {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case warning
        case other(String)
    }
}

extension Vercel.GetDeploymentEventsReply.`Any`.Id {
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

extension Vercel.GetDeploymentEventsReply.`Any`.AliasAssigned.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GetDeploymentEventsReply.`Any`.AliasAssigned {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aliasAssigned = "alias-assigned"
    }
}

extension Vercel.GetDeploymentEventsReply.`Any` {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("alias-assigned") { return .aliasAssigned(try Vercel.GetDeploymentEventsReply.`Any`.AliasAssigned.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["created", "date", "deploymentId", "id", "info", "serial", "type"]) {
                    return .id(try Vercel.GetDeploymentEventsReply.`Any`.Id.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["created", "payload", "type"]) { return .payload(try Vercel.GetDeploymentEventsReply.`Any`.Payload.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .payload(let value): try Vercel.GetDeploymentEventsReply.`Any`.Payload.coder.json(value)
                case .id(let value): try Vercel.GetDeploymentEventsReply.`Any`.Id.coder.json(value)
                case .aliasAssigned(let value): try Vercel.GetDeploymentEventsReply.`Any`.AliasAssigned.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.GetDeploymentEventsReply.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        public var created: Double
        public var payload: Vercel.Payload
        public var type: Vercel.GetDeploymentEventsReply.`Any`.Payload.TypeValue

        public init(created: Double, payload: Vercel.Payload, type: Vercel.GetDeploymentEventsReply.`Any`.Payload.TypeValue) {
            self.created = created
            self.payload = payload
            self.type = type
        }
    }
}

extension Vercel.GetDeploymentEventsReply.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Id: Hashable, Sendable, JSON.Coded {
        public var created: Double
        public var date: Double
        @Named("deploymentId")
        public var deploymentId: String
        public var id: String
        public var info: Vercel.Info
        public var serial: String
        public var type: Vercel.GetDeploymentEventsReply.`Any`.Id.TypeValue
        public var level: Vercel.GetDeploymentEventsReply.`Any`.Id.Level?
        public var text: String?

        public init(
            created: Double,
            date: Double,
            deploymentId: String,
            id: String,
            info: Vercel.Info,
            serial: String,
            type: Vercel.GetDeploymentEventsReply.`Any`.Id.TypeValue,
            level: Vercel.GetDeploymentEventsReply.`Any`.Id.Level? = nil,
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

extension Vercel.GetDeploymentEventsReply.`Any` {
    @Coded(keys: .snake)
    public struct AliasAssigned: Hashable, Sendable, JSON.Coded {
        public var date: Double
        @Named("deploymentId")
        public var deploymentId: String
        public let type: Vercel.GetDeploymentEventsReply.`Any`.AliasAssigned.TypeValue
        public var alias: [String]
        @Named("aliasError")
        public var aliasError: Vercel.AliasError?
        @Named("aliasWarning")
        public var aliasWarning: Vercel.AliasWarning?

        public init(date: Double, deploymentId: String, alias: [String], aliasError: Vercel.AliasError? = nil, aliasWarning: Vercel.AliasWarning? = nil) {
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
            type: Vercel.GetDeploymentEventsReply.`Any`.AliasAssigned.TypeValue,
            alias: [String],
            aliasError: Vercel.AliasError?,
            aliasWarning: Vercel.AliasWarning?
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

extension Vercel.GetDeploymentEventsReply {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["created", "date", "deploymentId", "id", "info", "serial", "type"]) {
                    return .date(try Vercel.GetDeploymentEventsReply.Date.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["created", "payload", "type"]) { return .payload(try Vercel.GetDeploymentEventsReply.Payload.coder.parse(json: json)) }
                if json.isObject { return .any(try Vercel.GetDeploymentEventsReply.`Any`.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .payload(let value): try Vercel.GetDeploymentEventsReply.Payload.coder.json(value)
                case .date(let value): try Vercel.GetDeploymentEventsReply.Date.coder.json(value)
                case .any(let value): try Vercel.GetDeploymentEventsReply.`Any`.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.GetDeploymentEventsReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        public var created: Double
        public var payload: Vercel.Payload
        public var type: Vercel.GetDeploymentEventsReply.Payload.TypeValue

        public init(created: Double, payload: Vercel.Payload, type: Vercel.GetDeploymentEventsReply.Payload.TypeValue) {
            self.created = created
            self.payload = payload
            self.type = type
        }
    }
}

extension Vercel.GetDeploymentEventsReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Date: Hashable, Sendable, JSON.Coded {
        public var created: Double
        public var date: Double
        @Named("deploymentId")
        public var deploymentId: String
        public var id: String
        public var info: Vercel.Info
        public var serial: String
        public var type: Vercel.GetDeploymentEventsReply.Date.TypeValue
        public var level: Vercel.GetDeploymentEventsReply.Date.Level?
        public var text: String?

        public init(
            created: Double,
            date: Double,
            deploymentId: String,
            id: String,
            info: Vercel.Info,
            serial: String,
            type: Vercel.GetDeploymentEventsReply.Date.TypeValue,
            level: Vercel.GetDeploymentEventsReply.Date.Level? = nil,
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

extension Vercel.GetDeploymentEventsReply {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case payload(Vercel.GetDeploymentEventsReply.`Any`.Payload)
        indirect case id(Vercel.GetDeploymentEventsReply.`Any`.Id)
        indirect case aliasAssigned(Vercel.GetDeploymentEventsReply.`Any`.AliasAssigned)
        case other(JSON)
    }
}
