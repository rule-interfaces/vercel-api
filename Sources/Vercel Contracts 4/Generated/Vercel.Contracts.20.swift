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

extension VercelContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkRedirects: BulkRedirects.Interface, Sendable {
        public protocol Interface {
            var restore: VercelContracts4.V1.BulkRedirects.Restore { get }
            var versions: VercelContracts4.V1.BulkRedirects.Versions { get }
            func list(_ query: VercelContracts4.V1.BulkRedirects.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts4.V1.BulkRedirects.Reply.List
            func replace(
                _ query: VercelContracts4.V1.BulkRedirects.Request.ReplaceQuery,
                _ request: VercelContracts4.V1.BulkRedirects.Request.Replace
            ) async throws(Vercel.Failure) -> VercelContracts4.V1.BulkRedirects.Reply.Replace
            func update(
                _ query: VercelContracts4.V1.BulkRedirects.Request.UpdateQuery,
                _ request: VercelContracts4.V1.BulkRedirects.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts4.V1.BulkRedirects.Reply.Update
            func delete(
                _ query: VercelContracts4.V1.BulkRedirects.Request.DeleteQuery,
                _ request: VercelContracts4.V1.BulkRedirects.Request.Delete
            ) async throws(Vercel.Failure) -> VercelContracts4.V1.BulkRedirects.Reply.Delete
        }
    }
}

extension VercelContracts4.V1.BulkRedirects: HTTP.Interface {}

extension VercelContracts4.V1.BulkRedirects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/bulk-redirects"
        HTTP.Query.form(VercelContracts4.V1.BulkRedirects.Request.ListQuery.self)
    }
}

extension VercelContracts4.V1.BulkRedirects.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/bulk-redirects"
        HTTP.Query.form(VercelContracts4.V1.BulkRedirects.Request.ReplaceQuery.self)
        HTTP.Body.json(VercelContracts4.V1.BulkRedirects.Request.Replace.self)
    }
}

extension VercelContracts4.V1.BulkRedirects.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/bulk-redirects"
        HTTP.Query.form(VercelContracts4.V1.BulkRedirects.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.BulkRedirects.Request.Update.self)
    }
}

extension VercelContracts4.V1.BulkRedirects.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/bulk-redirects"
        HTTP.Query.form(VercelContracts4.V1.BulkRedirects.Request.DeleteQuery.self)
        HTTP.Body.json(VercelContracts4.V1.BulkRedirects.Request.Delete.self)
    }
}

extension VercelContracts4.V1.BulkRedirects {
    public enum Request {}
}

extension VercelContracts4.V1.BulkRedirects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("versionId")
        public var versionId: String?
        public var q: String?
        public var diff: VercelContracts4.V1.BulkRedirects.Request.ListQuery.Diff?
        public var page: Int64?
        public var perPage: Int64?
        public var sortBy: VercelContracts4.V1.BulkRedirects.Request.ListQuery.SortBy?
        public var sortOrder: VercelContracts4.V1.BulkRedirects.Request.ListQuery.SortOrder?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            projectId: String,
            versionId: String? = nil,
            q: String? = nil,
            diff: VercelContracts4.V1.BulkRedirects.Request.ListQuery.Diff? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            sortBy: VercelContracts4.V1.BulkRedirects.Request.ListQuery.SortBy? = nil,
            sortOrder: VercelContracts4.V1.BulkRedirects.Request.ListQuery.SortOrder? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.projectId = projectId
            self.versionId = versionId
            self.q = q
            self.diff = diff
            self.page = page
            self.perPage = perPage
            self.sortBy = sortBy
            self.sortOrder = sortOrder
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("teamId")
        public var teamId: String
        public var overwrite: Bool?
        public var name: String?
        public var redirects: [VercelContracts4.V1.BulkRedirects.Request.Replace.Redirects]?

        public init(projectId: String, teamId: String, overwrite: Bool? = nil, name: String? = nil, redirects: [VercelContracts4.V1.BulkRedirects.Request.Replace.Redirects]? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.overwrite = overwrite
            self.name = name
            self.redirects = redirects
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var redirect: VercelContracts4.V1.BulkRedirects.Request.Update.Redirect
        public var name: String?
        public var restore: Bool?

        public init(redirect: VercelContracts4.V1.BulkRedirects.Request.Update.Redirect, name: String? = nil, restore: Bool? = nil) {
            self.redirect = redirect
            self.name = name
            self.restore = restore
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var redirects: [String]
        public var name: String?

        public init(redirects: [String], name: String? = nil) {
            self.redirects = redirects
            self.name = name
        }
    }
}

