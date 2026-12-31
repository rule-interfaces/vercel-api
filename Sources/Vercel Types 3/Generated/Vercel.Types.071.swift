import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayVirtualModelConfig: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var deleted: Bool
        public var kind: String
        @Named("ownerId")
        public var ownerId: String
        public var status: String
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("virtualModelSlug")
        public var virtualModelSlug: String
        @Named("allowFallbackFromFast")
        public var allowFallbackFromFast: Bool?
        @Named("autoRouterDefaultVersion")
        public var autoRouterDefaultVersion: Double?
        @Named("baseUrl")
        public var baseUrl: String?
        @Named("byokCredentialIds")
        public var byokCredentialIds: [String]?
        public var caching: String?
        @Named("createdBy")
        public var createdBy: String?
        public var description: String?
        @Named("disallowPromptTraining")
        public var disallowPromptTraining: Bool?
        @Named("displayName")
        public var displayName: String?
        public var has: [Vercel.AiGatewayVirtualModelConfig.Has]?
        @Named("hipaaCompliant")
        public var hipaaCompliant: Bool?
        @Named("inferenceRegion")
        public var inferenceRegion: Vercel.AiGatewayVirtualModelConfig.InferenceRegion?
        @Named("instanceId")
        public var instanceId: String?
        public var models: [Vercel.AiGatewayVirtualModelConfig.Models]?
        @Named("modelSlug")
        public var modelSlug: String?
        @Named("observabilityTags")
        public var observabilityTags: [String]?
        @Named("providerOnly")
        public var providerOnly: [String]?
        @Named("providerOptions")
        public var providerOptions: [String: JSON]?
        @Named("providerOrder")
        public var providerOrder: [String]?
        @Named("providerTimeouts")
        public var providerTimeouts: Vercel.AiGatewayVirtualModelConfig.ProviderTimeouts?
        public var selector: Vercel.AiGatewayVirtualModelConfig.Selector?
        @Named("selectorOptions")
        public var selectorOptions: Vercel.AiGatewayVirtualModelConfig.SelectorOptions?
        @Named("serviceTier")
        public var serviceTier: Vercel.AiGatewayVirtualModelConfig.ServiceTier?
        public var sort: Vercel.AiGatewayVirtualModelConfig.Sort?
        public var speed: String?
        @Named("updatedBy")
        public var updatedBy: String?
        public var visibility: String?
        @Named("zeroDataRetention")
        public var zeroDataRetention: Bool?

        public init(
            createdAt: Double,
            deleted: Bool,
            kind: String,
            ownerId: String,
            status: String,
            updatedAt: Double,
            virtualModelSlug: String,
            allowFallbackFromFast: Bool? = nil,
            autoRouterDefaultVersion: Double? = nil,
            baseUrl: String? = nil,
            byokCredentialIds: [String]? = nil,
            caching: String? = nil,
            createdBy: String? = nil,
            description: String? = nil,
            disallowPromptTraining: Bool? = nil,
            displayName: String? = nil,
            has: [Vercel.AiGatewayVirtualModelConfig.Has]? = nil,
            hipaaCompliant: Bool? = nil,
            inferenceRegion: Vercel.AiGatewayVirtualModelConfig.InferenceRegion? = nil,
            instanceId: String? = nil,
            models: [Vercel.AiGatewayVirtualModelConfig.Models]? = nil,
            modelSlug: String? = nil,
            observabilityTags: [String]? = nil,
            providerOnly: [String]? = nil,
            providerOptions: [String: JSON]? = nil,
            providerOrder: [String]? = nil,
            providerTimeouts: Vercel.AiGatewayVirtualModelConfig.ProviderTimeouts? = nil,
            selector: Vercel.AiGatewayVirtualModelConfig.Selector? = nil,
            selectorOptions: Vercel.AiGatewayVirtualModelConfig.SelectorOptions? = nil,
            serviceTier: Vercel.AiGatewayVirtualModelConfig.ServiceTier? = nil,
            sort: Vercel.AiGatewayVirtualModelConfig.Sort? = nil,
            speed: String? = nil,
            updatedBy: String? = nil,
            visibility: String? = nil,
            zeroDataRetention: Bool? = nil
        ) {
            self.createdAt = createdAt
            self.deleted = deleted
            self.kind = kind
            self.ownerId = ownerId
            self.status = status
            self.updatedAt = updatedAt
            self.virtualModelSlug = virtualModelSlug
            self.allowFallbackFromFast = allowFallbackFromFast
            self.autoRouterDefaultVersion = autoRouterDefaultVersion
            self.baseUrl = baseUrl
            self.byokCredentialIds = byokCredentialIds
            self.caching = caching
            self.createdBy = createdBy
            self.description = description
            self.disallowPromptTraining = disallowPromptTraining
            self.displayName = displayName
            self.has = has
            self.hipaaCompliant = hipaaCompliant
            self.inferenceRegion = inferenceRegion
            self.instanceId = instanceId
            self.models = models
            self.modelSlug = modelSlug
            self.observabilityTags = observabilityTags
            self.providerOnly = providerOnly
            self.providerOptions = providerOptions
            self.providerOrder = providerOrder
            self.providerTimeouts = providerTimeouts
            self.selector = selector
            self.selectorOptions = selectorOptions
            self.serviceTier = serviceTier
            self.sort = sort
            self.speed = speed
            self.updatedBy = updatedBy
            self.visibility = visibility
            self.zeroDataRetention = zeroDataRetention
        }
    }
}

