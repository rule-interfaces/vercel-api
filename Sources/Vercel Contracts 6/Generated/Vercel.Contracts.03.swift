import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON
public import Vercel_Types
public import Vercel_Types_2

extension VercelContracts6.V1.GlobalConfig {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Item: Item.Interface, Sendable {
        public protocol Interface {
            func get(
                edgeConfigId: String,
                edgeConfigItemKey: String,
                _ query: VercelContracts6.V1.GlobalConfig.Item.Request.GetQuery
            ) async throws(Vercel.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Vercel.GlobalConfigItem?>
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Item: HTTP.Interface {}

extension VercelContracts6.V1.GlobalConfig.Item.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/global-config"
        \.edgeConfigId
        "item"
        \.edgeConfigItemKey
        HTTP.Query.form(VercelContracts6.V1.GlobalConfig.Item.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<Vercel.GlobalConfigItem.Codec>>>, Vercel.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(Vercel.GlobalConfigItem.coder))), or: Vercel.Failure.refusal)
    }
}

extension VercelContracts6.V1.GlobalConfig.Item {
    public enum Request {}
}

extension VercelContracts6.V1.GlobalConfig.Item.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}
