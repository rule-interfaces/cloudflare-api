public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_4
public import Cloudflare_Types_8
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

extension CloudflareContracts27.Accounts.Shares {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recipients: Recipients.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                shareId: String,
                _ query: CloudflareContracts27.Accounts.Shares.Recipients.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareRecipientResponseCollection
            func create(
                accountId: String,
                shareId: String,
                _ request: CloudflareContracts27.Accounts.Shares.Recipients.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareRecipientResponseSingle
            func replace(accountId: String, shareId: String, _ request: [Cloudflare.ResourceSharingShareRecipientMutationRequest]) async throws(Cloudflare.Failure)
            func get(
                accountId: String,
                shareId: String,
                recipientId: String,
                _ query: CloudflareContracts27.Accounts.Shares.Recipients.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareRecipientResponseSingle
            func delete(accountId: String, shareId: String, recipientId: String) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareRecipientResponseSingle
        }
    }
}

extension CloudflareContracts27.Accounts.Shares.Recipients: HTTP.Interface {}

extension CloudflareContracts27.Accounts.Shares.Recipients.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "shares"
        \.shareId
        "recipients"
        HTTP.Query.form(CloudflareContracts27.Accounts.Shares.Recipients.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ResourceSharingShareRecipientResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ResourceSharingShareRecipientResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Shares.Recipients.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "shares"
        \.shareId
        "recipients"
        HTTP.Body.json(CloudflareContracts27.Accounts.Shares.Recipients.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ResourceSharingShareRecipientResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ResourceSharingShareRecipientResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Shares.Recipients.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "shares"
        \.shareId
        "recipients"
        HTTP.Body.json([Cloudflare.ResourceSharingShareRecipientMutationRequest].self)
    }
}

extension CloudflareContracts27.Accounts.Shares.Recipients.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "shares"
        \.shareId
        "recipients"
        \.recipientId
        HTTP.Query.form(CloudflareContracts27.Accounts.Shares.Recipients.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ResourceSharingShareRecipientResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ResourceSharingShareRecipientResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Shares.Recipients.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "shares"
        \.shareId
        "recipients"
        \.recipientId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ResourceSharingShareRecipientResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ResourceSharingShareRecipientResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Shares.Recipients {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.Shares.Recipients.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var includeResources: Bool?
        public var page: Int64?
        public var perPage: Int64?

        public init(includeResources: Bool? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.includeResources = includeResources
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts27.Accounts.Shares.Recipients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var recipientAccountId: String?

        public init(accountId: String? = nil, recipientAccountId: String? = nil) {
            self.accountId = accountId
            self.recipientAccountId = recipientAccountId
        }
    }
}

extension CloudflareContracts27.Accounts.Shares.Recipients.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeResources: Bool?

        public init(includeResources: Bool? = nil) {
            self.includeResources = includeResources
        }
    }
}

extension CloudflareContracts27.Accounts.Shares {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                shareId: String,
                _ query: CloudflareContracts27.Accounts.Shares.Resources.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareResourceResponseCollection
            func create(
                accountId: String,
                shareId: String,
                _ request: CloudflareContracts27.Accounts.Shares.Resources.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareResourceResponseSingle
            func get(accountId: String, shareId: String, shareResourceId: String) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareResourceResponseSingle
            func replace(
                accountId: String,
                shareId: String,
                shareResourceId: String,
                _ request: CloudflareContracts27.Accounts.Shares.Resources.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareResourceResponseSingle
            func delete(accountId: String, shareId: String, shareResourceId: String) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareResourceResponseSingle
        }
    }
}

extension CloudflareContracts27.Accounts.Shares.Resources: HTTP.Interface {}

