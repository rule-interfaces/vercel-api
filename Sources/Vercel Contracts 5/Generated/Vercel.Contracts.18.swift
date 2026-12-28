import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts5.V1.Drains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Test: Test.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts5.V1.Drains.Test.Request.CreateQuery,
                _ request: VercelContracts5.V1.Drains.Test.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts5.V1.Drains.Test.Reply.Create
        }
    }
}

extension VercelContracts5.V1.Drains.Test: HTTP.Interface {}

extension VercelContracts5.V1.Drains.Test.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/drains/test"
        HTTP.Query.form(VercelContracts5.V1.Drains.Test.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts5.V1.Drains.Test.Request.Create.self)
    }
}

extension VercelContracts5.V1.Drains.Test {
    public enum Request {}
}

extension VercelContracts5.V1.Drains.Test.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V1.Drains.Test.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var schemas: [String: VercelContracts5.V1.Drains.Test.Request.Create.Schemas]
        public var delivery: VercelContracts5.V1.Drains.Test.Request.Create.Delivery

        public init(schemas: [String: VercelContracts5.V1.Drains.Test.Request.Create.Schemas], delivery: VercelContracts5.V1.Drains.Test.Request.Create.Delivery) {
            self.schemas = schemas
            self.delivery = delivery
        }
    }
}

extension VercelContracts5.V1.Drains.Test {
    public enum Reply {}
}

extension VercelContracts5.V1.Drains.Test.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case endpoint(VercelContracts5.V1.Drains.Test.Reply.Create.Endpoint)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object.Compression {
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

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object.Encoding {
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

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object.Auth {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "mode", "tokenUrl"]) {
                    return .tokenUrl(try VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object.Auth.TokenUrl.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "mode"]) { return .object(try VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object.Auth.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object.Auth.Object.coder.json(value)
                case .tokenUrl(let value): try VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object.Auth.TokenUrl.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var mode: String
        public var audience: String?

        public init(type: String, mode: String, audience: String? = nil) {
            self.type = type
            self.mode = mode
            self.audience = audience
        }
    }
}

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenUrl: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var mode: String
        @Named("tokenUrl")
        public var tokenUrl: String
        public var audience: String?
        @Named("clientId")
        public var clientId: String?
        public var scope: String?
        public var resource: String?
        @Named("authorizationDetails")
        public var authorizationDetails: String?

