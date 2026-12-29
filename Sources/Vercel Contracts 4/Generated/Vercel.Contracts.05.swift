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
public import Vercel_Types_2

extension VercelContracts4.V1.Kms.Issuers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            func create(
                issuerId: String,
                _ query: VercelContracts4.V1.Kms.Issuers.Policies.Request.CreateQuery,
                _ request: VercelContracts4.V1.Kms.Issuers.Policies.Request.Create
            ) async throws(Vercel.Failure) -> Vercel.Policies
            func update(
                issuerId: String,
                kind: String,
                policyKey: String,
                _ query: VercelContracts4.V1.Kms.Issuers.Policies.Request.UpdateQuery,
                _ request: VercelContracts4.V1.Kms.Issuers.Policies.Request.Update
            ) async throws(Vercel.Failure) -> Vercel.Policies
            func delete(issuerId: String, kind: String, policyKey: String, _ query: VercelContracts4.V1.Kms.Issuers.Policies.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts4.V1.Kms.Issuers.Policies: HTTP.Interface {}

extension VercelContracts4.V1.Kms.Issuers.Policies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/kms/issuers"
        \.issuerId
        "policies"
        HTTP.Query.form(VercelContracts4.V1.Kms.Issuers.Policies.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Kms.Issuers.Policies.Request.Create.self)
    }
}

extension VercelContracts4.V1.Kms.Issuers.Policies.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/kms/issuers"
        \.issuerId
        "policies"
        \.kind
        \.policyKey
        HTTP.Query.form(VercelContracts4.V1.Kms.Issuers.Policies.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Kms.Issuers.Policies.Request.Update.self)
    }
}

extension VercelContracts4.V1.Kms.Issuers.Policies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/kms/issuers"
        \.issuerId
        "policies"
        \.kind
        \.policyKey
        HTTP.Query.form(VercelContracts4.V1.Kms.Issuers.Policies.Request.DeleteQuery.self)
    }
}

extension VercelContracts4.V1.Kms.Issuers.Policies {
    public enum Request {}
}

extension VercelContracts4.V1.Kms.Issuers.Policies.Request {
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

extension VercelContracts4.V1.Kms.Issuers.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts4.V1.Kms.Issuers.Policies.Request.Create.Kind
        @Named("projectId")
        public var projectId: String
        public var environments: [String]
        @Named("tokenClaims")
        public var tokenClaims: JSON?

        public init(projectId: String, environments: [String], tokenClaims: JSON? = nil) {
            self.projectId = projectId
            self.environments = environments
            self.tokenClaims = tokenClaims
            self.kind = .projectGrant
        }

        private init(kind: VercelContracts4.V1.Kms.Issuers.Policies.Request.Create.Kind, projectId: String, environments: [String], tokenClaims: JSON?) {
            self.kind = kind
            self.projectId = projectId
            self.environments = environments
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts4.V1.Kms.Issuers.Policies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Kms.Issuers.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var environments: [String]?
        @Named("tokenClaims")
        public var tokenClaims: JSON?

        public init(environments: [String]? = nil, tokenClaims: JSON? = nil) {
            self.environments = environments
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts4.V1.Kms.Issuers.Policies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Kms.Issuers.Policies.Request.Create.Kind {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Kms.Issuers.Policies.Request.Create {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectGrant = "project-grant"
    }
}