extension VercelContracts4.V1.BulkRedirects {
    public enum Reply {}
}

extension VercelContracts4.V1.BulkRedirects.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case object2(VercelContracts4.V1.BulkRedirects.Reply.List.Object2)
        indirect case object3(VercelContracts4.V1.BulkRedirects.Reply.List.Object3)
        case other(JSON)
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply {
    @Coded(keys: .snake)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var version: VercelContracts4.V1.BulkRedirects.Reply.Replace.Version
        public var alias: String?

        public init(version: VercelContracts4.V1.BulkRedirects.Reply.Replace.Version, alias: String? = nil) {
            self.version = version
            self.alias = alias
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply {
    @Coded(keys: .snake)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var version: VercelContracts4.V1.BulkRedirects.Reply.Update.Version
        public var alias: String?

        public init(version: VercelContracts4.V1.BulkRedirects.Reply.Update.Version, alias: String? = nil) {
            self.version = version
            self.alias = alias
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply {
    public enum Delete: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts4.V1.BulkRedirects.Reply.Delete.Object)
        indirect case object2(VercelContracts4.V1.BulkRedirects.Reply.Delete.Object2)
        indirect case object3(VercelContracts4.V1.BulkRedirects.Reply.Delete.Object3)
        case other(JSON)
    }
}

extension VercelContracts4.V1.BulkRedirects.Request.ListQuery.Diff {
    public static var fields: Vercel.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Vercel.read(Bool.fields, node) { return .flag(value) }
                if let value = Vercel.read(String.fields, node) { return .only(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .flag(let value): try Bool.fields.serialize(value, into: &node)
                case .only(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension VercelContracts4.V1.BulkRedirects.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.BulkRedirects.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.BulkRedirects.Request.ListQuery {
    public indirect enum Diff: Hashable, Sendable, Form.Coded {
        case flag(Bool)
        case only(String)
        case other(String)
    }
}

extension VercelContracts4.V1.BulkRedirects.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case source
        case destination
        case statusCode
    }
}

extension VercelContracts4.V1.BulkRedirects.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply.List.Object2.Version {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var name: String?

        public init(id: String, type: String, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply.List.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        @Named("numPages")
        public var numPages: Double
        public var page: Double
        public var perPage: Double

        public init(numPages: Double, page: Double, perPage: Double) {
            self.numPages = numPages
            self.page = page
            self.perPage = perPage
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply.List.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Redirects: Hashable, Sendable, JSON.Coded {
        public var destination: String
        public var source: String
        @Named("caseSensitive")
        public var caseSensitive: Bool?
        public var permanent: Bool?
        @Named("preserveQueryParams")
        public var preserveQueryParams: Bool?
        public var query: Bool?
        public var sensitive: Bool?
        @Named("statusCode")
        public var statusCode: Double?

        public init(
            destination: String,
            source: String,
            caseSensitive: Bool? = nil,
            permanent: Bool? = nil,
            preserveQueryParams: Bool? = nil,
            query: Bool? = nil,
            sensitive: Bool? = nil,
            statusCode: Double? = nil
        ) {
            self.destination = destination
            self.source = source
            self.caseSensitive = caseSensitive
            self.permanent = permanent
            self.preserveQueryParams = preserveQueryParams
            self.query = query
            self.sensitive = sensitive
            self.statusCode = statusCode
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply.List.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Version: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String
        public var id: String
        public var key: String
        @Named("lastModified")
        public var lastModified: Double
        public var alias: String?
        public var creator: VercelContracts4.V1.BulkRedirects.Reply.List.Object2.Version.Creator?
        @Named("isLive")
        public var isLive: Bool?
        @Named("isStaging")
        public var isStaging: Bool?
        public var name: String?
        @Named("redirectCount")
        public var redirectCount: Double?

        public init(
            createdBy: String,
            id: String,
            key: String,
            lastModified: Double,
            alias: String? = nil,
            creator: VercelContracts4.V1.BulkRedirects.Reply.List.Object2.Version.Creator? = nil,
            isLive: Bool? = nil,
            isStaging: Bool? = nil,
            name: String? = nil,
            redirectCount: Double? = nil
        ) {
            self.createdBy = createdBy
            self.id = id
            self.key = key
            self.lastModified = lastModified
            self.alias = alias
            self.creator = creator
            self.isLive = isLive
            self.isStaging = isStaging
            self.name = name
            self.redirectCount = redirectCount
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply.List.Object3.Version {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var name: String?

        public init(id: String, type: String, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply.List.Object3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        @Named("numPages")
        public var numPages: Double
        public var page: Double
        public var perPage: Double

        public init(numPages: Double, page: Double, perPage: Double) {
            self.numPages = numPages
            self.page = page
            self.perPage = perPage
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply.List.Object3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Redirects: Hashable, Sendable, JSON.Coded {
        public var destination: String
        public var source: String
        @Named("caseSensitive")
        public var caseSensitive: Bool?
        public var permanent: Bool?
        @Named("preserveQueryParams")
        public var preserveQueryParams: Bool?
        public var query: Bool?
        public var sensitive: Bool?
        @Named("statusCode")
        public var statusCode: Double?

        public init(
            destination: String,
            source: String,
            caseSensitive: Bool? = nil,
            permanent: Bool? = nil,
            preserveQueryParams: Bool? = nil,
            query: Bool? = nil,
            sensitive: Bool? = nil,
            statusCode: Double? = nil
        ) {
            self.destination = destination
            self.source = source
            self.caseSensitive = caseSensitive
            self.permanent = permanent
            self.preserveQueryParams = preserveQueryParams
            self.query = query
            self.sensitive = sensitive
            self.statusCode = statusCode
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply.List.Object3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Version: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String
        public var id: String
        public var key: String
        @Named("lastModified")
        public var lastModified: Double
        public var alias: String?
        public var creator: VercelContracts4.V1.BulkRedirects.Reply.List.Object3.Version.Creator?
        @Named("isLive")
        public var isLive: Bool?
        @Named("isStaging")
        public var isStaging: Bool?
        public var name: String?
        @Named("redirectCount")
        public var redirectCount: Double?

        public init(
            createdBy: String,
            id: String,
            key: String,
            lastModified: Double,
            alias: String? = nil,
            creator: VercelContracts4.V1.BulkRedirects.Reply.List.Object3.Version.Creator? = nil,
            isLive: Bool? = nil,
            isStaging: Bool? = nil,
            name: String? = nil,
            redirectCount: Double? = nil
        ) {
            self.createdBy = createdBy
            self.id = id
            self.key = key
            self.lastModified = lastModified
            self.alias = alias
            self.creator = creator
            self.isLive = isLive
            self.isStaging = isStaging
            self.name = name
            self.redirectCount = redirectCount
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply.List {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["pagination", "redirects", "version"]) { return .object3(try VercelContracts4.V1.BulkRedirects.Reply.List.Object3.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["pagination", "redirects"]) { return .object2(try VercelContracts4.V1.BulkRedirects.Reply.List.Object2.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .object2(let value): try VercelContracts4.V1.BulkRedirects.Reply.List.Object2.coder.json(value)
                case .object3(let value): try VercelContracts4.V1.BulkRedirects.Reply.List.Object3.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var pagination: VercelContracts4.V1.BulkRedirects.Reply.List.Object2.Pagination
        public var redirects: [VercelContracts4.V1.BulkRedirects.Reply.List.Object2.Redirects]
        public var version: VercelContracts4.V1.BulkRedirects.Reply.List.Object2.Version?

        public init(
            pagination: VercelContracts4.V1.BulkRedirects.Reply.List.Object2.Pagination,
            redirects: [VercelContracts4.V1.BulkRedirects.Reply.List.Object2.Redirects],
            version: VercelContracts4.V1.BulkRedirects.Reply.List.Object2.Version? = nil
        ) {
            self.pagination = pagination
            self.redirects = redirects
            self.version = version
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object3: Hashable, Sendable, JSON.Coded {
        public var pagination: VercelContracts4.V1.BulkRedirects.Reply.List.Object3.Pagination
        public var redirects: [VercelContracts4.V1.BulkRedirects.Reply.List.Object3.Redirects]
        public var version: VercelContracts4.V1.BulkRedirects.Reply.List.Object3.Version

        public init(
            pagination: VercelContracts4.V1.BulkRedirects.Reply.List.Object3.Pagination,
            redirects: [VercelContracts4.V1.BulkRedirects.Reply.List.Object3.Redirects],
            version: VercelContracts4.V1.BulkRedirects.Reply.List.Object3.Version
        ) {
            self.pagination = pagination
            self.redirects = redirects
            self.version = version
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Request.Replace.Redirects.StatusCode {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.BulkRedirects.Request.Replace.Redirects {
    public enum StatusCode: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts4.V1.BulkRedirects.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Redirects: Hashable, Sendable, JSON.Coded {
        public var source: String
        public var destination: String
        @Named("statusCode")
        public var statusCode: VercelContracts4.V1.BulkRedirects.Request.Replace.Redirects.StatusCode?
        public var permanent: Bool?
        @Named("caseSensitive")
        public var caseSensitive: Bool?
        public var query: Bool?
        @Named("preserveQueryParams")
        public var preserveQueryParams: Bool?

        public init(
            source: String,
            destination: String,
            statusCode: VercelContracts4.V1.BulkRedirects.Request.Replace.Redirects.StatusCode? = nil,
            permanent: Bool? = nil,
            caseSensitive: Bool? = nil,
            query: Bool? = nil,
            preserveQueryParams: Bool? = nil
        ) {
            self.source = source
            self.destination = destination
            self.statusCode = statusCode
            self.permanent = permanent
            self.caseSensitive = caseSensitive
            self.query = query
            self.preserveQueryParams = preserveQueryParams
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply.Replace.Version {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var name: String?

        public init(id: String, type: String, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Version: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String
        public var id: String
        public var key: String
        @Named("lastModified")
        public var lastModified: Double
        public var alias: String?
        public var creator: VercelContracts4.V1.BulkRedirects.Reply.Replace.Version.Creator?
        @Named("isLive")
        public var isLive: Bool?
        @Named("isStaging")
        public var isStaging: Bool?
        public var name: String?
        @Named("redirectCount")
        public var redirectCount: Double?

        public init(
            createdBy: String,
            id: String,
            key: String,
            lastModified: Double,
            alias: String? = nil,
            creator: VercelContracts4.V1.BulkRedirects.Reply.Replace.Version.Creator? = nil,
            isLive: Bool? = nil,
            isStaging: Bool? = nil,
            name: String? = nil,
            redirectCount: Double? = nil
        ) {
            self.createdBy = createdBy
            self.id = id
            self.key = key
            self.lastModified = lastModified
            self.alias = alias
            self.creator = creator
            self.isLive = isLive
            self.isStaging = isStaging
            self.name = name
            self.redirectCount = redirectCount
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Redirect: Hashable, Sendable, JSON.Coded {
        public var source: String
        public var destination: String?
        @Named("statusCode")
        public var statusCode: Double?
        public var permanent: Bool?
        @Named("caseSensitive")
        public var caseSensitive: Bool?
        public var query: Bool?
        @Named("preserveQueryParams")
        public var preserveQueryParams: Bool?

        public init(source: String, destination: String? = nil, statusCode: Double? = nil, permanent: Bool? = nil, caseSensitive: Bool? = nil, query: Bool? = nil, preserveQueryParams: Bool? = nil) {
            self.source = source
            self.destination = destination
            self.statusCode = statusCode
            self.permanent = permanent
            self.caseSensitive = caseSensitive
            self.query = query
            self.preserveQueryParams = preserveQueryParams
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply.Update.Version {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var name: String?

        public init(id: String, type: String, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Version: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String
        public var id: String
        public var key: String
        @Named("lastModified")
        public var lastModified: Double
        public var alias: String?
        public var creator: VercelContracts4.V1.BulkRedirects.Reply.Update.Version.Creator?
        @Named("isLive")
        public var isLive: Bool?
        @Named("isStaging")
        public var isStaging: Bool?
        public var name: String?
        @Named("redirectCount")
        public var redirectCount: Double?

        public init(
            createdBy: String,
            id: String,
            key: String,
            lastModified: Double,
            alias: String? = nil,
            creator: VercelContracts4.V1.BulkRedirects.Reply.Update.Version.Creator? = nil,
            isLive: Bool? = nil,
            isStaging: Bool? = nil,
            name: String? = nil,
            redirectCount: Double? = nil
        ) {
            self.createdBy = createdBy
            self.id = id
            self.key = key
            self.lastModified = lastModified
            self.alias = alias
            self.creator = creator
            self.isLive = isLive
            self.isStaging = isStaging
            self.name = name
            self.redirectCount = redirectCount
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply.Delete.Object.Version {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var name: String?

        public init(id: String, type: String, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply.Delete.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Version: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String
        public var id: String
        public var key: String
        @Named("lastModified")
        public var lastModified: Double
        public var alias: String?
        public var creator: VercelContracts4.V1.BulkRedirects.Reply.Delete.Object.Version.Creator?
        @Named("isLive")
        public var isLive: Bool?
        @Named("isStaging")
        public var isStaging: Bool?
        public var name: String?
        @Named("redirectCount")
        public var redirectCount: Double?

        public init(
            createdBy: String,
            id: String,
            key: String,
            lastModified: Double,
            alias: String? = nil,
            creator: VercelContracts4.V1.BulkRedirects.Reply.Delete.Object.Version.Creator? = nil,
            isLive: Bool? = nil,
            isStaging: Bool? = nil,
            name: String? = nil,
            redirectCount: Double? = nil
        ) {
            self.createdBy = createdBy
            self.id = id
            self.key = key
            self.lastModified = lastModified
            self.alias = alias
            self.creator = creator
            self.isLive = isLive
            self.isStaging = isStaging
            self.name = name
            self.redirectCount = redirectCount
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply.Delete.Object2.Version {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var name: String?

        public init(id: String, type: String, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply.Delete.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Version: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String
        public var id: String
        public var key: String
        @Named("lastModified")
        public var lastModified: Double
        public var alias: String?
        public var creator: VercelContracts4.V1.BulkRedirects.Reply.Delete.Object2.Version.Creator?
        @Named("isLive")
        public var isLive: Bool?
        @Named("isStaging")
        public var isStaging: Bool?
        public var name: String?
        @Named("redirectCount")
        public var redirectCount: Double?

        public init(
            createdBy: String,
            id: String,
            key: String,
            lastModified: Double,
            alias: String? = nil,
            creator: VercelContracts4.V1.BulkRedirects.Reply.Delete.Object2.Version.Creator? = nil,
            isLive: Bool? = nil,
            isStaging: Bool? = nil,
            name: String? = nil,
            redirectCount: Double? = nil
        ) {
            self.createdBy = createdBy
            self.id = id
            self.key = key
            self.lastModified = lastModified
            self.alias = alias
            self.creator = creator
            self.isLive = isLive
            self.isStaging = isStaging
            self.name = name
            self.redirectCount = redirectCount
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply.Delete.Object3.Version {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var name: String?

        public init(id: String, type: String, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply.Delete.Object3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Version: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String
        public var id: String
        public var key: String
        @Named("lastModified")
        public var lastModified: Double
        public var alias: String?
        public var creator: VercelContracts4.V1.BulkRedirects.Reply.Delete.Object3.Version.Creator?
        @Named("isLive")
        public var isLive: Bool?
        @Named("isStaging")
        public var isStaging: Bool?
        public var name: String?
        @Named("redirectCount")
        public var redirectCount: Double?

        public init(
            createdBy: String,
            id: String,
            key: String,
            lastModified: Double,
            alias: String? = nil,
            creator: VercelContracts4.V1.BulkRedirects.Reply.Delete.Object3.Version.Creator? = nil,
            isLive: Bool? = nil,
            isStaging: Bool? = nil,
            name: String? = nil,
            redirectCount: Double? = nil
        ) {
            self.createdBy = createdBy
            self.id = id
            self.key = key
            self.lastModified = lastModified
            self.alias = alias
            self.creator = creator
            self.isLive = isLive
            self.isStaging = isStaging
            self.name = name
            self.redirectCount = redirectCount
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply.Delete {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["version"]) {
                    do throws(JSON.Error) {
                        return .object(try VercelContracts4.V1.BulkRedirects.Reply.Delete.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["version"]) {
                    do throws(JSON.Error) {
                        return .object2(try VercelContracts4.V1.BulkRedirects.Reply.Delete.Object2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["version"]) { return .object3(try VercelContracts4.V1.BulkRedirects.Reply.Delete.Object3.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts4.V1.BulkRedirects.Reply.Delete.Object.coder.json(value)
                case .object2(let value): try VercelContracts4.V1.BulkRedirects.Reply.Delete.Object2.coder.json(value)
                case .object3(let value): try VercelContracts4.V1.BulkRedirects.Reply.Delete.Object3.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var version: VercelContracts4.V1.BulkRedirects.Reply.Delete.Object.Version
        public var alias: String?

        public init(version: VercelContracts4.V1.BulkRedirects.Reply.Delete.Object.Version, alias: String? = nil) {
            self.version = version
            self.alias = alias
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply.Delete {
    @Coded(keys: .snake)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var version: VercelContracts4.V1.BulkRedirects.Reply.Delete.Object2.Version
        public var alias: JSON?

        public init(version: VercelContracts4.V1.BulkRedirects.Reply.Delete.Object2.Version, alias: JSON? = nil) {
            self.version = version
            self.alias = alias
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Reply.Delete {
    @Coded(keys: .snake)
    public struct Object3: Hashable, Sendable, JSON.Coded {
        public var version: VercelContracts4.V1.BulkRedirects.Reply.Delete.Object3.Version
        public var alias: String?

        public init(version: VercelContracts4.V1.BulkRedirects.Reply.Delete.Object3.Version, alias: String? = nil) {
            self.version = version
            self.alias = alias
        }
    }
}
