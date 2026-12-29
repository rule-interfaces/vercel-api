public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data3: Hashable, Sendable, JSON.Coded {
        public let code: Vercel.Data3.Code
        public let message: Vercel.Data3.Message

        public init() {
            self.code = .sandboxStreamClosed
            self.message = .sandboxStreamWasClosedAndIsNotAcceptingCommands
        }

        private init(code: Vercel.Data3.Code, message: Vercel.Data3.Message) {
            self.code = code
            self.message = message
        }
    }
}

extension Vercel.Data3.Code {
    public var description: String { rawValue }
}

extension Vercel.Data3.Message {
    public var description: String { rawValue }
}

extension Vercel.Data3 {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sandboxStreamClosed = "sandbox_stream_closed"
    }
}

extension Vercel.Data3 {
    public enum Message: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sandboxStreamWasClosedAndIsNotAcceptingCommands = "Sandbox stream was closed and is not accepting commands."
    }
}