        public init(
            type: String,
            mode: String,
            tokenUrl: String,
            audience: String? = nil,
            clientId: String? = nil,
            scope: String? = nil,
            resource: String? = nil,
            authorizationDetails: String? = nil
        ) {
            self.type = type
            self.mode = mode
            self.tokenUrl = tokenUrl
            self.audience = audience
            self.clientId = clientId
            self.scope = scope
            self.resource = resource
            self.authorizationDetails = authorizationDetails
        }
    }
}

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object {
    public enum Auth: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object.Auth.Object)
        indirect case tokenUrl(VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object.Auth.TokenUrl)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object2.Endpoint {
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

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object2.Encoding {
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

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object2.Auth {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "mode", "tokenUrl"]) {
                    return .tokenUrl(try VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object2.Auth.TokenUrl.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "mode"]) { return .object(try VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object2.Auth.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object2.Auth.Object.coder.json(value)
                case .tokenUrl(let value): try VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object2.Auth.TokenUrl.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object2.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var mode: String
        public var audience: String?

        public init(type: String, mode: String, audience: String? = nil) {
            self.type = type
            self.mode = mode
            self.audience = audience
        }
    }
}

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object2.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenUrl: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var mode: String
        @Named("tokenUrl")
        public var tokenUrl: String
        public var audience: String?
        @Named("clientId")
        public var clientId: String?
        public var scope: String?
        public var resource: String?
        @Named("authorizationDetails")
        public var authorizationDetails: String?

        public init(
            type: String,
            mode: String,
            tokenUrl: String,
            audience: String? = nil,
            clientId: String? = nil,
            scope: String? = nil,
            resource: String? = nil,
            authorizationDetails: String? = nil
        ) {
            self.type = type
            self.mode = mode
            self.tokenUrl = tokenUrl
            self.audience = audience
            self.clientId = clientId
            self.scope = scope
            self.resource = resource
            self.authorizationDetails = authorizationDetails
        }
    }
}

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object2 {
    public enum Endpoint: Hashable, Sendable, JSON.Coded {
        indirect case traces(String)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object2 {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case proto
        case json
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object2 {
    public enum Auth: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object2.Auth.Object)
        indirect case tokenUrl(VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object2.Auth.TokenUrl)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive.Encoding {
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

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive.Compression {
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

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive.FileStructure {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive.ServerSideEncryption {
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

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive.ObjectAcl {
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

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive {
    public enum FileStructure: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hive
    }
}

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive {
    public enum ServerSideEncryption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive {
    public enum ObjectAcl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `private`
        case bucketOwnerRead
        case bucketOwnerFullControl
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["fileStructure"] == .string("hive") { return .hive(try VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["type", "endpoint", "encoding", "headers"]) {
                    do throws(JSON.Error) {
                        return .object(try VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["type", "endpoint", "encoding", "headers"]) {
                    return .object2(try VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object.coder.json(value)
                case .object2(let value): try VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object2.coder.json(value)
                case .hive(let value): try VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var endpoint: String
        public var encoding: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object.Encoding
        public var headers: [String: String]
        public var compression: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object.Compression?
        public var secret: String?
        public var auth: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object.Auth?
        @Named("staticIp")
        public var staticIp: Bool?

        public init(
            type: String,
            endpoint: String,
            encoding: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object.Encoding,
            headers: [String: String],
            compression: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object.Compression? = nil,
            secret: String? = nil,
            auth: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object.Auth? = nil,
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

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var endpoint: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object2.Endpoint
        public var encoding: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object2.Encoding
        public var headers: [String: String]
        public var secret: String?
        public var auth: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object2.Auth?
        @Named("staticIp")
        public var staticIp: Bool?

        public init(
            type: String,
            endpoint: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object2.Endpoint,
            encoding: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object2.Encoding,
            headers: [String: String],
            secret: String? = nil,
            auth: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object2.Auth? = nil,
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

extension VercelContracts5.V1.Drains.Test.Request.Create.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hive: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var endpoint: String
        public var encoding: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive.Encoding
        public var compression: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive.Compression
        @Named("fileStructure")
        public let fileStructure: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive.FileStructure
        @Named("roleArn")
        public var roleArn: String
        public var region: String
        @Named("serverSideEncryption")
        public var serverSideEncryption: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive.ServerSideEncryption?
        @Named("kmsKeyId")
        public var kmsKeyId: String?
        @Named("objectAcl")
        public var objectAcl: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive.ObjectAcl?

        public init(
            type: String,
            endpoint: String,
            encoding: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive.Encoding,
            compression: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive.Compression,
            roleArn: String,
            region: String,
            serverSideEncryption: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive.ServerSideEncryption? = nil,
            kmsKeyId: String? = nil,
            objectAcl: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive.ObjectAcl? = nil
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
            encoding: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive.Encoding,
            compression: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive.Compression,
            fileStructure: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive.FileStructure,
            roleArn: String,
            region: String,
            serverSideEncryption: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive.ServerSideEncryption?,
            kmsKeyId: String?,
            objectAcl: VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive.ObjectAcl?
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

extension VercelContracts5.V1.Drains.Test.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schemas: Hashable, Sendable, JSON.Coded {
        public var version: String

        public init(version: String) {
            self.version = version
        }
    }
}

extension VercelContracts5.V1.Drains.Test.Request.Create {
    public enum Delivery: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object)
        indirect case object2(VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Object2)
        indirect case hive(VercelContracts5.V1.Drains.Test.Request.Create.Delivery.Hive)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Test.Reply.Create {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["endpoint", "error", "status"]) { return .endpoint(try VercelContracts5.V1.Drains.Test.Reply.Create.Endpoint.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .endpoint(let value): try VercelContracts5.V1.Drains.Test.Reply.Create.Endpoint.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Test.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Endpoint: Hashable, Sendable, JSON.Coded {
        public var endpoint: String
        public var error: String
        public var status: String

        public init(endpoint: String, error: String, status: String) {
            self.endpoint = endpoint
            self.error = error
            self.status = status
        }
    }
}
