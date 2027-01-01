public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_4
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

extension CloudflareContracts27.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Shares: Shares.Interface, Sendable {
        public protocol Interface {
            var excludedRecipients: CloudflareContracts27.Accounts.Shares.ExcludedRecipients { get }
            var recipients: CloudflareContracts27.Accounts.Shares.Recipients { get }
            var resources: CloudflareContracts27.Accounts.Shares.Resources { get }
            func list(accountId: String, _ query: CloudflareContracts27.Accounts.Shares.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareResponseCollection
            func create(accountId: String, _ request: CloudflareContracts27.Accounts.Shares.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareResponseSingle
            func get(
                accountId: String,
                shareId: String,
                _ query: CloudflareContracts27.Accounts.Shares.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareResponseSingle
            func replace(
                accountId: String,
                shareId: String,
                _ request: CloudflareContracts27.Accounts.Shares.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareResponseSingle
            func delete(accountId: String, shareId: String) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareResponseSingle
        }
    }
}

extension CloudflareContracts27.Accounts.Shares: HTTP.Interface {}

extension CloudflareContracts27.Accounts.Shares.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "shares"
        HTTP.Query.form(CloudflareContracts27.Accounts.Shares.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ResourceSharingShareResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ResourceSharingShareResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Shares.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "shares"
        HTTP.Body.json(CloudflareContracts27.Accounts.Shares.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ResourceSharingShareResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ResourceSharingShareResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Shares.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "shares"
        \.shareId
        HTTP.Query.form(CloudflareContracts27.Accounts.Shares.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ResourceSharingShareResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ResourceSharingShareResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Shares.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "shares"
        \.shareId
        HTTP.Body.json(CloudflareContracts27.Accounts.Shares.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ResourceSharingShareResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ResourceSharingShareResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Shares.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "shares"
        \.shareId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ResourceSharingShareResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ResourceSharingShareResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Shares {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.Shares.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: CloudflareContracts27.Accounts.Shares.Request.ListQuery.Status?
        public var kind: CloudflareContracts27.Accounts.Shares.Request.ListQuery.Kind?
        public var targetType: CloudflareContracts27.Accounts.Shares.Request.ListQuery.TargetType?
        public var resourceTypes: [CloudflareContracts27.Accounts.Shares.Request.ListQuery.ResourceTypes]?
        public var order: CloudflareContracts27.Accounts.Shares.Request.ListQuery.Order?
        public var direction: CloudflareContracts27.Accounts.Shares.Request.ListQuery.Direction?
        public var page: Int64?
        public var perPage: Int64?
        public var includeResources: Bool?
        public var includeRecipientCounts: Bool?
        public var includeTagsFrom: CloudflareContracts27.Accounts.Shares.Request.ListQuery.IncludeTagsFrom?
        public var tag: [String]?

        public init(
            status: CloudflareContracts27.Accounts.Shares.Request.ListQuery.Status? = nil,
            kind: CloudflareContracts27.Accounts.Shares.Request.ListQuery.Kind? = nil,
            targetType: CloudflareContracts27.Accounts.Shares.Request.ListQuery.TargetType? = nil,
            resourceTypes: [CloudflareContracts27.Accounts.Shares.Request.ListQuery.ResourceTypes]? = nil,
            order: CloudflareContracts27.Accounts.Shares.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts27.Accounts.Shares.Request.ListQuery.Direction? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            includeResources: Bool? = nil,
            includeRecipientCounts: Bool? = nil,
            includeTagsFrom: CloudflareContracts27.Accounts.Shares.Request.ListQuery.IncludeTagsFrom? = nil,
            tag: [String]? = nil
        ) {
            self.status = status
            self.kind = kind
            self.targetType = targetType
            self.resourceTypes = resourceTypes
            self.order = order
            self.direction = direction
            self.page = page
            self.perPage = perPage
            self.includeResources = includeResources
            self.includeRecipientCounts = includeRecipientCounts
            self.includeTagsFrom = includeTagsFrom
            self.tag = tag
        }
    }
}

extension CloudflareContracts27.Accounts.Shares.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var excludedRecipients: [Cloudflare.ResourceSharingCreateShareExcludedRecipientRequest]?
        public var recipients: [Cloudflare.ResourceSharingCreateShareRecipientRequest]?
        public var resources: [Cloudflare.ResourceSharingCreateShareResourceRequest]?
        public var tags: [String: String]?

        public init(
            name: String,
            excludedRecipients: [Cloudflare.ResourceSharingCreateShareExcludedRecipientRequest]? = nil,
            recipients: [Cloudflare.ResourceSharingCreateShareRecipientRequest]? = nil,
            resources: [Cloudflare.ResourceSharingCreateShareResourceRequest]? = nil,
            tags: [String: String]? = nil
        ) {
            self.name = name
            self.excludedRecipients = excludedRecipients
            self.recipients = recipients
            self.resources = resources
            self.tags = tags
        }
    }
}

extension CloudflareContracts27.Accounts.Shares.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeResources: Bool?
        public var includeRecipientCounts: Bool?
        public var includeTagsFrom: CloudflareContracts27.Accounts.Shares.Request.GetQuery.IncludeTagsFrom?

        public init(includeResources: Bool? = nil, includeRecipientCounts: Bool? = nil, includeTagsFrom: CloudflareContracts27.Accounts.Shares.Request.GetQuery.IncludeTagsFrom? = nil) {
            self.includeResources = includeResources
            self.includeRecipientCounts = includeRecipientCounts
            self.includeTagsFrom = includeTagsFrom
        }
    }
}

extension CloudflareContracts27.Accounts.Shares.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var tags: [String: String]?

        public init(name: String, tags: [String: String]? = nil) {
            self.name = name
            self.tags = tags
        }
    }
}

extension CloudflareContracts27.Accounts.Shares.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.Shares.Request.ListQuery.Kind {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.Shares.Request.ListQuery.TargetType {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.Shares.Request.ListQuery.ResourceTypes {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.Shares.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.Shares.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.Shares.Request.ListQuery.IncludeTagsFrom {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.Shares.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case deleting
        case deleted
    }
}

extension CloudflareContracts27.Accounts.Shares.Request.ListQuery {
    public enum Kind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case sent
        case received
    }
}

extension CloudflareContracts27.Accounts.Shares.Request.ListQuery {
    public enum TargetType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case organization
    }
}

extension CloudflareContracts27.Accounts.Shares.Request.ListQuery {
    public enum ResourceTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customRuleset = "custom-ruleset"
        case gatewayPolicy = "gateway-policy"
        case gatewayDestinationIp = "gateway-destination-ip"
        case gatewayBlockPageSettings = "gateway-block-page-settings"
        case gatewayExtendedEmailMatching = "gateway-extended-email-matching"
        case idpFederationGrant = "idp-federation-grant"
        case trustGrant = "trust-grant"
    }
}

extension CloudflareContracts27.Accounts.Shares.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case created
    }
}

extension CloudflareContracts27.Accounts.Shares.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts27.Accounts.Shares.Request.ListQuery {
    public enum IncludeTagsFrom: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case api
        case mirror
    }
}

extension CloudflareContracts27.Accounts.Shares.Request.GetQuery.IncludeTagsFrom {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.Shares.Request.GetQuery {
    public enum IncludeTagsFrom: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case api
        case mirror
    }
}