extension Vercel.AiGatewayVirtualModelConfig.Has {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "implicit-caching": .implicitCaching
            case "reasoning": .reasoning
            case "structured-output": .structuredOutput
            case "tool-use": .toolUse
            case "vision": .vision
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .implicitCaching: "implicit-caching"
        case .reasoning: "reasoning"
        case .structuredOutput: "structured-output"
        case .toolUse: "tool-use"
        case .vision: "vision"
        case .other(let value): value
        }
    }
}

extension Vercel.AiGatewayVirtualModelConfig.InferenceRegion.Providers.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "global": .global
            case "specific": .specific
            case "zone": .zone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "global"
        case .specific: "specific"
        case .zone: "zone"
        case .other(let value): value
        }
    }
}

extension Vercel.AiGatewayVirtualModelConfig.InferenceRegion.Providers {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case specific
        case zone
        case other(String)
    }
}

extension Vercel.AiGatewayVirtualModelConfig.InferenceRegion.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "global": .global
            case "specific": .specific
            case "zone": .zone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "global"
        case .specific: "specific"
        case .zone: "zone"
        case .other(let value): value
        }
    }
}

extension Vercel.AiGatewayVirtualModelConfig.InferenceRegion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Providers: Hashable, Sendable, JSON.Coded {
        @Named("geoRegion")
        public var geoRegion: String?
        @Named("providerRegion")
        public var providerRegion: String?
        public var scope: Vercel.AiGatewayVirtualModelConfig.InferenceRegion.Providers.Scope?

        public init(geoRegion: String? = nil, providerRegion: String? = nil, scope: Vercel.AiGatewayVirtualModelConfig.InferenceRegion.Providers.Scope? = nil) {
            self.geoRegion = geoRegion
            self.providerRegion = providerRegion
            self.scope = scope
        }
    }
}

extension Vercel.AiGatewayVirtualModelConfig.InferenceRegion {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case specific
        case zone
        case other(String)
    }
}

extension Vercel.AiGatewayVirtualModelConfig.Models.Slug.Effort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "high": .high
            case "low": .low
            case "max": .max
            case "medium": .medium
            case "minimal": .minimal
            case "none": .none
            case "xhigh": .xhigh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "high"
        case .low: "low"
        case .max: "max"
        case .medium: "medium"
        case .minimal: "minimal"
        case .none: "none"
        case .xhigh: "xhigh"
        case .other(let value): value
        }
    }
}

extension Vercel.AiGatewayVirtualModelConfig.Models.Slug {
    public enum Effort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case low
        case max
        case medium
        case minimal
        case none
        case xhigh
        case other(String)
    }
}

extension Vercel.AiGatewayVirtualModelConfig.Models {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["model", "when"]) { return .model(try Vercel.AiGatewayVirtualModelConfig.Models.Model.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["slug"]) { return .slug(try Vercel.AiGatewayVirtualModelConfig.Models.Slug.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .slug(let value): try Vercel.AiGatewayVirtualModelConfig.Models.Slug.coder.json(value)
                case .model(let value): try Vercel.AiGatewayVirtualModelConfig.Models.Model.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.AiGatewayVirtualModelConfig.Models {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slug: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var effort: Vercel.AiGatewayVirtualModelConfig.Models.Slug.Effort?
        public var intelligence: Double?

        public init(slug: String, effort: Vercel.AiGatewayVirtualModelConfig.Models.Slug.Effort? = nil, intelligence: Double? = nil) {
            self.slug = slug
            self.effort = effort
            self.intelligence = intelligence
        }
    }
}

extension Vercel.AiGatewayVirtualModelConfig.Models {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Model: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var when: Vercel.AiGatewayEvaluationFallbackCondition

