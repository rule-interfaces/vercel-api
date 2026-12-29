import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    public enum ExperimentalTriggers: Hashable, Sendable, JSON.Coded {
        indirect case queueV1beta(Vercel.ExperimentalTriggers.QueueV1beta)
        indirect case queueV2beta(Vercel.ExperimentalTriggers.QueueV2beta)
        indirect case scheduleV1beta(Vercel.ExperimentalTriggers.ScheduleV1beta)
        indirect case queueV1(Vercel.ExperimentalTriggers.QueueV1)
        case other(JSON)
    }
}

extension Vercel.ExperimentalTriggers.QueueV1beta.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ExperimentalTriggers.QueueV1beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV1beta = "queue/v1beta"
    }
}

extension Vercel.ExperimentalTriggers.QueueV2beta.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ExperimentalTriggers.QueueV2beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV2beta = "queue/v2beta"
    }
}

extension Vercel.ExperimentalTriggers.ScheduleV1beta.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ExperimentalTriggers.ScheduleV1beta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scheduleV1beta = "schedule/v1beta"
    }
}

extension Vercel.ExperimentalTriggers.QueueV1.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ExperimentalTriggers.QueueV1 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queueV1 = "queue/v1"
    }
}

extension Vercel.ExperimentalTriggers {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("queue/v1beta") { return .queueV1beta(try Vercel.ExperimentalTriggers.QueueV1beta.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("queue/v2beta") { return .queueV2beta(try Vercel.ExperimentalTriggers.QueueV2beta.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("schedule/v1beta") { return .scheduleV1beta(try Vercel.ExperimentalTriggers.ScheduleV1beta.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("queue/v1") { return .queueV1(try Vercel.ExperimentalTriggers.QueueV1.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .queueV1beta(let value): try Vercel.ExperimentalTriggers.QueueV1beta.coder.json(value)
                case .queueV2beta(let value): try Vercel.ExperimentalTriggers.QueueV2beta.coder.json(value)
                case .scheduleV1beta(let value): try Vercel.ExperimentalTriggers.ScheduleV1beta.coder.json(value)
                case .queueV1(let value): try Vercel.ExperimentalTriggers.QueueV1.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.ExperimentalTriggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV1beta: Hashable, Sendable, JSON.Coded {
        public var consumer: String
        public var topic: String
        public let type: Vercel.ExperimentalTriggers.QueueV1beta.TypeValue
        @Named("initialDelaySeconds")
        public var initialDelaySeconds: Double?
        @Named("maxConcurrency")
        public var maxConcurrency: Double?
        @Named("maxDeliveries")
        public var maxDeliveries: Double?
        @Named("retryAfterSeconds")
        public var retryAfterSeconds: Double?

        public init(consumer: String, topic: String, initialDelaySeconds: Double? = nil, maxConcurrency: Double? = nil, maxDeliveries: Double? = nil, retryAfterSeconds: Double? = nil) {
            self.consumer = consumer
            self.topic = topic
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
            self.type = .queueV1beta
        }

        private init(
            consumer: String,
            topic: String,
            type: Vercel.ExperimentalTriggers.QueueV1beta.TypeValue,
            initialDelaySeconds: Double?,
            maxConcurrency: Double?,
            maxDeliveries: Double?,
            retryAfterSeconds: Double?
        ) {
            self.consumer = consumer
            self.topic = topic
            self.type = type
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
        }
    }
}

extension Vercel.ExperimentalTriggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV2beta: Hashable, Sendable, JSON.Coded {
        public var topic: String
        public let type: Vercel.ExperimentalTriggers.QueueV2beta.TypeValue
        @Named("initialDelaySeconds")
        public var initialDelaySeconds: Double?
        @Named("maxConcurrency")
        public var maxConcurrency: Double?
        @Named("maxDeliveries")
        public var maxDeliveries: Double?
        @Named("retryAfterSeconds")
        public var retryAfterSeconds: Double?

        public init(topic: String, initialDelaySeconds: Double? = nil, maxConcurrency: Double? = nil, maxDeliveries: Double? = nil, retryAfterSeconds: Double? = nil) {
            self.topic = topic
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
            self.type = .queueV2beta
        }

        private init(
            topic: String,
            type: Vercel.ExperimentalTriggers.QueueV2beta.TypeValue,
            initialDelaySeconds: Double?,
            maxConcurrency: Double?,
            maxDeliveries: Double?,
            retryAfterSeconds: Double?
        ) {
            self.topic = topic
            self.type = type
            self.initialDelaySeconds = initialDelaySeconds
            self.maxConcurrency = maxConcurrency
            self.maxDeliveries = maxDeliveries
            self.retryAfterSeconds = retryAfterSeconds
        }
    }
}

extension Vercel.ExperimentalTriggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleV1beta: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.ExperimentalTriggers.ScheduleV1beta.TypeValue

        public init() {
            self.type = .scheduleV1beta
        }

        private init(type: Vercel.ExperimentalTriggers.ScheduleV1beta.TypeValue) {
            self.type = type
        }
    }
}

extension Vercel.ExperimentalTriggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueV1: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.ExperimentalTriggers.QueueV1.TypeValue

        public init() {
            self.type = .queueV1
        }

        private init(type: Vercel.ExperimentalTriggers.QueueV1.TypeValue) {
            self.type = type
        }
    }
}
