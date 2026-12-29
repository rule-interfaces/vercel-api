import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomEnvironments2: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var slug: String
        public var type: Vercel.CustomEnvironments2.TypeValue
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
            type: Vercel.CustomEnvironments2.TypeValue,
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

extension Vercel.CustomEnvironments2.TypeValue {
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

extension Vercel.CustomEnvironments2 {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}
