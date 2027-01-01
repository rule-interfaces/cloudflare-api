public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts44.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tenants: Tenants.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Cloudflare.Failure) -> CloudflareContracts44.User.Tenants.Reply.List
        }
    }
}

extension CloudflareContracts44.User.Tenants: HTTP.Interface {}

extension CloudflareContracts44.User.Tenants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/user/tenants"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts44.User.Tenants.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts44.User.Tenants.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.Tenants {
    public enum Reply {}
}

extension CloudflareContracts44.User.Tenants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.OrganizationsV4Message]
        public let success: CloudflareContracts44.User.Tenants.Reply.List.Success
        public var result: [Cloudflare.OrganizationsLegacyTenant]

        public init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], result: [Cloudflare.OrganizationsLegacyTenant]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], success: CloudflareContracts44.User.Tenants.Reply.List.Success, result: [Cloudflare.OrganizationsLegacyTenant]) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts44.User.Tenants.Reply.List.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts44.User.Tenants.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts44.User.Tokens {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PermissionGroups: PermissionGroups.Interface, Sendable {
        public protocol Interface {
            func list(_ query: CloudflareContracts44.User.Tokens.PermissionGroups.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.IamPermissionsGroupResponseCollection
        }
    }
}

extension CloudflareContracts44.User.Tokens.PermissionGroups: HTTP.Interface {}

extension CloudflareContracts44.User.Tokens.PermissionGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/user/tokens/permission_groups"
        HTTP.Query.form(CloudflareContracts44.User.Tokens.PermissionGroups.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamPermissionsGroupResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamPermissionsGroupResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.Tokens.PermissionGroups {
    public enum Request {}
}

extension CloudflareContracts44.User.Tokens.PermissionGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var scope: String?

        public init(name: String? = nil, scope: String? = nil) {
            self.name = name
            self.scope = scope
        }
    }
}

extension CloudflareContracts44.User.Tokens {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verify: Verify.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Cloudflare.Failure) -> Cloudflare.IamTokenVerifyResponseSingleSegment
        }
    }
}

extension CloudflareContracts44.User.Tokens.Verify: HTTP.Interface {}

extension CloudflareContracts44.User.Tokens.Verify.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/user/tokens/verify"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamTokenVerifyResponseSingleSegment.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamTokenVerifyResponseSingleSegment.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.Tokens {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Value: Value.Interface, Sendable {
        public protocol Interface {
            func replace(tokenId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamResponseSingleValue
        }
    }
}

extension CloudflareContracts44.User.Tokens.Value: HTTP.Interface {}

extension CloudflareContracts44.User.Tokens.Value.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/user/tokens"
        \.tokenId
        "value"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamResponseSingleValue.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamResponseSingleValue.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            var permissionGroups: CloudflareContracts44.User.Tokens.PermissionGroups { get }
            var verify: CloudflareContracts44.User.Tokens.Verify { get }
            var value: CloudflareContracts44.User.Tokens.Value { get }
            func list(_ query: CloudflareContracts44.User.Tokens.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.IamCollectionTokensResponse
            func create(_ request: CloudflareContracts44.User.Tokens.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleTokenCreateResponse
            func get(tokenId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleTokenResponse
            func replace(tokenId: String, _ request: CloudflareContracts44.User.Tokens.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleTokenResponse
            func delete(tokenId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamApiResponseSingleId
        }
    }
}

extension CloudflareContracts44.User.Tokens: HTTP.Interface {}

extension CloudflareContracts44.User.Tokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/user/tokens"
        HTTP.Query.form(CloudflareContracts44.User.Tokens.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamCollectionTokensResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamCollectionTokensResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.Tokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/user/tokens"
        HTTP.Body.json(CloudflareContracts44.User.Tokens.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSingleTokenCreateResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSingleTokenCreateResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.Tokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/user/tokens/permission_groups", "client/v4/user/tokens/verify")
        "client/v4/user/tokens"
        \.tokenId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSingleTokenResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSingleTokenResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.Tokens.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/user/tokens"
        \.tokenId
        HTTP.Body.json(CloudflareContracts44.User.Tokens.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSingleTokenResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSingleTokenResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.Tokens.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/user/tokens"
        \.tokenId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamApiResponseSingleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamApiResponseSingleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.Tokens {
    public enum Request {}
}

extension CloudflareContracts44.User.Tokens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var direction: CloudflareContracts44.User.Tokens.Request.ListQuery.Direction?
        public var includeExpired: Bool?

        public init(page: Int64? = nil, perPage: Int64? = nil, direction: CloudflareContracts44.User.Tokens.Request.ListQuery.Direction? = nil, includeExpired: Bool? = nil) {
            self.page = page
            self.perPage = perPage
            self.direction = direction
            self.includeExpired = includeExpired
        }
    }
}

extension CloudflareContracts44.User.Tokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var policies: [Cloudflare.IamPolicyWithPermissionGroupsAndResources]
        public var condition: Cloudflare.IamCondition?
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            name: String,
            policies: [Cloudflare.IamPolicyWithPermissionGroupsAndResources],
            condition: Cloudflare.IamCondition? = nil,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.name = name
            self.policies = policies
            self.condition = condition
            self.expiresOn = expiresOn
            self.notBefore = notBefore
        }
    }
}

extension CloudflareContracts44.User.Tokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var policies: [Cloudflare.IamPolicyWithPermissionGroupsAndResources]
        public var condition: Cloudflare.IamCondition?
        public var creatorEmailAtCreation: String?
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var issuedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastUsedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var provisionerId: String?
        public var provisionerType: String?
        public var status: CloudflareContracts44.User.Tokens.Request.Replace.Status?
        public var tokenPrefix: String?
        public var tokenSuffix: String?

        public init(
            name: String,
            policies: [Cloudflare.IamPolicyWithPermissionGroupsAndResources],
            condition: Cloudflare.IamCondition? = nil,
            creatorEmailAtCreation: String? = nil,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            issuedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUsedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            provisionerId: String? = nil,
            provisionerType: String? = nil,
            status: CloudflareContracts44.User.Tokens.Request.Replace.Status? = nil,
            tokenPrefix: String? = nil,
            tokenSuffix: String? = nil
        ) {
            self.name = name
            self.policies = policies
            self.condition = condition
            self.creatorEmailAtCreation = creatorEmailAtCreation
            self.expiresOn = expiresOn
            self.id = id
            self.issuedOn = issuedOn
            self.lastUsedOn = lastUsedOn
            self.modifiedOn = modifiedOn
            self.notBefore = notBefore
            self.provisionerId = provisionerId
            self.provisionerType = provisionerType
            self.status = status
            self.tokenPrefix = tokenPrefix
            self.tokenSuffix = tokenSuffix
        }
    }
}

extension CloudflareContracts44.User.Tokens.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts44.User.Tokens.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts44.User.Tokens.Request.Replace.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "disabled": .disabled
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .disabled: "disabled"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts44.User.Tokens.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case disabled
        case expired
        case other(String)
    }
}