extension CloudflareContracts27.Accounts.Shares.Resources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "shares"
        \.shareId
        "resources"
        HTTP.Query.form(CloudflareContracts27.Accounts.Shares.Resources.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ResourceSharingShareResourceResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ResourceSharingShareResourceResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Shares.Resources.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "shares"
        \.shareId
        "resources"
        HTTP.Body.json(CloudflareContracts27.Accounts.Shares.Resources.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ResourceSharingShareResourceResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ResourceSharingShareResourceResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Shares.Resources.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "shares"
        \.shareId
        "resources"
        \.shareResourceId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ResourceSharingShareResourceResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ResourceSharingShareResourceResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Shares.Resources.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "shares"
        \.shareId
        "resources"
        \.shareResourceId
        HTTP.Body.json(CloudflareContracts27.Accounts.Shares.Resources.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ResourceSharingShareResourceResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ResourceSharingShareResourceResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Shares.Resources.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "shares"
        \.shareId
        "resources"
        \.shareResourceId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ResourceSharingShareResourceResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ResourceSharingShareResourceResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Shares.Resources {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.Shares.Resources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: CloudflareContracts27.Accounts.Shares.Resources.Request.ListQuery.Status?
        public var resourceType: CloudflareContracts27.Accounts.Shares.Resources.Request.ListQuery.ResourceType?
        public var page: Int64?
        public var perPage: Int64?

        public init(
            status: CloudflareContracts27.Accounts.Shares.Resources.Request.ListQuery.Status? = nil,
            resourceType: CloudflareContracts27.Accounts.Shares.Resources.Request.ListQuery.ResourceType? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil
        ) {
            self.status = status
            self.resourceType = resourceType
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts27.Accounts.Shares.Resources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var meta: JSON
        public var resourceAccountId: String
        public var resourceId: String
        public var resourceType: CloudflareContracts27.Accounts.Shares.Resources.Request.Create.ResourceType

        public init(meta: JSON, resourceAccountId: String, resourceId: String, resourceType: CloudflareContracts27.Accounts.Shares.Resources.Request.Create.ResourceType) {
            self.meta = meta
            self.resourceAccountId = resourceAccountId
            self.resourceId = resourceId
            self.resourceType = resourceType
        }
    }
}

extension CloudflareContracts27.Accounts.Shares.Resources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var meta: JSON

        public init(meta: JSON) {
            self.meta = meta
        }
    }
}

extension CloudflareContracts27.Accounts.Shares.Resources.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.Shares.Resources.Request.ListQuery.ResourceType {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.Shares.Resources.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case deleting
        case deleted
    }
}

extension CloudflareContracts27.Accounts.Shares.Resources.Request.ListQuery {
    public enum ResourceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customRuleset = "custom-ruleset"
        case gatewayPolicy = "gateway-policy"
        case gatewayDestinationIp = "gateway-destination-ip"
        case gatewayBlockPageSettings = "gateway-block-page-settings"
        case gatewayExtendedEmailMatching = "gateway-extended-email-matching"
        case idpFederationGrant = "idp-federation-grant"
        case trustGrant = "trust-grant"
    }
}

extension CloudflareContracts27.Accounts.Shares.Resources.Request.Create.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom-ruleset": .customRuleset
            case "gateway-policy": .gatewayPolicy
            case "gateway-destination-ip": .gatewayDestinationIp
            case "gateway-block-page-settings": .gatewayBlockPageSettings
            case "gateway-extended-email-matching": .gatewayExtendedEmailMatching
            case "idp-federation-grant": .idpFederationGrant
            case "trust-grant": .trustGrant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customRuleset: "custom-ruleset"
        case .gatewayPolicy: "gateway-policy"
        case .gatewayDestinationIp: "gateway-destination-ip"
        case .gatewayBlockPageSettings: "gateway-block-page-settings"
        case .gatewayExtendedEmailMatching: "gateway-extended-email-matching"
        case .idpFederationGrant: "idp-federation-grant"
        case .trustGrant: "trust-grant"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts27.Accounts.Shares.Resources.Request.Create {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customRuleset
        case gatewayPolicy
        case gatewayDestinationIp
        case gatewayBlockPageSettings
        case gatewayExtendedEmailMatching
        case idpFederationGrant
        case trustGrant
        case other(String)
    }
}
