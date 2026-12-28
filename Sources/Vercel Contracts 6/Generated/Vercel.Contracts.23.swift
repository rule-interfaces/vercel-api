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

extension VercelContracts6.V1.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SearchRepo: SearchRepo.Interface, Sendable {
        public protocol Interface {
            func get(_ query: VercelContracts6.V1.Integrations.SearchRepo.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts6.V1.Integrations.SearchRepo.Reply.Get
        }
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo: HTTP.Interface {}

extension VercelContracts6.V1.Integrations.SearchRepo.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/integrations/search-repo"
        HTTP.Query.form(VercelContracts6.V1.Integrations.SearchRepo.Request.GetQuery.self)
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo {
    public enum Request {}
}

extension VercelContracts6.V1.Integrations.SearchRepo.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var query: String?
        @Named("namespaceId")
        public var namespaceId: VercelContracts6.V1.Integrations.SearchRepo.Request.GetQuery.NamespaceId?
        public var provider: VercelContracts6.V1.Integrations.SearchRepo.Request.GetQuery.Provider?
        @Named("installationId")
        public var installationId: String?
        public var host: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            query: String? = nil,
            namespaceId: VercelContracts6.V1.Integrations.SearchRepo.Request.GetQuery.NamespaceId? = nil,
            provider: VercelContracts6.V1.Integrations.SearchRepo.Request.GetQuery.Provider? = nil,
            installationId: String? = nil,
            host: String? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.query = query
            self.namespaceId = namespaceId
            self.provider = provider
            self.installationId = installationId
            self.host = host
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo {
    public enum Reply {}
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case object2(VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object2)
        indirect case object3(VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object3)
        indirect case object4(VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object4)
        indirect case object5(VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5)
        indirect case object6(VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Request.GetQuery.NamespaceId {
    public static var fields: Vercel.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Vercel.read(Double.fields, node) { return .number(value) }
                if let value = Vercel.read(String.fields, node) { return .text(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Request.GetQuery.Provider {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Request.GetQuery {
    public indirect enum NamespaceId: Hashable, Sendable, Form.Coded {
        case text(String)
        case number(Double)
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Request.GetQuery {
    public enum Provider: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case github
        case githubLimited = "github-limited"
        case githubCustomHost = "github-custom-host"
        case gitlab
        case bitbucket
        case cursorOrigin = "cursor-origin"
        case entire
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object2.Error.Code {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object2.Error {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case installationNotFound = "installation_not_found"
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object2.Error.Code
        public var message: String

        public init(message: String) {
            self.message = message
            self.code = .installationNotFound
        }

        private init(code: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object2.Error.Code, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object3.Repos.OwnerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team": .team
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .team: "team"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object3.Repos.Provider {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object3.Repos {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object3.Repos {
    public enum OwnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case user
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object3.Repos {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cursorOrigin = "cursor-origin"
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object3 {
    @Coded(keys: .snake)
    public struct GitAccount: Hashable, Sendable, JSON.Coded {
        public var provider: String
        @Named("namespaceId")
        public var namespaceId: String?

        public init(provider: String, namespaceId: String? = nil) {
            self.provider = provider
            self.namespaceId = namespaceId
        }
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repos: Hashable, Sendable, JSON.Coded {
        @Named("defaultBranch")
        public var defaultBranch: String
        public var id: String
        public var name: String
        public var namespace: String
        public var owner: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object3.Repos.Owner
        @Named("ownerType")
        public var ownerType: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object3.Repos.OwnerType
        public var `private`: Bool
        public let provider: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object3.Repos.Provider
        public var slug: String
        @Named("updatedAt")
        public var updatedAt: Double
        public var url: String

        public init(
            defaultBranch: String,
            id: String,
            name: String,
            namespace: String,
            owner: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object3.Repos.Owner,
            ownerType: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object3.Repos.OwnerType,
            private: Bool,
            slug: String,
            updatedAt: Double,
            url: String
        ) {
            self.defaultBranch = defaultBranch
            self.id = id
            self.name = name
            self.namespace = namespace
            self.owner = owner
            self.ownerType = ownerType
            self.`private` = `private`
            self.slug = slug
            self.updatedAt = updatedAt
            self.url = url
            self.provider = .cursorOrigin
        }

        private init(
            defaultBranch: String,
            id: String,
            name: String,
            namespace: String,
            owner: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object3.Repos.Owner,
            ownerType: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object3.Repos.OwnerType,
            private: Bool,
            provider: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object3.Repos.Provider,
            slug: String,
            updatedAt: Double,
            url: String
        ) {
            self.defaultBranch = defaultBranch
            self.id = id
            self.name = name
            self.namespace = namespace
            self.owner = owner
            self.ownerType = ownerType
            self.`private` = `private`
            self.provider = provider
            self.slug = slug
            self.updatedAt = updatedAt
            self.url = url
        }
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object4.Error.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "installation_not_found": .installationNotFound
            case "installation_selection_required": .installationSelectionRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .installationNotFound: "installation_not_found"
        case .installationSelectionRequired: "installation_selection_required"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object4.Error {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case installationNotFound
        case installationSelectionRequired
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object4 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object4.Error.Code
        public var message: String

        public init(code: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object4.Error.Code, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5.GitAccount.Provider {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5.GitAccount {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entire
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5.Repos.OwnerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team": .team
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .team: "team"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5.Repos.Provider {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5.Repos {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5.Repos {
    public enum OwnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case user
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5.Repos {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entire
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5 {
    @Coded(keys: .snake)
    public struct GitAccount: Hashable, Sendable, JSON.Coded {
        public let provider: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5.GitAccount.Provider
        @Named("namespaceId")
        public var namespaceId: String?

        public init(namespaceId: String? = nil) {
            self.namespaceId = namespaceId
            self.provider = .entire
        }

        private init(provider: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5.GitAccount.Provider, namespaceId: String?) {
            self.provider = provider
            self.namespaceId = namespaceId
        }
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repos: Hashable, Sendable, JSON.Coded {
        @Named("defaultBranch")
        public var defaultBranch: String
        public var id: String
        public var name: String
        public var namespace: String
        public var owner: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5.Repos.Owner
        @Named("ownerType")
        public var ownerType: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5.Repos.OwnerType
        public var `private`: Bool
        public let provider: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5.Repos.Provider
        public var slug: String
        @Named("updatedAt")
        public var updatedAt: Double
        public var url: String

        public init(
            defaultBranch: String,
            id: String,
            name: String,
            namespace: String,
            owner: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5.Repos.Owner,
            ownerType: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5.Repos.OwnerType,
            private: Bool,
            slug: String,
            updatedAt: Double,
            url: String
        ) {
            self.defaultBranch = defaultBranch
            self.id = id
            self.name = name
            self.namespace = namespace
            self.owner = owner
            self.ownerType = ownerType
            self.`private` = `private`
            self.slug = slug
            self.updatedAt = updatedAt
            self.url = url
            self.provider = .entire
        }

        private init(
            defaultBranch: String,
            id: String,
            name: String,
            namespace: String,
            owner: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5.Repos.Owner,
            ownerType: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5.Repos.OwnerType,
            private: Bool,
            provider: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5.Repos.Provider,
            slug: String,
            updatedAt: Double,
            url: String
        ) {
            self.defaultBranch = defaultBranch
            self.id = id
            self.name = name
            self.namespace = namespace
            self.owner = owner
            self.ownerType = ownerType
            self.`private` = `private`
            self.provider = provider
            self.slug = slug
            self.updatedAt = updatedAt
            self.url = url
        }
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.GitAccount.NamespaceId {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.GitAccount.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bitbucket": .bitbucket
            case "cursor-origin": .cursorOrigin
            case "entire": .entire
            case "github": .github
            case "github-custom-host": .githubCustomHost
            case "github-limited": .githubLimited
            case "gitlab": .gitlab
            case "vercel": .vercel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bitbucket: "bitbucket"
        case .cursorOrigin: "cursor-origin"
        case .entire: "entire"
        case .github: "github"
        case .githubCustomHost: "github-custom-host"
        case .githubLimited: "github-limited"
        case .gitlab: "gitlab"
        case .vercel: "vercel"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.GitAccount {
    public enum NamespaceId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.GitAccount {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case cursorOrigin
        case entire
        case github
        case githubCustomHost
        case githubLimited
        case gitlab
        case vercel
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.Repos.Id {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.Repos.Owner.Id {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.Repos.Owner {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.Repos.OwnerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team": .team
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .team: "team"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.Repos.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bitbucket": .bitbucket
            case "cursor-origin": .cursorOrigin
            case "entire": .entire
            case "github": .github
            case "github-custom-host": .githubCustomHost
            case "github-limited": .githubLimited
            case "gitlab": .gitlab
            case "vercel": .vercel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bitbucket: "bitbucket"
        case .cursorOrigin: "cursor-origin"
        case .entire: "entire"
        case .github: "github"
        case .githubCustomHost: "github-custom-host"
        case .githubLimited: "github-limited"
        case .gitlab: "gitlab"
        case .vercel: "vercel"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.Repos {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.Repos {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var id: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.Repos.Owner.Id
        public var name: String

        public init(id: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.Repos.Owner.Id, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.Repos {
    public enum OwnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case user
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.Repos {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case cursorOrigin
        case entire
        case github
        case githubCustomHost
        case githubLimited
        case gitlab
        case vercel
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6 {
    @Coded(keys: .snake)
    public struct GitAccount: Hashable, Sendable, JSON.Coded {
        public var provider: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.GitAccount.Provider
        @Named("namespaceId")
        public var namespaceId: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.GitAccount.NamespaceId?

        public init(
            provider: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.GitAccount.Provider,
            namespaceId: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.GitAccount.NamespaceId? = nil
        ) {
            self.provider = provider
            self.namespaceId = namespaceId
        }
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repos: Hashable, Sendable, JSON.Coded {
        @Named("defaultBranch")
        public var defaultBranch: String
        public var id: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.Repos.Id
        public var name: String
        public var namespace: String
        public var owner: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.Repos.Owner
        @Named("ownerType")
        public var ownerType: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.Repos.OwnerType
        public var `private`: Bool
        public var provider: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.Repos.Provider
        public var slug: String
        @Named("updatedAt")
        public var updatedAt: Double
        public var url: String

        public init(
            defaultBranch: String,
            id: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.Repos.Id,
            name: String,
            namespace: String,
            owner: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.Repos.Owner,
            ownerType: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.Repos.OwnerType,
            private: Bool,
            provider: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.Repos.Provider,
            slug: String,
            updatedAt: Double,
            url: String
        ) {
            self.defaultBranch = defaultBranch
            self.id = id
            self.name = name
            self.namespace = namespace
            self.owner = owner
            self.ownerType = ownerType
            self.`private` = `private`
            self.provider = provider
            self.slug = slug
            self.updatedAt = updatedAt
            self.url = url
        }
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["gitAccount", "repos"]) {
                    do throws(JSON.Error) {
                        return .object3(try VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object3.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["gitAccount", "repos"]) {
                    do throws(JSON.Error) {
                        return .object5(try VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["gitAccount", "repos"]) { return .object6(try VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["error"]) {
                    do throws(JSON.Error) {
                        return .object2(try VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["error"]) { return .object4(try VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object4.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .object2(let value): try VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object2.coder.json(value)
                case .object3(let value): try VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object3.coder.json(value)
                case .object4(let value): try VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object4.coder.json(value)
                case .object5(let value): try VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5.coder.json(value)
                case .object6(let value): try VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var error: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object2.Error

        public init(error: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object2.Error) {
            self.error = error
        }
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object3: Hashable, Sendable, JSON.Coded {
        @Named("gitAccount")
        public var gitAccount: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object3.GitAccount
        public var repos: [VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object3.Repos]

        public init(gitAccount: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object3.GitAccount, repos: [VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object3.Repos]) {
            self.gitAccount = gitAccount
            self.repos = repos
        }
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object4: Hashable, Sendable, JSON.Coded {
        public var error: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object4.Error

        public init(error: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object4.Error) {
            self.error = error
        }
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object5: Hashable, Sendable, JSON.Coded {
        @Named("gitAccount")
        public var gitAccount: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5.GitAccount
        public var repos: [VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5.Repos]

        public init(gitAccount: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5.GitAccount, repos: [VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object5.Repos]) {
            self.gitAccount = gitAccount
            self.repos = repos
        }
    }
}

extension VercelContracts6.V1.Integrations.SearchRepo.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object6: Hashable, Sendable, JSON.Coded {
        @Named("gitAccount")
        public var gitAccount: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.GitAccount
        public var repos: [VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.Repos]

        public init(gitAccount: VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.GitAccount, repos: [VercelContracts6.V1.Integrations.SearchRepo.Reply.Get.Object6.Repos]) {
            self.gitAccount = gitAccount
            self.repos = repos
        }
    }
}
