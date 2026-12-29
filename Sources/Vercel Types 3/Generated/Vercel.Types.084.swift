public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunSessionCommandReply: Hashable, Sendable, JSON.Coded {
        public var command: Vercel.SessionCommand

        public init(command: Vercel.SessionCommand) {
            self.command = command
        }
    }
}
