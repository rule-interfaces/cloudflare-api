public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_8
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func get(
                organizationId: String,
                _ query: CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Accounts.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.OrganizationPoliciesAccountsPageResponse
        }
    }
}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Accounts: HTTP.Interface {}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/organizations"
        \.organizationId
        "policies/enforce-twofactor/accounts"
        HTTP.Query.form(CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Accounts.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.OrganizationPoliciesAccountsPageResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.OrganizationPoliciesAccountsPageResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Accounts {
    public enum Request {}
}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Accounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var status: CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Accounts.Request.GetQuery.Status?
        public var search: String?
        public var hasIssue: Bool?
        public var pageSize: Int64?
        public var pageToken: String?

        public init(
            status: CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Accounts.Request.GetQuery.Status? = nil,
            search: String? = nil,
            hasIssue: Bool? = nil,
            pageSize: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.status = status
            self.search = search
            self.hasIssue = hasIssue
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Accounts.Request.GetQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Accounts.Request.GetQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case configured
        case applying
        case excluded
        case removing
        case unknown
    }
}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Exclusions: Exclusions.Interface, Sendable {
        public protocol Interface {
            func get(
                organizationId: String,
                _ query: CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.OrganizationPoliciesExclusionsPageResponse
            func replace(
                organizationId: String,
                excludedAccountId: String,
                _ headers: CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions.Request.ReplaceHeaders
            ) async throws(Cloudflare.Failure) -> Cloudflare.OrganizationPoliciesExclusionWriteResponse
            func delete(
                organizationId: String,
                excludedAccountId: String,
                _ headers: CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions.Request.DeleteHeaders
            ) async throws(Cloudflare.Failure) -> Cloudflare.OrganizationPoliciesExclusionWriteResponse
        }
    }
}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions: HTTP.Interface {}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/organizations"
        \.organizationId
        "policies/enforce-twofactor/exclusions"
        HTTP.Query.form(CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.OrganizationPoliciesExclusionsPageResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.OrganizationPoliciesExclusionsPageResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/organizations"
        \.organizationId
        "policies/enforce-twofactor/exclusions"
        \.excludedAccountId
        HTTP.Header.record(CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions.Request.ReplaceHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.OrganizationPoliciesExclusionWriteResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.OrganizationPoliciesExclusionWriteResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/organizations"
        \.organizationId
        "policies/enforce-twofactor/exclusions"
        \.excludedAccountId
        HTTP.Header.record(CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions.Request.DeleteHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.OrganizationPoliciesExclusionWriteResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.OrganizationPoliciesExclusionWriteResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions {
    public enum Request {}
}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var pageToken: String?

        public init(pageSize: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions.Request {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {
        public var ifPolicyRevision: Int64

        public init(ifPolicyRevision: Int64) {
            self.ifPolicyRevision = ifPolicyRevision
        }
    }
}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions.Request {
    public struct DeleteHeaders: Hashable, HTTP.Header.Record {
        public var ifPolicyRevision: Int64

        public init(ifPolicyRevision: Int64) {
            self.ifPolicyRevision = ifPolicyRevision
        }
    }
}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions.Request.ReplaceHeaders {
    public static var names: [String] { ["If-Policy-Revision"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifPolicyRevision: values.ifPolicyRevision)
    }

    public var values: Values { .init(ifPolicyRevision: ifPolicyRevision) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Policy-Revision")
        public var ifPolicyRevision: Int64

        public init(ifPolicyRevision: Int64) {
            self.ifPolicyRevision = ifPolicyRevision
        }
    }
}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions.Request.DeleteHeaders {
    public static var names: [String] { ["If-Policy-Revision"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifPolicyRevision: values.ifPolicyRevision)
    }

    public var values: Values { .init(ifPolicyRevision: ifPolicyRevision) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Policy-Revision")
        public var ifPolicyRevision: Int64

        public init(ifPolicyRevision: Int64) {
            self.ifPolicyRevision = ifPolicyRevision
        }
    }
}
