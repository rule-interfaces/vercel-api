import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum VcrImageLayer: Hashable, Sendable, JSON.Coded {
        indirect case from(Vercel.VcrImageLayer.From)
        indirect case run(Vercel.VcrImageLayer.Run)
        indirect case env(Vercel.VcrImageLayer.Env)
        indirect case value(Vercel.VcrImageLayer.Value)
        case other(JSON)
    }
}

extension Vercel.VcrImageLayer.From.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADD": .add
            case "ARG": .arg
            case "CMD": .cmd
            case "COPY": .copy
            case "ENTRYPOINT": .entrypoint
            case "ENV": .env
            case "EXPOSE": .expose
            case "FROM": .from
            case "HEALTHCHECK": .healthcheck
            case "LABEL": .label
            case "ONBUILD": .onbuild
            case "RUN": .run
            case "SHELL": .shell
            case "STOPSIGNAL": .stopsignal
            case "UNKNOWN": .unknown
            case "USER": .user
            case "VOLUME": .volume
            case "WORKDIR": .workdir
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "ADD"
        case .arg: "ARG"
        case .cmd: "CMD"
        case .copy: "COPY"
        case .entrypoint: "ENTRYPOINT"
        case .env: "ENV"
        case .expose: "EXPOSE"
        case .from: "FROM"
        case .healthcheck: "HEALTHCHECK"
        case .label: "LABEL"
        case .onbuild: "ONBUILD"
        case .run: "RUN"
        case .shell: "SHELL"
        case .stopsignal: "STOPSIGNAL"
        case .unknown: "UNKNOWN"
        case .user: "USER"
        case .volume: "VOLUME"
        case .workdir: "WORKDIR"
        case .other(let value): value
        }
    }
}

extension Vercel.VcrImageLayer.From.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.VcrImageLayer.From {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case arg
        case cmd
        case copy
        case entrypoint
        case env
        case expose
        case from
        case healthcheck
        case label
        case onbuild
        case run
        case shell
        case stopsignal
        case unknown
        case user
        case volume
        case workdir
        case other(String)
    }
}

extension Vercel.VcrImageLayer.From {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case from = "FROM"
    }
}

extension Vercel.VcrImageLayer.Run.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADD": .add
            case "ARG": .arg
            case "CMD": .cmd
            case "COPY": .copy
            case "ENTRYPOINT": .entrypoint
            case "ENV": .env
            case "EXPOSE": .expose
            case "FROM": .from
            case "HEALTHCHECK": .healthcheck
            case "LABEL": .label
            case "ONBUILD": .onbuild
            case "RUN": .run
            case "SHELL": .shell
            case "STOPSIGNAL": .stopsignal
            case "UNKNOWN": .unknown
            case "USER": .user
            case "VOLUME": .volume
            case "WORKDIR": .workdir
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "ADD"
        case .arg: "ARG"
        case .cmd: "CMD"
        case .copy: "COPY"
        case .entrypoint: "ENTRYPOINT"
        case .env: "ENV"
        case .expose: "EXPOSE"
        case .from: "FROM"
        case .healthcheck: "HEALTHCHECK"
        case .label: "LABEL"
        case .onbuild: "ONBUILD"
        case .run: "RUN"
        case .shell: "SHELL"
        case .stopsignal: "STOPSIGNAL"
        case .unknown: "UNKNOWN"
        case .user: "USER"
        case .volume: "VOLUME"
        case .workdir: "WORKDIR"
        case .other(let value): value
        }
    }
}

extension Vercel.VcrImageLayer.Run.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.VcrImageLayer.Run {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case arg
        case cmd
        case copy
        case entrypoint
        case env
        case expose
        case from
        case healthcheck
        case label
        case onbuild
        case run
        case shell
        case stopsignal
        case unknown
        case user
        case volume
        case workdir
        case other(String)
    }
}

extension Vercel.VcrImageLayer.Run {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case run = "RUN"
    }
}

extension Vercel.VcrImageLayer.Env.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADD": .add
            case "ARG": .arg
            case "CMD": .cmd
            case "COPY": .copy
            case "ENTRYPOINT": .entrypoint
            case "ENV": .env
            case "EXPOSE": .expose
            case "FROM": .from
            case "HEALTHCHECK": .healthcheck
            case "LABEL": .label
            case "ONBUILD": .onbuild
            case "RUN": .run
            case "SHELL": .shell
            case "STOPSIGNAL": .stopsignal
            case "UNKNOWN": .unknown
            case "USER": .user
            case "VOLUME": .volume
            case "WORKDIR": .workdir
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "ADD"
        case .arg: "ARG"
        case .cmd: "CMD"
        case .copy: "COPY"
        case .entrypoint: "ENTRYPOINT"
        case .env: "ENV"
        case .expose: "EXPOSE"
        case .from: "FROM"
        case .healthcheck: "HEALTHCHECK"
        case .label: "LABEL"
        case .onbuild: "ONBUILD"
        case .run: "RUN"
        case .shell: "SHELL"
        case .stopsignal: "STOPSIGNAL"
        case .unknown: "UNKNOWN"
        case .user: "USER"
        case .volume: "VOLUME"
        case .workdir: "WORKDIR"
        case .other(let value): value
        }
    }
}

