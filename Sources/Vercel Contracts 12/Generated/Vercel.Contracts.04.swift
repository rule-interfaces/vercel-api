public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Vercel_Types

extension VercelContracts12.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TransferRequest: TransferRequest.Interface, Sendable {
        public protocol Interface {
            func replace(
                code: String,
                _ query: VercelContracts12.Projects.TransferRequest.Request.ReplaceQuery,
                _ request: VercelContracts12.Projects.TransferRequest.Request.Replace
            ) async throws(Vercel.Failure) -> VercelContracts12.Projects.TransferRequest.Reply.Replace
        }
    }
}

extension VercelContracts12.Projects.TransferRequest: HTTP.Interface {}

extension VercelContracts12.Projects.TransferRequest.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "projects/transfer-request"
        \.code
        HTTP.Query.form(VercelContracts12.Projects.TransferRequest.Request.ReplaceQuery.self)
        HTTP.Body.json(VercelContracts12.Projects.TransferRequest.Request.Replace.self)
    }
}

extension VercelContracts12.Projects.TransferRequest {
    public enum Request {}
}

extension VercelContracts12.Projects.TransferRequest.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts12.Projects.TransferRequest.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("newProjectName")
        public var newProjectName: String?
        @Named("paidFeatures")
        public var paidFeatures: VercelContracts12.Projects.TransferRequest.Request.Replace.PaidFeatures?
        @Named("acceptedPolicies")
        public var acceptedPolicies: [String: VercelContracts12.Projects.TransferRequest.Request.Replace.AcceptedPolicies]?

        public init(
            newProjectName: String? = nil,
            paidFeatures: VercelContracts12.Projects.TransferRequest.Request.Replace.PaidFeatures? = nil,
            acceptedPolicies: [String: VercelContracts12.Projects.TransferRequest.Request.Replace.AcceptedPolicies]? = nil
        ) {
            self.newProjectName = newProjectName
            self.paidFeatures = paidFeatures
            self.acceptedPolicies = acceptedPolicies
        }
    }
}

extension VercelContracts12.Projects.TransferRequest {
    public enum Reply {}
}

extension VercelContracts12.Projects.TransferRequest.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("partnerCalls")
        public var partnerCalls: [VercelContracts12.Projects.TransferRequest.Reply.Replace.PartnerCalls]
        @Named("projectName")
        public var projectName: String
        @Named("resourceTransferErrors")
        public var resourceTransferErrors: [JSON]
        @Named("transferredStoreIds")
        public var transferredStoreIds: [String]

        public init(partnerCalls: [VercelContracts12.Projects.TransferRequest.Reply.Replace.PartnerCalls], projectName: String, resourceTransferErrors: [JSON], transferredStoreIds: [String]) {
            self.partnerCalls = partnerCalls
            self.projectName = projectName
            self.resourceTransferErrors = resourceTransferErrors
            self.transferredStoreIds = transferredStoreIds
        }
    }
}

extension VercelContracts12.Projects.TransferRequest.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaidFeatures: Hashable, Sendable, JSON.Coded {
        @Named("concurrentBuilds")
        public var concurrentBuilds: Int64?
        @Named("passwordProtection")
        public var passwordProtection: Bool?
        @Named("previewDeploymentSuffix")
        public var previewDeploymentSuffix: Bool?

        public init(concurrentBuilds: Int64? = nil, passwordProtection: Bool? = nil, previewDeploymentSuffix: Bool? = nil) {
            self.concurrentBuilds = concurrentBuilds
            self.passwordProtection = passwordProtection
            self.previewDeploymentSuffix = previewDeploymentSuffix
        }
    }
}

extension VercelContracts12.Projects.TransferRequest.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AcceptedPolicies: Hashable, Sendable, JSON.Coded {
        public var eula: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var privacy: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Rest
        public var additional: [String: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]

        public init(eula: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, privacy: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, additional: [String: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>] = [:]) {
            self.eula = eula
            self.privacy = privacy
            self.additional = additional
        }
    }
}

extension VercelContracts12.Projects.TransferRequest.Reply.Replace.PartnerCalls.Result.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "errored": .errored
            case "fulfilled": .fulfilled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .errored: "errored"
        case .fulfilled: "fulfilled"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.Projects.TransferRequest.Reply.Replace.PartnerCalls.Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case errored
        case fulfilled
        case other(String)
    }
}

extension VercelContracts12.Projects.TransferRequest.Reply.Replace.PartnerCalls {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var status: VercelContracts12.Projects.TransferRequest.Reply.Replace.PartnerCalls.Result.Status
        public var code: String?
        public var error: JSON?

        public init(status: VercelContracts12.Projects.TransferRequest.Reply.Replace.PartnerCalls.Result.Status, code: String? = nil, error: JSON? = nil) {
            self.status = status
            self.code = code
            self.error = error
        }
    }
}

extension VercelContracts12.Projects.TransferRequest.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartnerCalls: Hashable, Sendable, JSON.Coded {
        @Named("installationId")
        public var installationId: String
        @Named("resourceIds")
        public var resourceIds: [String]
        public var result: VercelContracts12.Projects.TransferRequest.Reply.Replace.PartnerCalls.Result

        public init(installationId: String, resourceIds: [String], result: VercelContracts12.Projects.TransferRequest.Reply.Replace.PartnerCalls.Result) {
            self.installationId = installationId
            self.resourceIds = resourceIds
            self.result = result
        }
    }
}
