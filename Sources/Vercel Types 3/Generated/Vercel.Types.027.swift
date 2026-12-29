import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Delivery: Hashable, Sendable, JSON.Coded {
        indirect case http(Vercel.Delivery.Http)
        indirect case otlphttp(Vercel.Delivery.Otlphttp)
        indirect case clickhouse(Vercel.Delivery.Clickhouse)
        indirect case s3(Vercel.Delivery.S3)
        indirect case `internal`(Vercel.Delivery.Internal)
        case other(JSON)
    }
}

extension Vercel.Delivery.Http.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Vercel.Delivery.Http.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "ndjson": .ndjson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .ndjson: "ndjson"
        case .other(let value): value
        }
    }
}

extension Vercel.Delivery.Http.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Delivery.Http {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}

extension Vercel.Delivery.Http {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension Vercel.Delivery.Http {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case http
    }
}

extension Vercel.Delivery.Otlphttp.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "proto": .proto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .proto: "proto"
        case .other(let value): value
        }
    }
}

extension Vercel.Delivery.Otlphttp.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Delivery.Otlphttp {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case proto
        case other(String)
    }
}

extension Vercel.Delivery.Otlphttp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Endpoint: Hashable, Sendable, JSON.Coded {
        public var traces: String

        public init(traces: String) {
            self.traces = traces
        }
    }
}

extension Vercel.Delivery.Otlphttp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case otlphttp
    }
}

extension Vercel.Delivery.Clickhouse.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Delivery.Clickhouse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clickhouse
    }
}

extension Vercel.Delivery.S3.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Vercel.Delivery.S3.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "ndjson": .ndjson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .ndjson: "ndjson"
        case .other(let value): value
        }
    }
}

extension Vercel.Delivery.S3.FileStructure {
    public var description: String { rawValue }
}

extension Vercel.Delivery.S3.ObjectAcl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authenticated-read": .authenticatedRead
            case "aws-exec-read": .awsExecRead
            case "bucket-owner-full-control": .bucketOwnerFullControl
            case "bucket-owner-read": .bucketOwnerRead
            case "private": .`private`
            case "public-read": .publicRead
            case "public-read-write": .publicReadWrite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authenticatedRead: "authenticated-read"
        case .awsExecRead: "aws-exec-read"
        case .bucketOwnerFullControl: "bucket-owner-full-control"
        case .bucketOwnerRead: "bucket-owner-read"
        case .`private`: "private"
        case .publicRead: "public-read"
        case .publicReadWrite: "public-read-write"
        case .other(let value): value
        }
    }
}

extension Vercel.Delivery.S3.ServerSideEncryption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "aws:kms": .awsKms
            case "aws:kms:dsse": .awsKmsDsse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .awsKms: "aws:kms"
        case .awsKmsDsse: "aws:kms:dsse"
        case .other(let value): value
        }
    }
}

extension Vercel.Delivery.S3.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Delivery.S3 {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}

extension Vercel.Delivery.S3 {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension Vercel.Delivery.S3 {
    public enum FileStructure: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hive
    }
}

extension Vercel.Delivery.S3 {
    public enum ObjectAcl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authenticatedRead
        case awsExecRead
        case bucketOwnerFullControl
        case bucketOwnerRead
        case `private`
        case publicRead
        case publicReadWrite
        case other(String)
    }
}

extension Vercel.Delivery.S3 {
    public enum ServerSideEncryption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension Vercel.Delivery.S3 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case s3
    }
}

extension Vercel.Delivery.Internal.Target {
    public var description: String { rawValue }
}

extension Vercel.Delivery.Internal.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Delivery.Internal {
    public enum Target: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelOtelTracesDb = "vercel-otel-traces-db"
    }
}

extension Vercel.Delivery.Internal {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `internal`
    }
}

