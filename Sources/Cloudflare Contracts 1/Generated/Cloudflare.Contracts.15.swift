public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_14
public import Cloudflare_Types_6
public import Cloudflare_Types_9
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts1.Accounts.Access.Policies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                policyId: String,
                _ query: CloudflareContracts1.Accounts.Access.Policies.Usage.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessUsageResponse
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Policies.Usage: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.Policies.Usage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/policies"
        \.policyId
        "usage"
        HTTP.Query.form(CloudflareContracts1.Accounts.Access.Policies.Usage.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessUsageResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessUsageResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Policies.Usage {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.Policies.Usage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts1.Accounts.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            var usage: CloudflareContracts1.Accounts.Access.Policies.Usage { get }
            func list(accountId: String, _ query: CloudflareContracts1.Accounts.Access.Policies.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection9
            func create(accountId: String, _ request: CloudflareContracts1.Accounts.Access.Policies.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse11
            func get(accountId: String, policyId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse11
            func replace(
                accountId: String,
                policyId: String,
                _ request: CloudflareContracts1.Accounts.Access.Policies.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse11
            func delete(accountId: String, policyId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse4
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Policies: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.Policies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/policies"
        HTTP.Query.form(CloudflareContracts1.Accounts.Access.Policies.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollection9.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollection9.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Policies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "access/policies"
        HTTP.Body.json(CloudflareContracts1.Accounts.Access.Policies.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse11.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse11.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Policies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/policies"
        \.policyId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse11.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse11.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Policies.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "access/policies"
        \.policyId
        HTTP.Body.json(CloudflareContracts1.Accounts.Access.Policies.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse11.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse11.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Policies.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "access/policies"
        \.policyId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessIdResponse4.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessIdResponse4.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Policies {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.Policies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var decision: CloudflareContracts1.Accounts.Access.Policies.Request.Create.Decision
        public var include: [Cloudflare.AccessRule]
        public var name: String
        public var approvalGroups: [Cloudflare.AccessApprovalGroup]?
        public var approvalRequired: Bool?
        public var connectionRules: Cloudflare.AccessConnectionRules?
        public var isolationRequired: Bool?
        public var mfaConfig: Cloudflare.AccessMfaConfig?
        public var purposeJustificationPrompt: String?
        public var purposeJustificationRequired: Bool?
        public var sessionDuration: String?
        public var exclude: [Cloudflare.AccessRule]?
        public var policyResolutionAccountId: String?
        public var require: [Cloudflare.AccessRule]?

        public init(
            decision: CloudflareContracts1.Accounts.Access.Policies.Request.Create.Decision,
            include: [Cloudflare.AccessRule],
            name: String,
            approvalGroups: [Cloudflare.AccessApprovalGroup]? = nil,
            approvalRequired: Bool? = nil,
            connectionRules: Cloudflare.AccessConnectionRules? = nil,
            isolationRequired: Bool? = nil,
            mfaConfig: Cloudflare.AccessMfaConfig? = nil,
            purposeJustificationPrompt: String? = nil,
            purposeJustificationRequired: Bool? = nil,
            sessionDuration: String? = nil,
            exclude: [Cloudflare.AccessRule]? = nil,
            policyResolutionAccountId: String? = nil,
            require: [Cloudflare.AccessRule]? = nil
        ) {
            self.decision = decision
            self.include = include
            self.name = name
            self.approvalGroups = approvalGroups
            self.approvalRequired = approvalRequired
            self.connectionRules = connectionRules
            self.isolationRequired = isolationRequired
            self.mfaConfig = mfaConfig
            self.purposeJustificationPrompt = purposeJustificationPrompt
            self.purposeJustificationRequired = purposeJustificationRequired
            self.sessionDuration = sessionDuration
            self.exclude = exclude
            self.policyResolutionAccountId = policyResolutionAccountId
            self.require = require
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var decision: CloudflareContracts1.Accounts.Access.Policies.Request.Replace.Decision
        public var include: [Cloudflare.AccessRule]
        public var name: String
        public var approvalGroups: [Cloudflare.AccessApprovalGroup]?
        public var approvalRequired: Bool?
        public var connectionRules: Cloudflare.AccessConnectionRules?
        public var isolationRequired: Bool?
        public var mfaConfig: Cloudflare.AccessMfaConfig?
        public var purposeJustificationPrompt: String?
        public var purposeJustificationRequired: Bool?
        public var sessionDuration: String?
        public var exclude: [Cloudflare.AccessRule]?
        public var policyResolutionAccountId: String?
        public var require: [Cloudflare.AccessRule]?

        public init(
            decision: CloudflareContracts1.Accounts.Access.Policies.Request.Replace.Decision,
            include: [Cloudflare.AccessRule],
            name: String,
            approvalGroups: [Cloudflare.AccessApprovalGroup]? = nil,
            approvalRequired: Bool? = nil,
            connectionRules: Cloudflare.AccessConnectionRules? = nil,
            isolationRequired: Bool? = nil,
            mfaConfig: Cloudflare.AccessMfaConfig? = nil,
            purposeJustificationPrompt: String? = nil,
            purposeJustificationRequired: Bool? = nil,
            sessionDuration: String? = nil,
            exclude: [Cloudflare.AccessRule]? = nil,
            policyResolutionAccountId: String? = nil,
            require: [Cloudflare.AccessRule]? = nil
        ) {
            self.decision = decision
            self.include = include
            self.name = name
            self.approvalGroups = approvalGroups
            self.approvalRequired = approvalRequired
            self.connectionRules = connectionRules
            self.isolationRequired = isolationRequired
            self.mfaConfig = mfaConfig
            self.purposeJustificationPrompt = purposeJustificationPrompt
            self.purposeJustificationRequired = purposeJustificationRequired
            self.sessionDuration = sessionDuration
            self.exclude = exclude
            self.policyResolutionAccountId = policyResolutionAccountId
            self.require = require
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Policies.Request.Create.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            case "non_identity": .nonIdentity
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .nonIdentity: "non_identity"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Policies.Request.Create {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case nonIdentity
        case bypass
        case other(String)
    }
}

extension CloudflareContracts1.Accounts.Access.Policies.Request.Replace.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            case "non_identity": .nonIdentity
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .nonIdentity: "non_identity"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Policies.Request.Replace {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case nonIdentity
        case bypass
        case other(String)
    }
}
