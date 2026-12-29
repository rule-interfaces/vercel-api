import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Vercel_Types
public import Vercel_Types_4

extension VercelContracts5.AiGateway.VirtualModelConfigs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func get(_ query: VercelContracts5.AiGateway.VirtualModelConfigs.List.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.AiGatewayVirtualModelConfigList
        }
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.List: HTTP.Interface {}

extension VercelContracts5.AiGateway.VirtualModelConfigs.List.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ai-gateway/virtual-model-configs/list"
        HTTP.Query.form(VercelContracts5.AiGateway.VirtualModelConfigs.List.Request.GetQuery.self)
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.List {
    public enum Request {}
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.List.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("ownerId")
        public var ownerId: String?
        public var limit: Int64?
        public var cursor: String?
        @Named("includeArchived")
        public var includeArchived: VercelContracts5.AiGateway.VirtualModelConfigs.List.Request.GetQuery.IncludeArchived?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            ownerId: String? = nil,
            limit: Int64? = nil,
            cursor: String? = nil,
            includeArchived: VercelContracts5.AiGateway.VirtualModelConfigs.List.Request.GetQuery.IncludeArchived? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.ownerId = ownerId
            self.limit = limit
            self.cursor = cursor
            self.includeArchived = includeArchived
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.List.Request.GetQuery.IncludeArchived {
    public var description: String { rawValue }
}

extension VercelContracts5.AiGateway.VirtualModelConfigs.List.Request.GetQuery {
    public enum IncludeArchived: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}
