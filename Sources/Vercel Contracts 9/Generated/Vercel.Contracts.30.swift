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
public import Vercel_Types_2

extension VercelContracts9.V2.Sandboxes.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cmd: Cmd.Interface, Sendable {
        public protocol Interface {
            var logs: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs { get }
            func get(
                sessionId: String,
                _ query: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.GetSessionIdQuery
            ) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.GetSessionIdQuery
            func createStream(
                sessionId: String,
                _ query: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.CreateQuery,
                _ request: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.Create
            ) async throws(Vercel.Failure) -> HTTP.Stream<VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream, Vercel.Failure>
            func create(
                sessionId: String,
                _ query: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.CreateQuery,
                _ request: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.Create
            func get(
                sessionId: String,
                cmdId: String,
                _ query: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.GetSessionIdCmdIdQuery
            ) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.GetSessionIdCmdId
            func kill(
                sessionId: String,
                cmdId: String,
                _ query: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.KillQuery,
                _ request: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.Kill
            ) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.Kill
            func stdin(
                sessionId: String,
                cmdId: String,
                _ query: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.StdinQuery,
                _ request: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.Stdin
            ) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.Stdin
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd: HTTP.Interface {}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.GetSessionIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/sandboxes/sessions"
        \.sessionId
        "cmd"
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.GetSessionIdQuery.self)
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/sandboxes/sessions"
        \.sessionId
        "cmd"
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.Create.self, marking: "wait", as: false)
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.CreateStream: HTTP.Streaming {
    public typealias Part = VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/sandboxes/sessions"
        \.sessionId
        "cmd"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/x-ndjson"))
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.Create.self, marking: "wait", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.GetSessionIdCmdId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/sandboxes/sessions"
        \.sessionId
        "cmd"
        \.cmdId
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.GetSessionIdCmdIdQuery.self)
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Kill: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/sandboxes/sessions"
        \.sessionId
        "cmd"
        \.cmdId
        "kill"
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.KillQuery.self)
        HTTP.Body.json(VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.Kill.self)
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Stdin: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/sandboxes/sessions"
        \.sessionId
        "cmd"
        \.cmdId
        "stdin"
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.StdinQuery.self)
        HTTP.Body.json(VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.Stdin.self)
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd {
    public enum Request {}
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSessionIdQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request {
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

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var command: String
        public var args: [String]?
        public var cwd: String?
        public var env: [String: String]?
        public var sudo: Bool?
        public var logs: Bool?
        public var timeout: Int64?
        @Named("attachStdin")
        public var attachStdin: Bool?

        public init(command: String, args: [String]? = nil, cwd: String? = nil, env: [String: String]? = nil, sudo: Bool? = nil, logs: Bool? = nil, timeout: Int64? = nil, attachStdin: Bool? = nil) {
            self.command = command
            self.args = args
            self.cwd = cwd
            self.env = env
            self.sudo = sudo
            self.logs = logs
            self.timeout = timeout
            self.attachStdin = attachStdin
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSessionIdCmdIdQuery: Hashable, Sendable, Form.Coded {
        public var wait: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.GetSessionIdCmdIdQuery.Wait?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(wait: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.GetSessionIdCmdIdQuery.Wait? = nil, teamId: String? = nil, slug: String? = nil) {
            self.wait = wait
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct KillQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kill: Hashable, Sendable, JSON.Coded {
        public var signal: Double

        public init(signal: Double) {
            self.signal = signal
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StdinQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stdin: Hashable, Sendable, JSON.Coded {
        public var data: String?
        public var offset: Int64?
        public var close: Bool?

        public init(data: String? = nil, offset: Int64? = nil, close: Bool? = nil) {
            self.data = data
            self.offset = offset
            self.close = close
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd {
    public enum Reply {}
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSessionIdQuery: Hashable, Sendable, JSON.Coded {
        public var commands: [Vercel.SessionCommand]

        public init(commands: [Vercel.SessionCommand]) {
            self.commands = commands
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var command: Vercel.SessionCommand

        public init(command: Vercel.SessionCommand) {
            self.command = command
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply {
    public enum CreateStream: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream.Object)
        indirect case command(VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream.Command)
        indirect case object2(VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream.Object2)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSessionIdCmdId: Hashable, Sendable, JSON.Coded {
        public var command: Vercel.SessionCommand

        public init(command: Vercel.SessionCommand) {
            self.command = command
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kill: Hashable, Sendable, JSON.Coded {
        public var command: Vercel.SessionCommand

        public init(command: Vercel.SessionCommand) {
            self.command = command
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stdin: Hashable, Sendable, JSON.Coded {
        public var command: Vercel.SessionCommand
        @Named("bytesWritten")
        public var bytesWritten: Double?

        public init(command: Vercel.SessionCommand, bytesWritten: Double? = nil) {
            self.command = command
            self.bytesWritten = bytesWritten
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream.Object2.Data.Code {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream.Object2.Data.Message {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream.Object2.Data {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sandboxStreamClosed = "sandbox_stream_closed"
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream.Object2.Data {
    public enum Message: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sandboxStreamWasClosedAndIsNotAcceptingCommands = "Sandbox stream was closed and is not accepting commands."
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream.Object2.Data.Code
        public let message: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream.Object2.Data.Message

        public init() {
            self.code = .sandboxStreamClosed
            self.message = .sandboxStreamWasClosedAndIsNotAcceptingCommands
        }

        private init(
            code: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream.Object2.Data.Code,
            message: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream.Object2.Data.Message
        ) {
            self.code = code
            self.message = message
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["data", "stream"]) {
                    do throws(JSON.Error) {
                        return .object(try VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["data", "stream"]) { return .object2(try VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream.Object2.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["command"]) { return .command(try VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream.Command.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream.Object.coder.json(value)
                case .command(let value): try VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream.Command.coder.json(value)
                case .object2(let value): try VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var data: String
        public var stream: String

        public init(data: String, stream: String) {
            self.data = data
            self.stream = stream
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Command: Hashable, Sendable, JSON.Coded {
        public var command: Vercel.SessionCommand

        public init(command: Vercel.SessionCommand) {
            self.command = command
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var data: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream.Object2.Data
        public var stream: String

        public init(data: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Reply.CreateStream.Object2.Data, stream: String) {
            self.data = data
            self.stream = stream
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.GetSessionIdCmdIdQuery.Wait {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Request.GetSessionIdCmdIdQuery {
    public enum Wait: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}
