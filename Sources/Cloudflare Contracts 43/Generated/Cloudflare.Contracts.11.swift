public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_3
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
public import JSON
public import JSON_Macros

extension CloudflareContracts43.Organizations.Policies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EnforceTwofactor: EnforceTwofactor.Interface, Sendable {
        public protocol Interface {
            var accounts: CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Accounts { get }
            var exclusions: CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions { get }
            func get(organizationId: String) async throws(Cloudflare.Failure) -> Cloudflare.OrganizationPoliciesPolicyDetailResponse
            func replace(
                organizationId: String,
                _ headers: CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Request.ReplaceHeaders,
                _ request: CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Request.ReplaceBody
            ) async throws(Cloudflare.Failure) -> Cloudflare.OrganizationPoliciesPolicyUpdateResponse
        }
    }
}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor: HTTP.Interface {}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/organizations"
        \.organizationId
        "policies/enforce-twofactor"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.OrganizationPoliciesPolicyDetailResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.OrganizationPoliciesPolicyDetailResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/organizations"
        \.organizationId
        "policies/enforce-twofactor"
        HTTP.Header.record(CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Request.ReplaceHeaders.self)
        HTTP.Body.json(CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Request.ReplaceBody.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.OrganizationPoliciesPolicyUpdateResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.OrganizationPoliciesPolicyUpdateResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor {
    public enum Request {}
}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Request {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {
        public var ifPolicyRevision: Int64

        public init(ifPolicyRevision: Int64) {
            self.ifPolicyRevision = ifPolicyRevision
        }
    }
}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Request {
    public enum ReplaceBody: Hashable, Sendable, JSON.Coded {
        indirect case organizationPoliciesEnableEnforceTwoFactorRequest(Cloudflare.OrganizationPoliciesEnableEnforceTwoFactorRequest)
        indirect case organizationPoliciesDisablePolicyRequest(Cloudflare.OrganizationPoliciesDisablePolicyRequest)
        case other(JSON)
    }
}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Request.ReplaceHeaders {
    public static var names: [String] { ["If-Policy-Revision"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifPolicyRevision: values.ifPolicyRevision)
    }

    public var values: Values { .init(ifPolicyRevision: ifPolicyRevision) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Policy-Revision")
        public var ifPolicyRevision: Int64

        public init(ifPolicyRevision: Int64) {
            self.ifPolicyRevision = ifPolicyRevision
        }
    }
}

extension CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Request.ReplaceBody {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["enabled"] == .bool(true) {
                    return .organizationPoliciesEnableEnforceTwoFactorRequest(try Cloudflare.OrganizationPoliciesEnableEnforceTwoFactorRequest.coder.parse(json: json))
                }
                if json.isObject && json["enabled"] == .bool(false) {
                    return .organizationPoliciesDisablePolicyRequest(try Cloudflare.OrganizationPoliciesDisablePolicyRequest.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .organizationPoliciesEnableEnforceTwoFactorRequest(let value): try Cloudflare.OrganizationPoliciesEnableEnforceTwoFactorRequest.coder.json(value)
                case .organizationPoliciesDisablePolicyRequest(let value): try Cloudflare.OrganizationPoliciesDisablePolicyRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts43.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            var defaultDeny: CloudflareContracts43.Organizations.Policies.DefaultDeny { get }
            var enforceTwofactor: CloudflareContracts43.Organizations.Policies.EnforceTwofactor { get }
            func get(organizationId: String) async throws(Cloudflare.Failure) -> Cloudflare.OrganizationPoliciesPolicyCollectionResponse
        }
    }
}

extension CloudflareContracts43.Organizations.Policies: HTTP.Interface {}

extension CloudflareContracts43.Organizations.Policies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/organizations"
        \.organizationId
        "policies"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.OrganizationPoliciesPolicyCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.OrganizationPoliciesPolicyCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Profile: Profile.Interface, Sendable {
        public protocol Interface {
            func get(organizationId: String) async throws(Cloudflare.Failure) -> Cloudflare.OrganizationsProfileResponse
            func replace(organizationId: String, _ request: CloudflareContracts43.Organizations.Profile.Request.Replace) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts43.Organizations.Profile: HTTP.Interface {}

extension CloudflareContracts43.Organizations.Profile.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/organizations"
        \.organizationId
        "profile"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.OrganizationsProfileResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.OrganizationsProfileResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Organizations.Profile.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/organizations"
        \.organizationId
        "profile"
        HTTP.Body.json(CloudflareContracts43.Organizations.Profile.Request.Replace.self)
    }
}

extension CloudflareContracts43.Organizations.Profile {
    public enum Request {}
}

extension CloudflareContracts43.Organizations.Profile.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var businessAddress: String?
        public var businessEmail: String?
        public var businessName: String?
        public var businessPhone: String?
        public var externalMetadata: String?

        public init(businessAddress: String? = nil, businessEmail: String? = nil, businessName: String? = nil, businessPhone: String? = nil, externalMetadata: String? = nil) {
            self.businessAddress = businessAddress
            self.businessEmail = businessEmail
            self.businessName = businessName
            self.businessPhone = businessPhone
            self.externalMetadata = externalMetadata
        }
    }
}

extension CloudflareContracts43.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Shares: Shares.Interface, Sendable {
        public protocol Interface {
            func list(
                organizationId: String,
                _ query: CloudflareContracts43.Organizations.Shares.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareResponseCollection
        }
    }
}

extension CloudflareContracts43.Organizations.Shares: HTTP.Interface {}

extension CloudflareContracts43.Organizations.Shares.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/organizations"
        \.organizationId
        "shares"
        HTTP.Query.form(CloudflareContracts43.Organizations.Shares.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ResourceSharingShareResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ResourceSharingShareResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Organizations.Shares {
    public enum Request {}
}

extension CloudflareContracts43.Organizations.Shares.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: CloudflareContracts43.Organizations.Shares.Request.ListQuery.Status?
        public var order: CloudflareContracts43.Organizations.Shares.Request.ListQuery.Order?
        public var direction: CloudflareContracts43.Organizations.Shares.Request.ListQuery.Direction?
        public var page: Int64?
        public var perPage: Int64?

        public init(
            status: CloudflareContracts43.Organizations.Shares.Request.ListQuery.Status? = nil,
            order: CloudflareContracts43.Organizations.Shares.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts43.Organizations.Shares.Request.ListQuery.Direction? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil
        ) {
            self.status = status
            self.order = order
            self.direction = direction
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts43.Organizations.Shares.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts43.Organizations.Shares.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts43.Organizations.Shares.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts43.Organizations.Shares.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case deleting
        case deleted
    }
}

extension CloudflareContracts43.Organizations.Shares.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case created
    }
}

extension CloudflareContracts43.Organizations.Shares.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
