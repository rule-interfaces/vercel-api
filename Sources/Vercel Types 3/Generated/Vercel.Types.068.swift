public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRepositoryReply: Hashable, Sendable, JSON.Coded {
        public var repository: Vercel.VcrRepository

        public init(repository: Vercel.VcrRepository) {
            self.repository = repository
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetVercelCiInvocationLogsReply: Hashable, Sendable, JSON.Coded {
        public var lines: [Vercel.Lines]

        public init(lines: [Vercel.Lines]) {
            self.lines = lines
        }
    }
}
