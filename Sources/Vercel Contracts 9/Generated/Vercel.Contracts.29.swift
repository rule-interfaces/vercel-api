public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func getStream(
                sessionId: String,
                cmdId: String,
                _ query: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Request.GetQuery
            ) async throws(Vercel.Failure) -> HTTP.Stream<VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Reply.GetStream, Vercel.Failure>
            func get(sessionId: String, cmdId: String, _ query: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Request.GetQuery) async throws(Vercel.Failure) -> [Byte]
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs: HTTP.Interface {}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/sandboxes/sessions"
        \.sessionId
        "cmd"
        \.cmdId
        "logs"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.vercel.sandbox.command-stream+cbor-seq"))
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Vercel.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "vnd.vercel.sandbox.command-stream+cbor-seq"), or: Vercel.Failure.refusal)
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.GetStream: HTTP.Streaming {
    public typealias Part = VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Reply.GetStream

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/sandboxes/sessions"
        \.sessionId
        "cmd"
        \.cmdId
        "logs"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/x-ndjson"))
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Request.GetQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs {
    public enum Request {}
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Request {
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

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs {
    public enum Reply {}
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Reply {
    public enum GetStream: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Reply.GetStream.Object)
        indirect case object2(VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Reply.GetStream.Object2)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Reply.GetStream.Object2.Data.Code {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Reply.GetStream.Object2.Data.Message {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Reply.GetStream.Object2.Data {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sandboxStreamClosed = "sandbox_stream_closed"
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Reply.GetStream.Object2.Data {
    public enum Message: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sandboxStreamWasClosedAndIsNotAcceptingCommands = "Sandbox stream was closed and is not accepting commands."
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Reply.GetStream.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Reply.GetStream.Object2.Data.Code
        public let message: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Reply.GetStream.Object2.Data.Message

        public init() {
            self.code = .sandboxStreamClosed
            self.message = .sandboxStreamWasClosedAndIsNotAcceptingCommands
        }

        private init(
            code: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Reply.GetStream.Object2.Data.Code,
            message: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Reply.GetStream.Object2.Data.Message
        ) {
            self.code = code
            self.message = message
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Reply.GetStream {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["data", "stream"]) {
                    do throws(JSON.Error) {
                        return .object(try VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Reply.GetStream.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["data", "stream"]) { return .object2(try VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Reply.GetStream.Object2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Reply.GetStream.Object.coder.json(value)
                case .object2(let value): try VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Reply.GetStream.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Reply.GetStream {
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

extension VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Reply.GetStream {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var data: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Reply.GetStream.Object2.Data
        public var stream: String

        public init(data: VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Reply.GetStream.Object2.Data, stream: String) {
            self.data = data
            self.stream = stream
        }
    }
}