extension Vercel.Delivery {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["fileStructure"] == .string("hive") && json["type"] == .string("s3") { return .s3(try Vercel.Delivery.S3.coder.parse(json: json)) }
                if json.isObject && json["target"] == .string("vercel-otel-traces-db") && json["type"] == .string("internal") {
                    return .`internal`(try Vercel.Delivery.Internal.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("http") { return .http(try Vercel.Delivery.Http.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("otlphttp") { return .otlphttp(try Vercel.Delivery.Otlphttp.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("clickhouse") { return .clickhouse(try Vercel.Delivery.Clickhouse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .http(let value): try Vercel.Delivery.Http.coder.json(value)
                case .otlphttp(let value): try Vercel.Delivery.Otlphttp.coder.json(value)
                case .clickhouse(let value): try Vercel.Delivery.Clickhouse.coder.json(value)
                case .s3(let value): try Vercel.Delivery.S3.coder.json(value)
                case .`internal`(let value): try Vercel.Delivery.Internal.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Http: Hashable, Sendable, JSON.Coded {
        public var encoding: Vercel.Delivery.Http.Encoding
        public var endpoint: String
        public var headers: [String: String]
        public let type: Vercel.Delivery.Http.TypeValue
        public var auth: Vercel.Auth?
        public var compression: Vercel.Delivery.Http.Compression?
        public var secret: Vercel.Secret?
        @Named("staticIp")
        public var staticIp: Bool?

        public init(
            encoding: Vercel.Delivery.Http.Encoding,
            endpoint: String,
            headers: [String: String],
            auth: Vercel.Auth? = nil,
            compression: Vercel.Delivery.Http.Compression? = nil,
            secret: Vercel.Secret? = nil,
            staticIp: Bool? = nil
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.auth = auth
            self.compression = compression
            self.secret = secret
            self.staticIp = staticIp
            self.type = .http
        }

        private init(
            encoding: Vercel.Delivery.Http.Encoding,
            endpoint: String,
            headers: [String: String],
            type: Vercel.Delivery.Http.TypeValue,
            auth: Vercel.Auth?,
            compression: Vercel.Delivery.Http.Compression?,
            secret: Vercel.Secret?,
            staticIp: Bool?
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.type = type
            self.auth = auth
            self.compression = compression
            self.secret = secret
            self.staticIp = staticIp
        }
    }
}

extension Vercel.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Otlphttp: Hashable, Sendable, JSON.Coded {
        public var encoding: Vercel.Delivery.Otlphttp.Encoding
        public var endpoint: Vercel.Delivery.Otlphttp.Endpoint
        public var headers: [String: String]
        public let type: Vercel.Delivery.Otlphttp.TypeValue
        public var auth: Vercel.Auth?
        public var secret: Vercel.Secret?
        @Named("staticIp")
        public var staticIp: Bool?

        public init(
            encoding: Vercel.Delivery.Otlphttp.Encoding,
            endpoint: Vercel.Delivery.Otlphttp.Endpoint,
            headers: [String: String],
            auth: Vercel.Auth? = nil,
            secret: Vercel.Secret? = nil,
            staticIp: Bool? = nil
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.auth = auth
            self.secret = secret
            self.staticIp = staticIp
            self.type = .otlphttp
        }

        private init(
            encoding: Vercel.Delivery.Otlphttp.Encoding,
            endpoint: Vercel.Delivery.Otlphttp.Endpoint,
            headers: [String: String],
            type: Vercel.Delivery.Otlphttp.TypeValue,
            auth: Vercel.Auth?,
            secret: Vercel.Secret?,
            staticIp: Bool?
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.type = type
            self.auth = auth
            self.secret = secret
            self.staticIp = staticIp
        }
    }
}

extension Vercel.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clickhouse: Hashable, Sendable, JSON.Coded {
        public var endpoint: String
        public var table: String
        public let type: Vercel.Delivery.Clickhouse.TypeValue

        public init(endpoint: String, table: String) {
            self.endpoint = endpoint
            self.table = table
            self.type = .clickhouse
        }

        private init(endpoint: String, table: String, type: Vercel.Delivery.Clickhouse.TypeValue) {
            self.endpoint = endpoint
            self.table = table
            self.type = type
        }
    }
}

extension Vercel.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct S3: Hashable, Sendable, JSON.Coded {
        public var compression: Vercel.Delivery.S3.Compression
        public var encoding: Vercel.Delivery.S3.Encoding
        public var endpoint: String
        @Named("fileStructure")
        public let fileStructure: Vercel.Delivery.S3.FileStructure
        public var region: String
        @Named("roleArn")
        public var roleArn: String
        public let type: Vercel.Delivery.S3.TypeValue
        @Named("kmsKeyId")
        public var kmsKeyId: String?
        @Named("objectAcl")
        public var objectAcl: Vercel.Delivery.S3.ObjectAcl?
        @Named("serverSideEncryption")
        public var serverSideEncryption: Vercel.Delivery.S3.ServerSideEncryption?

        public init(
            compression: Vercel.Delivery.S3.Compression,
            encoding: Vercel.Delivery.S3.Encoding,
            endpoint: String,
            region: String,
            roleArn: String,
            kmsKeyId: String? = nil,
            objectAcl: Vercel.Delivery.S3.ObjectAcl? = nil,
            serverSideEncryption: Vercel.Delivery.S3.ServerSideEncryption? = nil
        ) {
            self.compression = compression
            self.encoding = encoding
            self.endpoint = endpoint
            self.region = region
            self.roleArn = roleArn
            self.kmsKeyId = kmsKeyId
            self.objectAcl = objectAcl
            self.serverSideEncryption = serverSideEncryption
            self.fileStructure = .hive
            self.type = .s3
        }

        private init(
            compression: Vercel.Delivery.S3.Compression,
            encoding: Vercel.Delivery.S3.Encoding,
            endpoint: String,
            fileStructure: Vercel.Delivery.S3.FileStructure,
            region: String,
            roleArn: String,
            type: Vercel.Delivery.S3.TypeValue,
            kmsKeyId: String?,
            objectAcl: Vercel.Delivery.S3.ObjectAcl?,
            serverSideEncryption: Vercel.Delivery.S3.ServerSideEncryption?
        ) {
            self.compression = compression
            self.encoding = encoding
            self.endpoint = endpoint
            self.fileStructure = fileStructure
            self.region = region
            self.roleArn = roleArn
            self.type = type
            self.kmsKeyId = kmsKeyId
            self.objectAcl = objectAcl
            self.serverSideEncryption = serverSideEncryption
        }
    }
}

extension Vercel.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Internal: Hashable, Sendable, JSON.Coded {
        public let target: Vercel.Delivery.Internal.Target
        public let type: Vercel.Delivery.Internal.TypeValue

        public init() {
            self.target = .vercelOtelTracesDb
            self.type = .`internal`
        }

        private init(target: Vercel.Delivery.Internal.Target, type: Vercel.Delivery.Internal.TypeValue) {
            self.target = target
            self.type = type
        }
    }
}
