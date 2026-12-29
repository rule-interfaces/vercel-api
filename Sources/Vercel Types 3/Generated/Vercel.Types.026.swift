import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Delivery2: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.Delivery2.Object)
        indirect case object2(Vercel.Delivery2.Object2)
        indirect case hive(Vercel.Delivery2.Hive)
        case other(JSON)
    }
}

extension Vercel.Delivery2.Object.Compression {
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

extension Vercel.Delivery2.Object.Encoding {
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

extension Vercel.Delivery2.Object {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}

extension Vercel.Delivery2.Object {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension Vercel.Delivery2.Object2.Endpoint {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Vercel.has(json, ["traces"]) { return .traces(try String.coder.parse(json: json["traces"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .traces(let value): .object([("traces", try String.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Delivery2.Object2.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "proto": .proto
            case "json": .json
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .proto: "proto"
        case .json: "json"
        case .other(let value): value
        }
    }
}

extension Vercel.Delivery2.Object2 {
    public enum Endpoint: Hashable, Sendable, JSON.Coded {
        indirect case traces(String)
        case other(JSON)
    }
}

extension Vercel.Delivery2.Object2 {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case proto
        case json
        case other(String)
    }
}

extension Vercel.Delivery2.Hive.Encoding {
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

extension Vercel.Delivery2.Hive.Compression {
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

extension Vercel.Delivery2.Hive.FileStructure {
    public var description: String { rawValue }
}

extension Vercel.Delivery2.Hive.ServerSideEncryption {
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

extension Vercel.Delivery2.Hive.ObjectAcl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "private": .`private`
            case "bucket-owner-read": .bucketOwnerRead
            case "bucket-owner-full-control": .bucketOwnerFullControl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`private`: "private"
        case .bucketOwnerRead: "bucket-owner-read"
        case .bucketOwnerFullControl: "bucket-owner-full-control"
        case .other(let value): value
        }
    }
}

extension Vercel.Delivery2.Hive {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension Vercel.Delivery2.Hive {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}

extension Vercel.Delivery2.Hive {
    public enum FileStructure: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hive
    }
}

extension Vercel.Delivery2.Hive {
    public enum ServerSideEncryption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension Vercel.Delivery2.Hive {
    public enum ObjectAcl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `private`
        case bucketOwnerRead
        case bucketOwnerFullControl
        case other(String)
    }
}

extension Vercel.Delivery2 {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["fileStructure"] == .string("hive") { return .hive(try Vercel.Delivery2.Hive.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["type", "endpoint", "encoding", "headers"]) {
                    do throws(JSON.Error) {
                        return .object(try Vercel.Delivery2.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["type", "endpoint", "encoding", "headers"]) { return .object2(try Vercel.Delivery2.Object2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.Delivery2.Object.coder.json(value)
                case .object2(let value): try Vercel.Delivery2.Object2.coder.json(value)
                case .hive(let value): try Vercel.Delivery2.Hive.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Delivery2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var endpoint: String
        public var encoding: Vercel.Delivery2.Object.Encoding
        public var headers: [String: String]
        public var compression: Vercel.Delivery2.Object.Compression?
        public var secret: String?
        public var auth: Vercel.Auth2?
        @Named("staticIp")
        public var staticIp: Bool?

        public init(
            type: String,
            endpoint: String,
            encoding: Vercel.Delivery2.Object.Encoding,
            headers: [String: String],
            compression: Vercel.Delivery2.Object.Compression? = nil,
            secret: String? = nil,
            auth: Vercel.Auth2? = nil,
            staticIp: Bool? = nil
        ) {
            self.type = type
            self.endpoint = endpoint
            self.encoding = encoding
            self.headers = headers
            self.compression = compression
            self.secret = secret
            self.auth = auth
            self.staticIp = staticIp
        }
    }
}

extension Vercel.Delivery2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var endpoint: Vercel.Delivery2.Object2.Endpoint
        public var encoding: Vercel.Delivery2.Object2.Encoding
        public var headers: [String: String]
        public var secret: String?
        public var auth: Vercel.Auth2?
        @Named("staticIp")
        public var staticIp: Bool?

        public init(
            type: String,
            endpoint: Vercel.Delivery2.Object2.Endpoint,
            encoding: Vercel.Delivery2.Object2.Encoding,
            headers: [String: String],
            secret: String? = nil,
            auth: Vercel.Auth2? = nil,
            staticIp: Bool? = nil
        ) {
            self.type = type
            self.endpoint = endpoint
            self.encoding = encoding
            self.headers = headers
            self.secret = secret
            self.auth = auth
            self.staticIp = staticIp
        }
    }
}

extension Vercel.Delivery2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hive: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var endpoint: String
        public var encoding: Vercel.Delivery2.Hive.Encoding
        public var compression: Vercel.Delivery2.Hive.Compression
        @Named("fileStructure")
        public let fileStructure: Vercel.Delivery2.Hive.FileStructure
        @Named("roleArn")
        public var roleArn: String
        public var region: String
        @Named("serverSideEncryption")
        public var serverSideEncryption: Vercel.Delivery2.Hive.ServerSideEncryption?
        @Named("kmsKeyId")
        public var kmsKeyId: String?
        @Named("objectAcl")
        public var objectAcl: Vercel.Delivery2.Hive.ObjectAcl?

        public init(
            type: String,
            endpoint: String,
            encoding: Vercel.Delivery2.Hive.Encoding,
            compression: Vercel.Delivery2.Hive.Compression,
            roleArn: String,
            region: String,
            serverSideEncryption: Vercel.Delivery2.Hive.ServerSideEncryption? = nil,
            kmsKeyId: String? = nil,
            objectAcl: Vercel.Delivery2.Hive.ObjectAcl? = nil
        ) {
            self.type = type
            self.endpoint = endpoint
            self.encoding = encoding
            self.compression = compression
            self.roleArn = roleArn
            self.region = region
            self.serverSideEncryption = serverSideEncryption
            self.kmsKeyId = kmsKeyId
            self.objectAcl = objectAcl
            self.fileStructure = .hive
        }

        private init(
            type: String,
            endpoint: String,
            encoding: Vercel.Delivery2.Hive.Encoding,
            compression: Vercel.Delivery2.Hive.Compression,
            fileStructure: Vercel.Delivery2.Hive.FileStructure,
            roleArn: String,
            region: String,
            serverSideEncryption: Vercel.Delivery2.Hive.ServerSideEncryption?,
            kmsKeyId: String?,
            objectAcl: Vercel.Delivery2.Hive.ObjectAcl?
        ) {
            self.type = type
            self.endpoint = endpoint
            self.encoding = encoding
            self.compression = compression
            self.fileStructure = fileStructure
            self.roleArn = roleArn
            self.region = region
            self.serverSideEncryption = serverSideEncryption
            self.kmsKeyId = kmsKeyId
            self.objectAcl = objectAcl
        }
    }
}
