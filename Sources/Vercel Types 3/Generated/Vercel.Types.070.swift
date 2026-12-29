import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Run: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        @Named("invocationAttempt")
        public var invocationAttempt: Double
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        public var attempt: Double
        @Named("createdAt")
        public var createdAt: Double
        public var started: Vercel.BootstrappingStarted?
        public var completed: Vercel.Run.Completed?

        public init(
            invocationId: String,
            invocationAttempt: Double,
            jobDefinitionId: String,
            attempt: Double,
            createdAt: Double,
            started: Vercel.BootstrappingStarted? = nil,
            completed: Vercel.Run.Completed? = nil
        ) {
            self.invocationId = invocationId
            self.invocationAttempt = invocationAttempt
            self.jobDefinitionId = jobDefinitionId
            self.attempt = attempt
            self.createdAt = createdAt
            self.started = started
            self.completed = completed
        }
    }
}

extension Vercel.Run.Completed.Conclusion.Succeeded.Result {
    public var description: String { rawValue }
}

extension Vercel.Run.Completed.Conclusion.Succeeded {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case succeeded
    }
}

extension Vercel.Run.Completed.Conclusion.Failed.Result {
    public var description: String { rawValue }
}

extension Vercel.Run.Completed.Conclusion.Failed {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}

extension Vercel.Run.Completed.Conclusion.Skipped.Result {
    public var description: String { rawValue }
}

extension Vercel.Run.Completed.Conclusion.Skipped {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skipped
    }
}

extension Vercel.Run.Completed.Conclusion {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["result"] == .string("failed") { return .failed(try Vercel.Run.Completed.Conclusion.Failed.coder.parse(json: json)) }
                if json.isObject && json["result"] == .string("skipped") { return .skipped(try Vercel.Run.Completed.Conclusion.Skipped.coder.parse(json: json)) }
                if json.isObject && json["result"] == .string("succeeded") { return .succeeded(try Vercel.Run.Completed.Conclusion.Succeeded.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .succeeded(let value): try Vercel.Run.Completed.Conclusion.Succeeded.coder.json(value)
                case .failed(let value): try Vercel.Run.Completed.Conclusion.Failed.coder.json(value)
                case .skipped(let value): try Vercel.Run.Completed.Conclusion.Skipped.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Run.Completed.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Succeeded: Hashable, Sendable, JSON.Coded {
        public let result: Vercel.Run.Completed.Conclusion.Succeeded.Result

        public init() {
            self.result = .succeeded
        }

        private init(result: Vercel.Run.Completed.Conclusion.Succeeded.Result) {
            self.result = result
        }
    }
}

extension Vercel.Run.Completed.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Failed: Hashable, Sendable, JSON.Coded {
        public let result: Vercel.Run.Completed.Conclusion.Failed.Result
        public var reason: String

        public init(reason: String) {
            self.reason = reason
            self.result = .failed
        }

        private init(result: Vercel.Run.Completed.Conclusion.Failed.Result, reason: String) {
            self.result = result
            self.reason = reason
        }
    }
}

extension Vercel.Run.Completed.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skipped: Hashable, Sendable, JSON.Coded {
        public let result: Vercel.Run.Completed.Conclusion.Skipped.Result
        public var reason: String

        public init(reason: String) {
            self.reason = reason
            self.result = .skipped
        }

        private init(result: Vercel.Run.Completed.Conclusion.Skipped.Result, reason: String) {
            self.result = result
            self.reason = reason
        }
    }
}

extension Vercel.Run.Completed {
    public enum Conclusion: Hashable, Sendable, JSON.Coded {
        indirect case succeeded(Vercel.Run.Completed.Conclusion.Succeeded)
        indirect case failed(Vercel.Run.Completed.Conclusion.Failed)
        indirect case skipped(Vercel.Run.Completed.Conclusion.Skipped)
        case other(JSON)
    }
}

extension Vercel.Run {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Completed: Hashable, Sendable, JSON.Coded {
        @Named("completedAt")
        public var completedAt: Double
        public var conclusion: Vercel.Run.Completed.Conclusion

        public init(completedAt: Double, conclusion: Vercel.Run.Completed.Conclusion) {
            self.completedAt = completedAt
            self.conclusion = conclusion
        }
    }
}
