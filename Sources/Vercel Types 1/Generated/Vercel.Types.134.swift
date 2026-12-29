public import JSON
public import JSON_Macros

extension Vercel {
    public enum Conclusion: Hashable, Sendable, JSON.Coded {
        indirect case succeeded(Vercel.Conclusion.Succeeded)
        indirect case cached(Vercel.Conclusion.Cached)
        indirect case failed(Vercel.Conclusion.Failed)
        indirect case skipped(Vercel.Conclusion.Skipped)
        case other(JSON)
    }
}

extension Vercel.Conclusion.Succeeded.Result {
    public var description: String { rawValue }
}

extension Vercel.Conclusion.Succeeded {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case succeeded
    }
}

extension Vercel.Conclusion.Cached.Result {
    public var description: String { rawValue }
}

extension Vercel.Conclusion.Cached {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cached
    }
}

extension Vercel.Conclusion.Failed.Result {
    public var description: String { rawValue }
}

extension Vercel.Conclusion.Failed {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}

extension Vercel.Conclusion.Skipped.Result {
    public var description: String { rawValue }
}

extension Vercel.Conclusion.Skipped {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skipped
    }
}

extension Vercel.Conclusion {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["result"] == .string("failed") { return .failed(try Vercel.Conclusion.Failed.coder.parse(json: json)) }
                if json.isObject && json["result"] == .string("skipped") { return .skipped(try Vercel.Conclusion.Skipped.coder.parse(json: json)) }
                if json.isObject && json["result"] == .string("succeeded") { return .succeeded(try Vercel.Conclusion.Succeeded.coder.parse(json: json)) }
                if json.isObject && json["result"] == .string("cached") { return .cached(try Vercel.Conclusion.Cached.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .succeeded(let value): try Vercel.Conclusion.Succeeded.coder.json(value)
                case .cached(let value): try Vercel.Conclusion.Cached.coder.json(value)
                case .failed(let value): try Vercel.Conclusion.Failed.coder.json(value)
                case .skipped(let value): try Vercel.Conclusion.Skipped.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Succeeded: Hashable, Sendable, JSON.Coded {
        public let result: Vercel.Conclusion.Succeeded.Result

        public init() {
            self.result = .succeeded
        }

        private init(result: Vercel.Conclusion.Succeeded.Result) {
            self.result = result
        }
    }
}

extension Vercel.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cached: Hashable, Sendable, JSON.Coded {
        public let result: Vercel.Conclusion.Cached.Result

        public init() {
            self.result = .cached
        }

        private init(result: Vercel.Conclusion.Cached.Result) {
            self.result = result
        }
    }
}

extension Vercel.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Failed: Hashable, Sendable, JSON.Coded {
        public let result: Vercel.Conclusion.Failed.Result
        public var reason: String
        public var message: String?

        public init(reason: String, message: String? = nil) {
            self.reason = reason
            self.message = message
            self.result = .failed
        }

        private init(result: Vercel.Conclusion.Failed.Result, reason: String, message: String?) {
            self.result = result
            self.reason = reason
            self.message = message
        }
    }
}

extension Vercel.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skipped: Hashable, Sendable, JSON.Coded {
        public let result: Vercel.Conclusion.Skipped.Result
        public var reason: String

        public init(reason: String) {
            self.reason = reason
            self.result = .skipped
        }

        private init(result: Vercel.Conclusion.Skipped.Result, reason: String) {
            self.result = result
            self.reason = reason
        }
    }
}
