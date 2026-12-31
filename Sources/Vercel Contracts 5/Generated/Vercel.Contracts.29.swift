import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_2
public import Vercel_Types_3
public import Vercel_Types_4

extension VercelContracts5.AiGateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VirtualModelConfigs: VirtualModelConfigs.Interface, Sendable {
        public protocol Interface {
            var list: VercelContracts5.AiGateway.VirtualModelConfigs.List { get }
            func get(_ query: VercelContracts5.AiGateway.VirtualModelConfigs.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts5.AiGateway.VirtualModelConfigs.Reply.GetQuery
            func create(
                _ query: VercelContracts5.AiGateway.VirtualModelConfigs.Request.CreateQuery,
                _ request: VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create
            ) async throws(Vercel.Failure) -> Vercel.AiGatewayVirtualModelConfig
            func update(
                _ query: VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery2,
                _ request: VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery
            ) async throws(Vercel.Failure) -> Vercel.AiGatewayVirtualModelConfig
            func delete(_ query: VercelContracts5.AiGateway.VirtualModelConfigs.Request.DeleteQuery) async throws(Vercel.Failure) -> JSON
            func get(vmcSlug: String, _ query: VercelContracts5.AiGateway.VirtualModelConfigs.Request.GetVmcSlugQuery) async throws(Vercel.Failure) -> Vercel.AiGatewayVirtualModelConfig
            func update(
                vmcSlug: String,
                _ query: VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlugQuery,
                _ request: VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug
            ) async throws(Vercel.Failure) -> Vercel.AiGatewayVirtualModelConfig
            func delete(vmcSlug: String, _ query: VercelContracts5.AiGateway.VirtualModelConfigs.Request.DeleteVmcSlugQuery) async throws(Vercel.Failure) -> JSON
        }
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs: HTTP.Interface {}

extension VercelContracts5.AiGateway.VirtualModelConfigs.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ai-gateway/virtual-model-configs"
        HTTP.Query.form(VercelContracts5.AiGateway.VirtualModelConfigs.Request.GetQuery.self)
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ai-gateway/virtual-model-configs"
        HTTP.Query.form(VercelContracts5.AiGateway.VirtualModelConfigs.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.self)
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.UpdateQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "ai-gateway/virtual-model-configs"
        HTTP.Query.form(VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery2.self)
        HTTP.Body.json(VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery.self)
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.DeleteQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "ai-gateway/virtual-model-configs"
        HTTP.Query.form(VercelContracts5.AiGateway.VirtualModelConfigs.Request.DeleteQuery.self)
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.GetVmcSlug: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("ai-gateway/virtual-model-configs/list")
        "ai-gateway/virtual-model-configs"
        \.vmcSlug
        HTTP.Query.form(VercelContracts5.AiGateway.VirtualModelConfigs.Request.GetVmcSlugQuery.self)
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.UpdateVmcSlug: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "ai-gateway/virtual-model-configs"
        \.vmcSlug
        HTTP.Query.form(VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlugQuery.self)
        HTTP.Body.json(VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.self)
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.DeleteVmcSlug: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "ai-gateway/virtual-model-configs"
        \.vmcSlug
        HTTP.Query.form(VercelContracts5.AiGateway.VirtualModelConfigs.Request.DeleteVmcSlugQuery.self)
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs {
    public enum Request {}
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("ownerId")
        public var ownerId: String?
        @Named("virtualModelSlug")
        public var virtualModelSlug: String?
        public var limit: Int64?
        public var cursor: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(ownerId: String? = nil, virtualModelSlug: String? = nil, limit: Int64? = nil, cursor: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.ownerId = ownerId
            self.virtualModelSlug = virtualModelSlug
            self.limit = limit
            self.cursor = cursor
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request {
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

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("virtualModelSlug")
        public var virtualModelSlug: String
        @Named("displayName")
        public var displayName: String?
        public var description: String?
        public var status: String?
        @Named("modelSlug")
        public var modelSlug: String?
        public var models: [Vercel.Models]?
        @Named("providerOrder")
        public var providerOrder: [String]?
        @Named("providerOnly")
        public var providerOnly: [String]?
        @Named("observabilityTags")
        public var observabilityTags: [String]?
        @Named("providerOptions")
        public var providerOptions: [String: JSON]?
        @Named("byokCredentialIds")
        public var byokCredentialIds: [String]?
        @Named("inferenceRegion")
        public var inferenceRegion: VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.InferenceRegion?
        public var sort: VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.Sort?
        public var has: [VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.Has]?
        public var caching: VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.Caching?
        @Named("serviceTier")
        public var serviceTier: VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.ServiceTier?
        @Named("providerTimeouts")
        public var providerTimeouts: VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.ProviderTimeouts?
        @Named("zeroDataRetention")
        public var zeroDataRetention: Bool?
        @Named("hipaaCompliant")
        public var hipaaCompliant: Bool?
        @Named("disallowPromptTraining")
        public var disallowPromptTraining: Bool?
        public var speed: String?
        @Named("allowFallbackFromFast")
        public var allowFallbackFromFast: Bool?

        public init(
            virtualModelSlug: String,
            displayName: String? = nil,
            description: String? = nil,
            status: String? = nil,
            modelSlug: String? = nil,
            models: [Vercel.Models]? = nil,
            providerOrder: [String]? = nil,
            providerOnly: [String]? = nil,
            observabilityTags: [String]? = nil,
            providerOptions: [String: JSON]? = nil,
            byokCredentialIds: [String]? = nil,
            inferenceRegion: VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.InferenceRegion? = nil,
            sort: VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.Sort? = nil,
            has: [VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.Has]? = nil,
            caching: VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.Caching? = nil,
            serviceTier: VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.ServiceTier? = nil,
            providerTimeouts: VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.ProviderTimeouts? = nil,
            zeroDataRetention: Bool? = nil,
            hipaaCompliant: Bool? = nil,
            disallowPromptTraining: Bool? = nil,
            speed: String? = nil,
            allowFallbackFromFast: Bool? = nil
        ) {
            self.virtualModelSlug = virtualModelSlug
            self.displayName = displayName
            self.description = description
            self.status = status
            self.modelSlug = modelSlug
            self.models = models
            self.providerOrder = providerOrder
            self.providerOnly = providerOnly
            self.observabilityTags = observabilityTags
            self.providerOptions = providerOptions
            self.byokCredentialIds = byokCredentialIds
            self.inferenceRegion = inferenceRegion
            self.sort = sort
            self.has = has
            self.caching = caching
            self.serviceTier = serviceTier
            self.providerTimeouts = providerTimeouts
            self.zeroDataRetention = zeroDataRetention
            self.hipaaCompliant = hipaaCompliant
            self.disallowPromptTraining = disallowPromptTraining
            self.speed = speed
            self.allowFallbackFromFast = allowFallbackFromFast
        }
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery2: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateQuery: Hashable, Sendable, JSON.Coded {
        @Named("virtualModelSlug")
        public var virtualModelSlug: String
        @Named("displayName")
        public var displayName: String?
        public var description: String?
        public var status: String?
        @Named("modelSlug")
        public var modelSlug: String?
        public var models: [Vercel.Models]?
        @Named("providerOrder")
        public var providerOrder: [String]?
        @Named("providerOnly")
        public var providerOnly: [String]?
        @Named("observabilityTags")
        public var observabilityTags: [String]?
        public var deleted: Bool?
        @Named("providerOptions")
        public var providerOptions: [String: JSON]?
        @Named("byokCredentialIds")
        public var byokCredentialIds: [String]?
        @Named("inferenceRegion")
        public var inferenceRegion: Vercel.InferenceRegion?
        public var sort: VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Sort?
        public var has: [VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Has]?
        public var caching: VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Caching?
        @Named("serviceTier")
        public var serviceTier: VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery.ServiceTier?
        @Named("providerTimeouts")
        public var providerTimeouts: Vercel.ProviderTimeouts?
        @Named("zeroDataRetention")
        public var zeroDataRetention: Bool?
        @Named("hipaaCompliant")
        public var hipaaCompliant: Bool?
        @Named("disallowPromptTraining")
        public var disallowPromptTraining: Bool?
        public var speed: String?
        @Named("allowFallbackFromFast")
        public var allowFallbackFromFast: Bool?

        public init(
            virtualModelSlug: String,
            displayName: String? = nil,
            description: String? = nil,
            status: String? = nil,
            modelSlug: String? = nil,
            models: [Vercel.Models]? = nil,
            providerOrder: [String]? = nil,
            providerOnly: [String]? = nil,
            observabilityTags: [String]? = nil,
            deleted: Bool? = nil,
            providerOptions: [String: JSON]? = nil,
            byokCredentialIds: [String]? = nil,
            inferenceRegion: Vercel.InferenceRegion? = nil,
            sort: VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Sort? = nil,
            has: [VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Has]? = nil,
            caching: VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Caching? = nil,
            serviceTier: VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery.ServiceTier? = nil,
            providerTimeouts: Vercel.ProviderTimeouts? = nil,
            zeroDataRetention: Bool? = nil,
            hipaaCompliant: Bool? = nil,
            disallowPromptTraining: Bool? = nil,
            speed: String? = nil,
            allowFallbackFromFast: Bool? = nil
        ) {
            self.virtualModelSlug = virtualModelSlug
            self.displayName = displayName
            self.description = description
            self.status = status
            self.modelSlug = modelSlug
            self.models = models
            self.providerOrder = providerOrder
            self.providerOnly = providerOnly
            self.observabilityTags = observabilityTags
            self.deleted = deleted
            self.providerOptions = providerOptions
            self.byokCredentialIds = byokCredentialIds
            self.inferenceRegion = inferenceRegion
            self.sort = sort
            self.has = has
            self.caching = caching
            self.serviceTier = serviceTier
            self.providerTimeouts = providerTimeouts
            self.zeroDataRetention = zeroDataRetention
            self.hipaaCompliant = hipaaCompliant
            self.disallowPromptTraining = disallowPromptTraining
            self.speed = speed
            self.allowFallbackFromFast = allowFallbackFromFast
        }
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("virtualModelSlug")
        public var virtualModelSlug: String
        @Named("ownerId")
        public var ownerId: String?
        @Named("updatedBy")
        public var updatedBy: String?
        @Named("actingIp")
        public var actingIp: String?
        @Named("actingUserAgent")
        public var actingUserAgent: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(virtualModelSlug: String, ownerId: String? = nil, updatedBy: String? = nil, actingIp: String? = nil, actingUserAgent: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.virtualModelSlug = virtualModelSlug
            self.ownerId = ownerId
            self.updatedBy = updatedBy
            self.actingIp = actingIp
            self.actingUserAgent = actingUserAgent
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetVmcSlugQuery: Hashable, Sendable, Form.Coded {
        @Named("ownerId")
        public var ownerId: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(ownerId: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.ownerId = ownerId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateVmcSlugQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateVmcSlug: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var description: String?
        public var status: String?
        @Named("modelSlug")
        public var modelSlug: String?
        public var models: [Vercel.Models]?
        @Named("providerOrder")
        public var providerOrder: [String]?
        @Named("providerOnly")
        public var providerOnly: [String]?
        @Named("observabilityTags")
        public var observabilityTags: [String]?
        public var deleted: Bool?
        @Named("providerOptions")
        public var providerOptions: [String: JSON]?
        @Named("byokCredentialIds")
        public var byokCredentialIds: [String]?
        @Named("inferenceRegion")
        public var inferenceRegion: Vercel.InferenceRegion?
        public var sort: VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Sort?
        public var has: [VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Has]?
        public var caching: VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Caching?
        @Named("serviceTier")
        public var serviceTier: VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.ServiceTier?
        @Named("providerTimeouts")
        public var providerTimeouts: Vercel.ProviderTimeouts?
        @Named("zeroDataRetention")
        public var zeroDataRetention: Bool?
        @Named("hipaaCompliant")
        public var hipaaCompliant: Bool?
        @Named("disallowPromptTraining")
        public var disallowPromptTraining: Bool?
        public var speed: String?
        @Named("allowFallbackFromFast")
        public var allowFallbackFromFast: Bool?

        public init(
            displayName: String? = nil,
            description: String? = nil,
            status: String? = nil,
            modelSlug: String? = nil,
            models: [Vercel.Models]? = nil,
            providerOrder: [String]? = nil,
            providerOnly: [String]? = nil,
            observabilityTags: [String]? = nil,
            deleted: Bool? = nil,
            providerOptions: [String: JSON]? = nil,
            byokCredentialIds: [String]? = nil,
            inferenceRegion: Vercel.InferenceRegion? = nil,
            sort: VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Sort? = nil,
            has: [VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Has]? = nil,
            caching: VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Caching? = nil,
            serviceTier: VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.ServiceTier? = nil,
            providerTimeouts: Vercel.ProviderTimeouts? = nil,
            zeroDataRetention: Bool? = nil,
            hipaaCompliant: Bool? = nil,
            disallowPromptTraining: Bool? = nil,
            speed: String? = nil,
            allowFallbackFromFast: Bool? = nil
        ) {
            self.displayName = displayName
            self.description = description
            self.status = status
            self.modelSlug = modelSlug
            self.models = models
            self.providerOrder = providerOrder
            self.providerOnly = providerOnly
            self.observabilityTags = observabilityTags
            self.deleted = deleted
            self.providerOptions = providerOptions
            self.byokCredentialIds = byokCredentialIds
            self.inferenceRegion = inferenceRegion
            self.sort = sort
            self.has = has
            self.caching = caching
            self.serviceTier = serviceTier
            self.providerTimeouts = providerTimeouts
            self.zeroDataRetention = zeroDataRetention
            self.hipaaCompliant = hipaaCompliant
            self.disallowPromptTraining = disallowPromptTraining
            self.speed = speed
            self.allowFallbackFromFast = allowFallbackFromFast
        }
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteVmcSlugQuery: Hashable, Sendable, Form.Coded {
        @Named("ownerId")
        public var ownerId: String?
        @Named("updatedBy")
        public var updatedBy: String?
        @Named("actingIp")
        public var actingIp: String?
        @Named("actingUserAgent")
        public var actingUserAgent: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(ownerId: String? = nil, updatedBy: String? = nil, actingIp: String? = nil, actingUserAgent: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.ownerId = ownerId
            self.updatedBy = updatedBy
            self.actingIp = actingIp
            self.actingUserAgent = actingUserAgent
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs {
    public enum Reply {}
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Reply {
    public enum GetQuery: Hashable, Sendable, JSON.Coded {
        indirect case aiGatewayVirtualModelConfig(Vercel.AiGatewayVirtualModelConfig)
        indirect case aiGatewayVirtualModelConfigList(Vercel.AiGatewayVirtualModelConfigList)
        case other(JSON)
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Reply.GetQuery {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["createdAt", "deleted", "kind", "ownerId", "status", "updatedAt", "virtualModelSlug"]) {
                    return .aiGatewayVirtualModelConfig(try Vercel.AiGatewayVirtualModelConfig.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["virtualModelConfigs"]) { return .aiGatewayVirtualModelConfigList(try Vercel.AiGatewayVirtualModelConfigList.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aiGatewayVirtualModelConfig(let value): try Vercel.AiGatewayVirtualModelConfig.coder.json(value)
                case .aiGatewayVirtualModelConfigList(let value): try Vercel.AiGatewayVirtualModelConfigList.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.InferenceRegion.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "zone": .zone
            case "global": .global
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .zone: "zone"
        case .global: "global"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.InferenceRegion {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case zone
        case global
        case other(String)
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.Sort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "@default": .`default`
            case "cost": .cost
            case "ttft": .ttft
            case "tps": .tps
            case "price": .price
            case "latency": .latency
            case "throughput": .throughput
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "@default"
        case .cost: "cost"
        case .ttft: "ttft"
        case .tps: "tps"
        case .price: "price"
        case .latency: "latency"
        case .throughput: "throughput"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.Has {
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

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.Caching {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "@default": .`default`
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "@default"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.ServiceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "@default": .`default`
            case "flex": .flex
            case "priority": .priority
            case "fast": .fast
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "@default"
        case .flex: "flex"
        case .priority: "priority"
        case .fast: "fast"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.ProviderTimeouts {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("@default")].contains(json) { return .`default`(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.ProviderTimeouts.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`default`(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.ProviderTimeouts.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.ProviderTimeouts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var byok: [String: Int64]?

        public init(byok: [String: Int64]? = nil) {
            self.byok = byok
        }
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceRegion: Hashable, Sendable, JSON.Coded {
        public var scope: VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.InferenceRegion.Scope?
        @Named("geoRegion")
        public var geoRegion: String?
        public var providers: [String: Vercel.Providers?]?

        public init(scope: VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.InferenceRegion.Scope? = nil, geoRegion: String? = nil, providers: [String: Vercel.Providers?]? = nil) {
            self.scope = scope
            self.geoRegion = geoRegion
            self.providers = providers
        }
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create {
    public enum Sort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case cost
        case ttft
        case tps
        case price
        case latency
        case throughput
        case other(String)
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create {
    public enum Has: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case implicitCaching
        case reasoning
        case structuredOutput
        case toolUse
        case vision
        case other(String)
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create {
    public enum Caching: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case auto
        case other(String)
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case flex
        case priority
        case fast
        case other(String)
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create {
    public enum ProviderTimeouts: Hashable, Sendable, JSON.Coded {
        indirect case `default`(String)
        indirect case object(VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.ProviderTimeouts.Object)
        case other(JSON)
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Sort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "@default": .`default`
            case "cost": .cost
            case "ttft": .ttft
            case "tps": .tps
            case "price": .price
            case "latency": .latency
            case "throughput": .throughput
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "@default"
        case .cost: "cost"
        case .ttft: "ttft"
        case .tps: "tps"
        case .price: "price"
        case .latency: "latency"
        case .throughput: "throughput"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Has {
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

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Caching {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "@default": .`default`
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "@default"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery.ServiceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "@default": .`default`
            case "flex": .flex
            case "priority": .priority
            case "fast": .fast
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "@default"
        case .flex: "flex"
        case .priority: "priority"
        case .fast: "fast"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery {
    public enum Sort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case cost
        case ttft
        case tps
        case price
        case latency
        case throughput
        case other(String)
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery {
    public enum Has: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case implicitCaching
        case reasoning
        case structuredOutput
        case toolUse
        case vision
        case other(String)
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery {
    public enum Caching: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case auto
        case other(String)
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case flex
        case priority
        case fast
        case other(String)
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Sort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "@default": .`default`
            case "cost": .cost
            case "ttft": .ttft
            case "tps": .tps
            case "price": .price
            case "latency": .latency
            case "throughput": .throughput
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "@default"
        case .cost: "cost"
        case .ttft: "ttft"
        case .tps: "tps"
        case .price: "price"
        case .latency: "latency"
        case .throughput: "throughput"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Has {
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

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Caching {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "@default": .`default`
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "@default"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.ServiceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "@default": .`default`
            case "flex": .flex
            case "priority": .priority
            case "fast": .fast
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "@default"
        case .flex: "flex"
        case .priority: "priority"
        case .fast: "fast"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug {
    public enum Sort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case cost
        case ttft
        case tps
        case price
        case latency
        case throughput
        case other(String)
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug {
    public enum Has: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case implicitCaching
        case reasoning
        case structuredOutput
        case toolUse
        case vision
        case other(String)
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug {
    public enum Caching: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case auto
        case other(String)
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case flex
        case priority
        case fast
        case other(String)
    }
}
