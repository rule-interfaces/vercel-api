import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum CustomEnvironment: Hashable, Sendable, JSON.Coded {
        indirect case createdAt(Vercel.CustomEnvironment.CreatedAt)
        indirect case object(Vercel.CustomEnvironment.Object)
        case other(JSON)
    }
}

extension Vercel.CustomEnvironment.CreatedAt.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "development": .development
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .development: "development"
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension Vercel.CustomEnvironment.CreatedAt {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension Vercel.CustomEnvironment {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["createdAt", "id", "slug", "type", "updatedAt"]) { return .createdAt(try Vercel.CustomEnvironment.CreatedAt.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["id"]) { return .object(try Vercel.CustomEnvironment.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createdAt(let value): try Vercel.CustomEnvironment.CreatedAt.coder.json(value)
                case .object(let value): try Vercel.CustomEnvironment.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.CustomEnvironment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedAt: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var slug: String
        public var type: Vercel.CustomEnvironment.CreatedAt.TypeValue
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("branchMatcher")
        public var branchMatcher: Vercel.BranchMatcher?
        @Named("currentDeploymentAliases")
        public var currentDeploymentAliases: [String]?
        public var description: String?
        public var domains: [Vercel.Domains]?

        public init(
            createdAt: Double,
            id: String,
            slug: String,
            type: Vercel.CustomEnvironment.CreatedAt.TypeValue,
            updatedAt: Double,
            branchMatcher: Vercel.BranchMatcher? = nil,
            currentDeploymentAliases: [String]? = nil,
            description: String? = nil,
            domains: [Vercel.Domains]? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.slug = slug
            self.type = type
            self.updatedAt = updatedAt
            self.branchMatcher = branchMatcher
            self.currentDeploymentAliases = currentDeploymentAliases
            self.description = description
            self.domains = domains
        }
    }
}

extension Vercel.CustomEnvironment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