extension Vercel.VcrImageLayer.Env.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.VcrImageLayer.Env {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case arg
        case cmd
        case copy
        case entrypoint
        case env
        case expose
        case from
        case healthcheck
        case label
        case onbuild
        case run
        case shell
        case stopsignal
        case unknown
        case user
        case volume
        case workdir
        case other(String)
    }
}

extension Vercel.VcrImageLayer.Env {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case env = "ENV"
    }
}

extension Vercel.VcrImageLayer.Value.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADD": .add
            case "ARG": .arg
            case "CMD": .cmd
            case "COPY": .copy
            case "ENTRYPOINT": .entrypoint
            case "ENV": .env
            case "EXPOSE": .expose
            case "FROM": .from
            case "HEALTHCHECK": .healthcheck
            case "LABEL": .label
            case "ONBUILD": .onbuild
            case "RUN": .run
            case "SHELL": .shell
            case "STOPSIGNAL": .stopsignal
            case "UNKNOWN": .unknown
            case "USER": .user
            case "VOLUME": .volume
            case "WORKDIR": .workdir
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "ADD"
        case .arg: "ARG"
        case .cmd: "CMD"
        case .copy: "COPY"
        case .entrypoint: "ENTRYPOINT"
        case .env: "ENV"
        case .expose: "EXPOSE"
        case .from: "FROM"
        case .healthcheck: "HEALTHCHECK"
        case .label: "LABEL"
        case .onbuild: "ONBUILD"
        case .run: "RUN"
        case .shell: "SHELL"
        case .stopsignal: "STOPSIGNAL"
        case .unknown: "UNKNOWN"
        case .user: "USER"
        case .volume: "VOLUME"
        case .workdir: "WORKDIR"
        case .other(let value): value
        }
    }
}

extension Vercel.VcrImageLayer.Value.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADD": .add
            case "ARG": .arg
            case "CMD": .cmd
            case "COPY": .copy
            case "ENTRYPOINT": .entrypoint
            case "EXPOSE": .expose
            case "HEALTHCHECK": .healthcheck
            case "LABEL": .label
            case "ONBUILD": .onbuild
            case "SHELL": .shell
            case "STOPSIGNAL": .stopsignal
            case "UNKNOWN": .unknown
            case "USER": .user
            case "VOLUME": .volume
            case "WORKDIR": .workdir
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "ADD"
        case .arg: "ARG"
        case .cmd: "CMD"
        case .copy: "COPY"
        case .entrypoint: "ENTRYPOINT"
        case .expose: "EXPOSE"
        case .healthcheck: "HEALTHCHECK"
        case .label: "LABEL"
        case .onbuild: "ONBUILD"
        case .shell: "SHELL"
        case .stopsignal: "STOPSIGNAL"
        case .unknown: "UNKNOWN"
        case .user: "USER"
        case .volume: "VOLUME"
        case .workdir: "WORKDIR"
        case .other(let value): value
        }
    }
}

extension Vercel.VcrImageLayer.Value {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case arg
        case cmd
        case copy
        case entrypoint
        case env
        case expose
        case from
        case healthcheck
        case label
        case onbuild
        case run
        case shell
        case stopsignal
        case unknown
        case user
        case volume
        case workdir
        case other(String)
    }
}

extension Vercel.VcrImageLayer.Value {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case arg
        case cmd
        case copy
        case entrypoint
        case expose
        case healthcheck
        case label
        case onbuild
        case shell
        case stopsignal
        case unknown
        case user
        case volume
        case workdir
        case other(String)
    }
}

