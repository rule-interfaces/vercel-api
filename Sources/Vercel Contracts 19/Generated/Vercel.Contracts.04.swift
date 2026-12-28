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

extension VercelContracts19.V1.Security.PageIntegrity.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ScriptSrcPreview: ScriptSrcPreview.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: VercelContracts19.V1.Security.PageIntegrity.Config.ScriptSrcPreview.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts19.V1.Security.PageIntegrity.Config.ScriptSrcPreview.Reply.Get
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.ScriptSrcPreview: HTTP.Interface {}

extension VercelContracts19.V1.Security.PageIntegrity.Config.ScriptSrcPreview.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/security/page-integrity/config/script-src-preview"
        HTTP.Query.form(VercelContracts19.V1.Security.PageIntegrity.Config.ScriptSrcPreview.Request.GetQuery.self)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.ScriptSrcPreview {
    public enum Request {}
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.ScriptSrcPreview.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        public var mode: VercelContracts19.V1.Security.PageIntegrity.Config.ScriptSrcPreview.Request.GetQuery.Mode?
        @Named("newResourceBlockingPolicy")
        public var newResourceBlockingPolicy: VercelContracts19.V1.Security.PageIntegrity.Config.ScriptSrcPreview.Request.GetQuery.NewResourceBlockingPolicy?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            projectId: String,
            mode: VercelContracts19.V1.Security.PageIntegrity.Config.ScriptSrcPreview.Request.GetQuery.Mode? = nil,
            newResourceBlockingPolicy: VercelContracts19.V1.Security.PageIntegrity.Config.ScriptSrcPreview.Request.GetQuery.NewResourceBlockingPolicy? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.projectId = projectId
            self.mode = mode
            self.newResourceBlockingPolicy = newResourceBlockingPolicy
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.ScriptSrcPreview {
    public enum Reply {}
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.ScriptSrcPreview.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("computedConnectSrc")
        public var computedConnectSrc: String
        @Named("computedConnectSrcPreview")
        public var computedConnectSrcPreview: String
        @Named("computedScriptSrc")
        public var computedScriptSrc: String
        @Named("computedScriptSrcPreview")
        public var computedScriptSrcPreview: String

        public init(computedConnectSrc: String, computedConnectSrcPreview: String, computedScriptSrc: String, computedScriptSrcPreview: String) {
            self.computedConnectSrc = computedConnectSrc
            self.computedConnectSrcPreview = computedConnectSrcPreview
            self.computedScriptSrc = computedScriptSrc
            self.computedScriptSrcPreview = computedScriptSrcPreview
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.ScriptSrcPreview.Request.GetQuery.Mode {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.ScriptSrcPreview.Request.GetQuery.NewResourceBlockingPolicy {
    public var description: String { rawValue }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.ScriptSrcPreview.Request.GetQuery {
    public enum Mode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case reportOnly = "report-only"
        case enforce
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Config.ScriptSrcPreview.Request.GetQuery {
    public enum NewResourceBlockingPolicy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case block
        case allow
    }
}
