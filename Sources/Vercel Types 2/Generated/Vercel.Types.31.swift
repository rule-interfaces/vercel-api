import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionCommand: Hashable, Sendable, JSON.Coded {
        public var args: [String]
        public var cwd: String
        public var id: String
        public var name: String
        @Named("sessionId")
        public var sessionId: String
        @Named("startedAt")
        public var startedAt: Double
        @Named("durationMs")
        public var durationMs: Double?
        @Named("exitCode")
        public var exitCode: Double?

        public init(args: [String], cwd: String, id: String, name: String, sessionId: String, startedAt: Double, durationMs: Double? = nil, exitCode: Double? = nil) {
            self.args = args
            self.cwd = cwd
            self.id = id
            self.name = name
            self.sessionId = sessionId
            self.startedAt = startedAt
            self.durationMs = durationMs
            self.exitCode = exitCode
        }
    }
}
