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

extension VercelContracts19.V1.Security.PageIntegrity.Inventory {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clear: Clear.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts19.V1.Security.PageIntegrity.Inventory.Clear.Request.CreateQuery
            ) async throws(Vercel.Failure) -> VercelContracts19.V1.Security.PageIntegrity.Inventory.Clear.Reply.Create
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory.Clear: HTTP.Interface {}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory.Clear.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/security/page-integrity/inventory/clear"
        HTTP.Query.form(VercelContracts19.V1.Security.PageIntegrity.Inventory.Clear.Request.CreateQuery.self)
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory.Clear {
    public enum Request {}
}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory.Clear.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory.Clear {
    public enum Reply {}
}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory.Clear.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cleared: VercelContracts19.V1.Security.PageIntegrity.Inventory.Clear.Reply.Create.Cleared
        public var deleted: VercelContracts19.V1.Security.PageIntegrity.Inventory.Clear.Reply.Create.Deleted
        @Named("deletedCount")
        public var deletedCount: Double

        public init(
            cleared: VercelContracts19.V1.Security.PageIntegrity.Inventory.Clear.Reply.Create.Cleared,
            deleted: VercelContracts19.V1.Security.PageIntegrity.Inventory.Clear.Reply.Create.Deleted,
            deletedCount: Double
        ) {
            self.cleared = cleared
            self.deleted = deleted
            self.deletedCount = deletedCount
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory.Clear.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cleared: Hashable, Sendable, JSON.Coded {
        @Named("connectSrcNormalizationRules")
        public var connectSrcNormalizationRules: Bool

        public init(connectSrcNormalizationRules: Bool) {
            self.connectSrcNormalizationRules = connectSrcNormalizationRules
        }
    }
}

extension VercelContracts19.V1.Security.PageIntegrity.Inventory.Clear.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deleted: Hashable, Sendable, JSON.Coded {
        @Named("connectSrc")
        public var connectSrc: Double
        @Named("connectSrcOrigin")
        public var connectSrcOrigin: Double
        @Named("connectSrcUserNormalizationRules")
        public var connectSrcUserNormalizationRules: Double
        public var header: Double
        public var script: Double

        public init(connectSrc: Double, connectSrcOrigin: Double, connectSrcUserNormalizationRules: Double, header: Double, script: Double) {
            self.connectSrc = connectSrc
            self.connectSrcOrigin = connectSrcOrigin
            self.connectSrcUserNormalizationRules = connectSrcUserNormalizationRules
            self.header = header
            self.script = script
        }
    }
}