        public init(model: String, when: Vercel.AiGatewayEvaluationFallbackCondition) {
            self.model = model
            self.when = when
        }
    }
}

extension Vercel.AiGatewayVirtualModelConfig.Selector {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cost": .cost
            case "intelligence": .intelligence
            case "tps": .tps
            case "ttft": .ttft
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cost: "cost"
        case .intelligence: "intelligence"
        case .tps: "tps"
        case .ttft: "ttft"
        case .other(let value): value
        }
    }
}

extension Vercel.AiGatewayVirtualModelConfig.ServiceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fast": .fast
            case "flex": .flex
            case "priority": .priority
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fast: "fast"
        case .flex: "flex"
        case .priority: "priority"
        case .other(let value): value
        }
    }
}

extension Vercel.AiGatewayVirtualModelConfig.Sort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cost": .cost
            case "latency": .latency
            case "price": .price
            case "throughput": .throughput
            case "tps": .tps
            case "ttft": .ttft
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cost: "cost"
        case .latency: "latency"
        case .price: "price"
        case .throughput: "throughput"
        case .tps: "tps"
        case .ttft: "ttft"
        case .other(let value): value
        }
    }
}

extension Vercel.AiGatewayVirtualModelConfig {
    public enum Has: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case implicitCaching
        case reasoning
        case structuredOutput
        case toolUse
        case vision
        case other(String)
    }
}

extension Vercel.AiGatewayVirtualModelConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceRegion: Hashable, Sendable, JSON.Coded {
        @Named("geoRegion")
        public var geoRegion: String?
        @Named("providerRegion")
        public var providerRegion: String?
        public var providers: [String: Vercel.AiGatewayVirtualModelConfig.InferenceRegion.Providers?]?
        public var scope: Vercel.AiGatewayVirtualModelConfig.InferenceRegion.Scope?

        public init(
            geoRegion: String? = nil,
            providerRegion: String? = nil,
            providers: [String: Vercel.AiGatewayVirtualModelConfig.InferenceRegion.Providers?]? = nil,
            scope: Vercel.AiGatewayVirtualModelConfig.InferenceRegion.Scope? = nil
        ) {
            self.geoRegion = geoRegion
            self.providerRegion = providerRegion
            self.providers = providers
            self.scope = scope
        }
    }
}

extension Vercel.AiGatewayVirtualModelConfig {
    public enum Models: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case slug(Vercel.AiGatewayVirtualModelConfig.Models.Slug)
        indirect case model(Vercel.AiGatewayVirtualModelConfig.Models.Model)
        case other(JSON)
    }
}

extension Vercel.AiGatewayVirtualModelConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProviderTimeouts: Hashable, Sendable, JSON.Coded {
        public var byok: [String: Double]?

        public init(byok: [String: Double]? = nil) {
            self.byok = byok
        }
    }
}

extension Vercel.AiGatewayVirtualModelConfig {
    public enum Selector: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cost
        case intelligence
        case tps
        case ttft
        case other(String)
    }
}

extension Vercel.AiGatewayVirtualModelConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelectorOptions: Hashable, Sendable, JSON.Coded {
        public var cost: JSON?
        public var intelligence: JSON?
        public var tps: JSON?
        public var ttft: JSON?

        public init(cost: JSON? = nil, intelligence: JSON? = nil, tps: JSON? = nil, ttft: JSON? = nil) {
            self.cost = cost
            self.intelligence = intelligence
            self.tps = tps
            self.ttft = ttft
        }
    }
}

extension Vercel.AiGatewayVirtualModelConfig {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fast
        case flex
        case priority
        case other(String)
    }
}

extension Vercel.AiGatewayVirtualModelConfig {
    public enum Sort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cost
        case latency
        case price
        case throughput
        case tps
        case ttft
        case other(String)
    }
}
