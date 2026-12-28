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

extension VercelContracts10.AiGateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VirtualModelConfigs: VirtualModelConfigs.Interface, Sendable {
        public protocol Interface {
            var list: VercelContracts10.AiGateway.VirtualModelConfigs.List { get }
            func get(_ query: VercelContracts10.AiGateway.VirtualModelConfigs.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts10.AiGateway.VirtualModelConfigs.Reply.GetQuery
            func create(
                _ query: VercelContracts10.AiGateway.VirtualModelConfigs.Request.CreateQuery,
                _ request: VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create
            ) async throws(Vercel.Failure) -> Vercel.AiGatewayVirtualModelConfig
            func update(
                _ query: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery2,
                _ request: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery
            ) async throws(Vercel.Failure) -> Vercel.AiGatewayVirtualModelConfig
            func delete(_ query: VercelContracts10.AiGateway.VirtualModelConfigs.Request.DeleteQuery) async throws(Vercel.Failure) -> JSON
            func get(vmcSlug: String, _ query: VercelContracts10.AiGateway.VirtualModelConfigs.Request.GetVmcSlugQuery) async throws(Vercel.Failure) -> Vercel.AiGatewayVirtualModelConfig
            func update(
                vmcSlug: String,
                _ query: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlugQuery,
                _ request: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug
            ) async throws(Vercel.Failure) -> Vercel.AiGatewayVirtualModelConfig
            func delete(vmcSlug: String, _ query: VercelContracts10.AiGateway.VirtualModelConfigs.Request.DeleteVmcSlugQuery) async throws(Vercel.Failure) -> JSON
        }
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs: HTTP.Interface {}

extension VercelContracts10.AiGateway.VirtualModelConfigs.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ai-gateway/virtual-model-configs"
        HTTP.Query.form(VercelContracts10.AiGateway.VirtualModelConfigs.Request.GetQuery.self)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ai-gateway/virtual-model-configs"
        HTTP.Query.form(VercelContracts10.AiGateway.VirtualModelConfigs.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.self)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.UpdateQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "ai-gateway/virtual-model-configs"
        HTTP.Query.form(VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery2.self)
        HTTP.Body.json(VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.self)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.DeleteQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "ai-gateway/virtual-model-configs"
        HTTP.Query.form(VercelContracts10.AiGateway.VirtualModelConfigs.Request.DeleteQuery.self)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.GetVmcSlug: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("ai-gateway/virtual-model-configs/list")
        "ai-gateway/virtual-model-configs"
        \.vmcSlug
        HTTP.Query.form(VercelContracts10.AiGateway.VirtualModelConfigs.Request.GetVmcSlugQuery.self)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.UpdateVmcSlug: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "ai-gateway/virtual-model-configs"
        \.vmcSlug
        HTTP.Query.form(VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlugQuery.self)
        HTTP.Body.json(VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.self)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.DeleteVmcSlug: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "ai-gateway/virtual-model-configs"
        \.vmcSlug
        HTTP.Query.form(VercelContracts10.AiGateway.VirtualModelConfigs.Request.DeleteVmcSlugQuery.self)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs {
    public enum Request {}
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request {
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
        public var models: [VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.Models]?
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
        public var inferenceRegion: VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.InferenceRegion?
        public var sort: VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.Sort?
        public var has: [VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.Has]?
        public var caching: VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.Caching?
        @Named("serviceTier")
        public var serviceTier: VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.ServiceTier?
        @Named("providerTimeouts")
        public var providerTimeouts: VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.ProviderTimeouts?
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
            models: [VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.Models]? = nil,
            providerOrder: [String]? = nil,
            providerOnly: [String]? = nil,
            observabilityTags: [String]? = nil,
            providerOptions: [String: JSON]? = nil,
            byokCredentialIds: [String]? = nil,
            inferenceRegion: VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.InferenceRegion? = nil,
            sort: VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.Sort? = nil,
            has: [VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.Has]? = nil,
            caching: VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.Caching? = nil,
            serviceTier: VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.ServiceTier? = nil,
            providerTimeouts: VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.ProviderTimeouts? = nil,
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request {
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
        public var models: [VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Models]?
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
        public var inferenceRegion: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.InferenceRegion?
        public var sort: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Sort?
        public var has: [VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Has]?
        public var caching: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Caching?
        @Named("serviceTier")
        public var serviceTier: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.ServiceTier?
        @Named("providerTimeouts")
        public var providerTimeouts: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.ProviderTimeouts?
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
            models: [VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Models]? = nil,
            providerOrder: [String]? = nil,
            providerOnly: [String]? = nil,
            observabilityTags: [String]? = nil,
            deleted: Bool? = nil,
            providerOptions: [String: JSON]? = nil,
            byokCredentialIds: [String]? = nil,
            inferenceRegion: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.InferenceRegion? = nil,
            sort: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Sort? = nil,
            has: [VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Has]? = nil,
            caching: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Caching? = nil,
            serviceTier: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.ServiceTier? = nil,
            providerTimeouts: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.ProviderTimeouts? = nil,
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateVmcSlug: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var description: String?
        public var status: String?
        @Named("modelSlug")
        public var modelSlug: String?
        public var models: [VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Models]?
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
        public var inferenceRegion: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.InferenceRegion?
        public var sort: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Sort?
        public var has: [VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Has]?
        public var caching: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Caching?
        @Named("serviceTier")
        public var serviceTier: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.ServiceTier?
        @Named("providerTimeouts")
        public var providerTimeouts: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.ProviderTimeouts?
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
            models: [VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Models]? = nil,
            providerOrder: [String]? = nil,
            providerOnly: [String]? = nil,
            observabilityTags: [String]? = nil,
            deleted: Bool? = nil,
            providerOptions: [String: JSON]? = nil,
            byokCredentialIds: [String]? = nil,
            inferenceRegion: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.InferenceRegion? = nil,
            sort: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Sort? = nil,
            has: [VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Has]? = nil,
            caching: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Caching? = nil,
            serviceTier: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.ServiceTier? = nil,
            providerTimeouts: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.ProviderTimeouts? = nil,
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs {
    public enum Reply {}
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Reply {
    public enum GetQuery: Hashable, Sendable, JSON.Coded {
        indirect case aiGatewayVirtualModelConfig(Vercel.AiGatewayVirtualModelConfig)
        indirect case aiGatewayVirtualModelConfigList(Vercel.AiGatewayVirtualModelConfigList)
        case other(JSON)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Reply.GetQuery {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.Models.Object.When {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AtLeast: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var conditions: [JSON]

        public init(count: Int64, conditions: [JSON]) {
            self.count = count
            self.conditions = conditions
        }
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.Models.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct When: Hashable, Sendable, JSON.Coded {
        public var question: String?
        @Named("confidenceBelow")
        public var confidenceBelow: Double?
        @Named("probabilityBetween")
        public var probabilityBetween: [Double]?
        public var any: [JSON]?
        public var all: [JSON]?
        @Named("atLeast")
        public var atLeast: VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.Models.Object.When.AtLeast?

        public init(
            question: String? = nil,
            confidenceBelow: Double? = nil,
            probabilityBetween: [Double]? = nil,
            any: [JSON]? = nil,
            all: [JSON]? = nil,
            atLeast: VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.Models.Object.When.AtLeast? = nil
        ) {
            self.question = question
            self.confidenceBelow = confidenceBelow
            self.probabilityBetween = probabilityBetween
            self.any = any
            self.all = all
            self.atLeast = atLeast
        }
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.Models {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["model", "when"]) { return .object(try VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.Models.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.Models.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.Models {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var when: VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.Models.Object.When

        public init(model: String, when: VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.Models.Object.When) {
            self.model = model
            self.when = when
        }
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.InferenceRegion.Scope {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.InferenceRegion.Providers.Scope {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.InferenceRegion.Providers {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case zone
        case global
        case other(String)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.InferenceRegion {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case zone
        case global
        case other(String)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.InferenceRegion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Providers: Hashable, Sendable, JSON.Coded {
        public var scope: VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.InferenceRegion.Providers.Scope?
        @Named("geoRegion")
        public var geoRegion: String?

        public init(scope: VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.InferenceRegion.Providers.Scope? = nil, geoRegion: String? = nil) {
            self.scope = scope
            self.geoRegion = geoRegion
        }
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.Sort {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.Has {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.Caching {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.ServiceTier {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.ProviderTimeouts {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("@default")].contains(json) { return .`default`(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.ProviderTimeouts.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`default`(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.ProviderTimeouts.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.ProviderTimeouts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var byok: [String: Int64]?

        public init(byok: [String: Int64]? = nil) {
            self.byok = byok
        }
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create {
    public enum Models: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.Models.Object)
        case other(JSON)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceRegion: Hashable, Sendable, JSON.Coded {
        public var scope: VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.InferenceRegion.Scope?
        @Named("geoRegion")
        public var geoRegion: String?
        public var providers: [String: VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.InferenceRegion.Providers]?

        public init(
            scope: VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.InferenceRegion.Scope? = nil,
            geoRegion: String? = nil,
            providers: [String: VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.InferenceRegion.Providers]? = nil
        ) {
            self.scope = scope
            self.geoRegion = geoRegion
            self.providers = providers
        }
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create {
    public enum Has: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case implicitCaching
        case reasoning
        case structuredOutput
        case toolUse
        case vision
        case other(String)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create {
    public enum Caching: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case auto
        case other(String)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case flex
        case priority
        case fast
        case other(String)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create {
    public enum ProviderTimeouts: Hashable, Sendable, JSON.Coded {
        indirect case `default`(String)
        indirect case object(VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create.ProviderTimeouts.Object)
        case other(JSON)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Models.Object.When {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AtLeast: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var conditions: [JSON]

        public init(count: Int64, conditions: [JSON]) {
            self.count = count
            self.conditions = conditions
        }
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Models.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct When: Hashable, Sendable, JSON.Coded {
        public var question: String?
        @Named("confidenceBelow")
        public var confidenceBelow: Double?
        @Named("probabilityBetween")
        public var probabilityBetween: [Double]?
        public var any: [JSON]?
        public var all: [JSON]?
        @Named("atLeast")
        public var atLeast: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Models.Object.When.AtLeast?

        public init(
            question: String? = nil,
            confidenceBelow: Double? = nil,
            probabilityBetween: [Double]? = nil,
            any: [JSON]? = nil,
            all: [JSON]? = nil,
            atLeast: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Models.Object.When.AtLeast? = nil
        ) {
            self.question = question
            self.confidenceBelow = confidenceBelow
            self.probabilityBetween = probabilityBetween
            self.any = any
            self.all = all
            self.atLeast = atLeast
        }
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Models {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["model", "when"]) {
                    return .object(try VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Models.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Models.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Models {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var when: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Models.Object.When

        public init(model: String, when: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Models.Object.When) {
            self.model = model
            self.when = when
        }
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.InferenceRegion.Scope {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.InferenceRegion.Providers.Scope {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.InferenceRegion.Providers {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case zone
        case global
        case other(String)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.InferenceRegion {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case zone
        case global
        case other(String)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.InferenceRegion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Providers: Hashable, Sendable, JSON.Coded {
        public var scope: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.InferenceRegion.Providers.Scope?
        @Named("geoRegion")
        public var geoRegion: String?

        public init(scope: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.InferenceRegion.Providers.Scope? = nil, geoRegion: String? = nil) {
            self.scope = scope
            self.geoRegion = geoRegion
        }
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Sort {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Has {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Caching {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.ServiceTier {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.ProviderTimeouts {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("@default")].contains(json) { return .`default`(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.ProviderTimeouts.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`default`(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.ProviderTimeouts.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.ProviderTimeouts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var byok: [String: Int64]?

        public init(byok: [String: Int64]? = nil) {
            self.byok = byok
        }
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery {
    public enum Models: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Models.Object)
        case other(JSON)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceRegion: Hashable, Sendable, JSON.Coded {
        public var scope: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.InferenceRegion.Scope?
        @Named("geoRegion")
        public var geoRegion: String?
        public var providers: [String: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.InferenceRegion.Providers]?

        public init(
            scope: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.InferenceRegion.Scope? = nil,
            geoRegion: String? = nil,
            providers: [String: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.InferenceRegion.Providers]? = nil
        ) {
            self.scope = scope
            self.geoRegion = geoRegion
            self.providers = providers
        }
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery {
    public enum Has: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case implicitCaching
        case reasoning
        case structuredOutput
        case toolUse
        case vision
        case other(String)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery {
    public enum Caching: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case auto
        case other(String)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case flex
        case priority
        case fast
        case other(String)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery {
    public enum ProviderTimeouts: Hashable, Sendable, JSON.Coded {
        indirect case `default`(String)
        indirect case object(VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery.ProviderTimeouts.Object)
        case other(JSON)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Models.Object.When {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AtLeast: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var conditions: [JSON]

        public init(count: Int64, conditions: [JSON]) {
            self.count = count
            self.conditions = conditions
        }
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Models.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct When: Hashable, Sendable, JSON.Coded {
        public var question: String?
        @Named("confidenceBelow")
        public var confidenceBelow: Double?
        @Named("probabilityBetween")
        public var probabilityBetween: [Double]?
        public var any: [JSON]?
        public var all: [JSON]?
        @Named("atLeast")
        public var atLeast: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Models.Object.When.AtLeast?

        public init(
            question: String? = nil,
            confidenceBelow: Double? = nil,
            probabilityBetween: [Double]? = nil,
            any: [JSON]? = nil,
            all: [JSON]? = nil,
            atLeast: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Models.Object.When.AtLeast? = nil
        ) {
            self.question = question
            self.confidenceBelow = confidenceBelow
            self.probabilityBetween = probabilityBetween
            self.any = any
            self.all = all
            self.atLeast = atLeast
        }
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Models {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["model", "when"]) {
                    return .object(try VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Models.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Models.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Models {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var when: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Models.Object.When

        public init(model: String, when: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Models.Object.When) {
            self.model = model
            self.when = when
        }
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.InferenceRegion.Scope {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.InferenceRegion.Providers.Scope {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.InferenceRegion.Providers {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case zone
        case global
        case other(String)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.InferenceRegion {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case zone
        case global
        case other(String)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.InferenceRegion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Providers: Hashable, Sendable, JSON.Coded {
        public var scope: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.InferenceRegion.Providers.Scope?
        @Named("geoRegion")
        public var geoRegion: String?

        public init(scope: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.InferenceRegion.Providers.Scope? = nil, geoRegion: String? = nil) {
            self.scope = scope
            self.geoRegion = geoRegion
        }
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Sort {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Has {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Caching {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.ServiceTier {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.ProviderTimeouts {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("@default")].contains(json) { return .`default`(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.ProviderTimeouts.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`default`(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.ProviderTimeouts.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.ProviderTimeouts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var byok: [String: Int64]?

        public init(byok: [String: Int64]? = nil) {
            self.byok = byok
        }
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug {
    public enum Models: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Models.Object)
        case other(JSON)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceRegion: Hashable, Sendable, JSON.Coded {
        public var scope: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.InferenceRegion.Scope?
        @Named("geoRegion")
        public var geoRegion: String?
        public var providers: [String: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.InferenceRegion.Providers]?

        public init(
            scope: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.InferenceRegion.Scope? = nil,
            geoRegion: String? = nil,
            providers: [String: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.InferenceRegion.Providers]? = nil
        ) {
            self.scope = scope
            self.geoRegion = geoRegion
            self.providers = providers
        }
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug {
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

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug {
    public enum Has: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case implicitCaching
        case reasoning
        case structuredOutput
        case toolUse
        case vision
        case other(String)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug {
    public enum Caching: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case auto
        case other(String)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case flex
        case priority
        case fast
        case other(String)
    }
}

extension VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug {
    public enum ProviderTimeouts: Hashable, Sendable, JSON.Coded {
        indirect case `default`(String)
        indirect case object(VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.ProviderTimeouts.Object)
        case other(JSON)
    }
}
