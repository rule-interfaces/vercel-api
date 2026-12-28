public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListEventTypesResponse: Hashable, Sendable, JSON.Coded {
        public var categories: [Vercel.ListEventTypesResponse.Categories]
        public var types: [Vercel.ListEventType]

        public init(categories: [Vercel.ListEventTypesResponse.Categories], types: [Vercel.ListEventType]) {
            self.categories = categories
            self.types = types
        }
    }
}

extension Vercel.ListEventTypesResponse.Categories.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "ai": .ai
            case "ai-gateway": .aiGateway
            case "billing": .billing
            case "connect": .connect
            case "deployment": .deployment
            case "domain": .domain
            case "edge": .edge
            case "env-variable": .envVariable
            case "feature-flags": .featureFlags
            case "firewall": .firewall
            case "integration": .integration
            case "microfrontends": .microfrontends
            case "network": .network
            case "observability": .observability
            case "other": .other
            case "project": .project
            case "security": .security
            case "storage": .storage
            case "team": .team
            case "v0": .v0
            case "vercel-app": .vercelApp
            case "workflow": .workflow
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .ai: "ai"
        case .aiGateway: "ai-gateway"
        case .billing: "billing"
        case .connect: "connect"
        case .deployment: "deployment"
        case .domain: "domain"
        case .edge: "edge"
        case .envVariable: "env-variable"
        case .featureFlags: "feature-flags"
        case .firewall: "firewall"
        case .integration: "integration"
        case .microfrontends: "microfrontends"
        case .network: "network"
        case .observability: "observability"
        case .other: "other"
        case .project: "project"
        case .security: "security"
        case .storage: "storage"
        case .team: "team"
        case .v0: "v0"
        case .vercelApp: "vercel-app"
        case .workflow: "workflow"
        case .otherValue(let value): value
        }
    }
}

extension Vercel.ListEventTypesResponse.Categories {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case ai
        case aiGateway
        case billing
        case connect
        case deployment
        case domain
        case edge
        case envVariable
        case featureFlags
        case firewall
        case integration
        case microfrontends
        case network
        case observability
        case other
        case project
        case security
        case storage
        case team
        case v0
        case vercelApp
        case workflow
        case otherValue(String)
    }
}

extension Vercel.ListEventTypesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Categories: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var name: Vercel.ListEventTypesResponse.Categories.Name

        public init(label: String, name: Vercel.ListEventTypesResponse.Categories.Name) {
            self.label = label
            self.name = name
        }
    }
}