extension Vercel.VcrImageLayer {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("FROM") { return .from(try Vercel.VcrImageLayer.From.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("RUN") { return .run(try Vercel.VcrImageLayer.Run.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ENV") { return .env(try Vercel.VcrImageLayer.Env.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["operation", "type"]) { return .value(try Vercel.VcrImageLayer.Value.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .from(let value): try Vercel.VcrImageLayer.From.coder.json(value)
                case .run(let value): try Vercel.VcrImageLayer.Run.coder.json(value)
                case .env(let value): try Vercel.VcrImageLayer.Env.coder.json(value)
                case .value(let value): try Vercel.VcrImageLayer.Value.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.VcrImageLayer {
    @Coded(keys: .snake)
    public struct From: Hashable, Sendable, JSON.Coded {
        public var operation: Vercel.VcrImageLayer.From.Operation
        @Named("collapsedDigests")
        public var collapsedDigests: [String]
        @Named("collapsedLayerCount")
        public var collapsedLayerCount: Double
        public let type: Vercel.VcrImageLayer.From.TypeValue
        @Named("createdBy")
        public var createdBy: String?
        public var digest: String?
        @Named("sizeBytes")
        public var sizeBytes: Double?
        @Named("baseImage")
        public var baseImage: String?

        public init(
            operation: Vercel.VcrImageLayer.From.Operation,
            collapsedDigests: [String],
            collapsedLayerCount: Double,
            createdBy: String? = nil,
            digest: String? = nil,
            sizeBytes: Double? = nil,
            baseImage: String? = nil
        ) {
            self.operation = operation
            self.collapsedDigests = collapsedDigests
            self.collapsedLayerCount = collapsedLayerCount
            self.createdBy = createdBy
            self.digest = digest
            self.sizeBytes = sizeBytes
            self.baseImage = baseImage
            self.type = .from
        }

        private init(
            operation: Vercel.VcrImageLayer.From.Operation,
            collapsedDigests: [String],
            collapsedLayerCount: Double,
            type: Vercel.VcrImageLayer.From.TypeValue,
            createdBy: String?,
            digest: String?,
            sizeBytes: Double?,
            baseImage: String?
        ) {
            self.operation = operation
            self.collapsedDigests = collapsedDigests
            self.collapsedLayerCount = collapsedLayerCount
            self.type = type
            self.createdBy = createdBy
            self.digest = digest
            self.sizeBytes = sizeBytes
            self.baseImage = baseImage
        }
    }
}

extension Vercel.VcrImageLayer {
    @Coded(keys: .snake)
    public struct Run: Hashable, Sendable, JSON.Coded {
        public var operation: Vercel.VcrImageLayer.Run.Operation
        public let type: Vercel.VcrImageLayer.Run.TypeValue
        @Named("createdBy")
        public var createdBy: String?
        public var digest: String?
        @Named("sizeBytes")
        public var sizeBytes: Double?
        public var command: String?

        public init(operation: Vercel.VcrImageLayer.Run.Operation, createdBy: String? = nil, digest: String? = nil, sizeBytes: Double? = nil, command: String? = nil) {
            self.operation = operation
            self.createdBy = createdBy
            self.digest = digest
            self.sizeBytes = sizeBytes
            self.command = command
            self.type = .run
        }

        private init(operation: Vercel.VcrImageLayer.Run.Operation, type: Vercel.VcrImageLayer.Run.TypeValue, createdBy: String?, digest: String?, sizeBytes: Double?, command: String?) {
            self.operation = operation
            self.type = type
            self.createdBy = createdBy
            self.digest = digest
            self.sizeBytes = sizeBytes
            self.command = command
        }
    }
}

extension Vercel.VcrImageLayer {
    @Coded(keys: .snake)
    public struct Env: Hashable, Sendable, JSON.Coded {
        public var operation: Vercel.VcrImageLayer.Env.Operation
        public let type: Vercel.VcrImageLayer.Env.TypeValue
        @Named("createdBy")
        public var createdBy: String?
        public var digest: String?
        @Named("sizeBytes")
        public var sizeBytes: Double?
        public var env: String?

        public init(operation: Vercel.VcrImageLayer.Env.Operation, createdBy: String? = nil, digest: String? = nil, sizeBytes: Double? = nil, env: String? = nil) {
            self.operation = operation
            self.createdBy = createdBy
            self.digest = digest
            self.sizeBytes = sizeBytes
            self.env = env
            self.type = .env
        }

        private init(operation: Vercel.VcrImageLayer.Env.Operation, type: Vercel.VcrImageLayer.Env.TypeValue, createdBy: String?, digest: String?, sizeBytes: Double?, env: String?) {
            self.operation = operation
            self.type = type
            self.createdBy = createdBy
            self.digest = digest
            self.sizeBytes = sizeBytes
            self.env = env
        }
    }
}

extension Vercel.VcrImageLayer {
    @Coded(keys: .snake)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var operation: Vercel.VcrImageLayer.Value.Operation
        public var type: Vercel.VcrImageLayer.Value.TypeValue
        @Named("createdBy")
        public var createdBy: String?
        public var digest: String?
        @Named("sizeBytes")
        public var sizeBytes: Double?
        public var value: String?

        public init(
            operation: Vercel.VcrImageLayer.Value.Operation,
            type: Vercel.VcrImageLayer.Value.TypeValue,
            createdBy: String? = nil,
            digest: String? = nil,
            sizeBytes: Double? = nil,
            value: String? = nil
        ) {
            self.operation = operation
            self.type = type
            self.createdBy = createdBy
            self.digest = digest
            self.sizeBytes = sizeBytes
            self.value = value
        }
    }
}
