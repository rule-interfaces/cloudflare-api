public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_9
public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension CloudflareContracts22.Accounts.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Audit: Audit.Interface, Sendable {
        public protocol Interface {
            var productCategories: CloudflareContracts22.Accounts.Logs.Audit.ProductCategories { get }
            var history: CloudflareContracts22.Accounts.Logs.Audit.History { get }
            func list(accountId: String, _ query: CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.AaaAuditLogsV2ResponseCollection
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.Audit: HTTP.Interface {}

extension CloudflareContracts22.Accounts.Logs.Audit.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "logs/audit"
        HTTP.Query.form(CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaAuditLogsV2ResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaAuditLogsV2ResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logs.Audit {
    public enum Request {}
}

extension CloudflareContracts22.Accounts.Logs.Audit.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var before: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var accountName: [String]?
        public var actionResult: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActionResult]?
        public var actionType: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActionType]?
        public var actorContext: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActorContext]?
        public var actorEmail: [Coder::Coder.Text<Email::Email.Address>]?
        public var actorId: [String]?
        public var actorIpAddress: [String]?
        public var actorTokenId: [String]?
        public var actorTokenName: [String]?
        public var actorType: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActorType]?
        public var auditLogId: [String]?
        public var id: [String]?
        public var rawCfRayId: [String]?
        public var rawMethod: [String]?
        public var rawStatusCode: [Int64]?
        public var rawUri: [String]?
        public var resourceId: [String]?
        public var resourceProduct: [String]?
        public var resourceType: [String]?
        public var resourceScope: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ResourceScope]?
        public var productCategory: [String]?
        public var zoneId: [String]?
        public var zoneName: [String]?
        @Named("account_name.not")
        public var accountNameNot: [String]?
        @Named("action_result.not")
        public var actionResultNot: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActionResultNot]?
        @Named("action_type.not")
        public var actionTypeNot: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActionTypeNot]?
        @Named("actor_context.not")
        public var actorContextNot: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActorContextNot]?
        @Named("actor_email.not")
        public var actorEmailNot: [Coder::Coder.Text<Email::Email.Address>]?
        @Named("actor_id.not")
        public var actorIdNot: [String]?
        @Named("actor_ip_address.not")
        public var actorIpAddressNot: [String]?
        @Named("actor_token_id.not")
        public var actorTokenIdNot: [String]?
        @Named("actor_token_name.not")
        public var actorTokenNameNot: [String]?
        @Named("actor_type.not")
        public var actorTypeNot: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActorTypeNot]?
        @Named("audit_log_id.not")
        public var auditLogIdNot: [String]?
        @Named("id.not")
        public var idNot: [String]?
        @Named("raw_cf_ray_id.not")
        public var rawCfRayIdNot: [String]?
        @Named("raw_method.not")
        public var rawMethodNot: [String]?
        @Named("raw_status_code.not")
        public var rawStatusCodeNot: [Int64]?
        @Named("raw_uri.not")
        public var rawUriNot: [String]?
        @Named("resource_id.not")
        public var resourceIdNot: [String]?
        @Named("resource_product.not")
        public var resourceProductNot: [String]?
        @Named("resource_type.not")
        public var resourceTypeNot: [String]?
        @Named("resource_scope.not")
        public var resourceScopeNot: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ResourceScopeNot]?
        @Named("zone_id.not")
        public var zoneIdNot: [String]?
        @Named("zone_name.not")
        public var zoneNameNot: [String]?
        public var direction: CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.Direction?
        public var limit: Int64?
        public var cursor: String?

        public init(
            since: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            before: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            accountName: [String]? = nil,
            actionResult: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActionResult]? = nil,
            actionType: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActionType]? = nil,
            actorContext: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActorContext]? = nil,
            actorEmail: [Coder::Coder.Text<Email::Email.Address>]? = nil,
            actorId: [String]? = nil,
            actorIpAddress: [String]? = nil,
            actorTokenId: [String]? = nil,
            actorTokenName: [String]? = nil,
            actorType: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActorType]? = nil,
            auditLogId: [String]? = nil,
            id: [String]? = nil,
            rawCfRayId: [String]? = nil,
            rawMethod: [String]? = nil,
            rawStatusCode: [Int64]? = nil,
            rawUri: [String]? = nil,
            resourceId: [String]? = nil,
            resourceProduct: [String]? = nil,
            resourceType: [String]? = nil,
            resourceScope: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ResourceScope]? = nil,
            productCategory: [String]? = nil,
            zoneId: [String]? = nil,
            zoneName: [String]? = nil,
            accountNameNot: [String]? = nil,
            actionResultNot: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActionResultNot]? = nil,
            actionTypeNot: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActionTypeNot]? = nil,
            actorContextNot: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActorContextNot]? = nil,
            actorEmailNot: [Coder::Coder.Text<Email::Email.Address>]? = nil,
            actorIdNot: [String]? = nil,
            actorIpAddressNot: [String]? = nil,
            actorTokenIdNot: [String]? = nil,
            actorTokenNameNot: [String]? = nil,
            actorTypeNot: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActorTypeNot]? = nil,
            auditLogIdNot: [String]? = nil,
            idNot: [String]? = nil,
            rawCfRayIdNot: [String]? = nil,
            rawMethodNot: [String]? = nil,
            rawStatusCodeNot: [Int64]? = nil,
            rawUriNot: [String]? = nil,
            resourceIdNot: [String]? = nil,
            resourceProductNot: [String]? = nil,
            resourceTypeNot: [String]? = nil,
            resourceScopeNot: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ResourceScopeNot]? = nil,
            zoneIdNot: [String]? = nil,
            zoneNameNot: [String]? = nil,
            direction: CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.Direction? = nil,
            limit: Int64? = nil,
            cursor: String? = nil
        ) {
            self.since = since
            self.before = before
            self.accountName = accountName
            self.actionResult = actionResult
            self.actionType = actionType
            self.actorContext = actorContext
            self.actorEmail = actorEmail
            self.actorId = actorId
            self.actorIpAddress = actorIpAddress
            self.actorTokenId = actorTokenId
            self.actorTokenName = actorTokenName
            self.actorType = actorType
            self.auditLogId = auditLogId
            self.id = id
            self.rawCfRayId = rawCfRayId
            self.rawMethod = rawMethod
            self.rawStatusCode = rawStatusCode
            self.rawUri = rawUri
            self.resourceId = resourceId
            self.resourceProduct = resourceProduct
            self.resourceType = resourceType
            self.resourceScope = resourceScope
            self.productCategory = productCategory
            self.zoneId = zoneId
            self.zoneName = zoneName
            self.accountNameNot = accountNameNot
            self.actionResultNot = actionResultNot
            self.actionTypeNot = actionTypeNot
            self.actorContextNot = actorContextNot
            self.actorEmailNot = actorEmailNot
            self.actorIdNot = actorIdNot
            self.actorIpAddressNot = actorIpAddressNot
            self.actorTokenIdNot = actorTokenIdNot
            self.actorTokenNameNot = actorTokenNameNot
            self.actorTypeNot = actorTypeNot
            self.auditLogIdNot = auditLogIdNot
            self.idNot = idNot
            self.rawCfRayIdNot = rawCfRayIdNot
            self.rawMethodNot = rawMethodNot
            self.rawStatusCodeNot = rawStatusCodeNot
            self.rawUriNot = rawUriNot
            self.resourceIdNot = resourceIdNot
            self.resourceProductNot = resourceProductNot
            self.resourceTypeNot = resourceTypeNot
            self.resourceScopeNot = resourceScopeNot
            self.zoneIdNot = zoneIdNot
            self.zoneNameNot = zoneNameNot
            self.direction = direction
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActionResult {
    public var description: String { rawValue }
}

extension CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActionType {
    public var description: String { rawValue }
}

extension CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActorContext {
    public var description: String { rawValue }
}

extension CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActorType {
    public var description: String { rawValue }
}

extension CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ResourceScope {
    public var description: String { rawValue }
}

extension CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActionResultNot {
    public var description: String { rawValue }
}

extension CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActionTypeNot {
    public var description: String { rawValue }
}

extension CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActorContextNot {
    public var description: String { rawValue }
}

extension CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActorTypeNot {
    public var description: String { rawValue }
}

extension CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ResourceScopeNot {
    public var description: String { rawValue }
}

extension CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery {
    public enum ActionResult: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case success
        case failure
    }
}

extension CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery {
    public enum ActionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case create
        case delete
        case view
        case update
    }
}

extension CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery {
    public enum ActorContext: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case api
        case apiKey = "api_key"
        case apiToken = "api_token"
        case dash
        case oauth
        case originCaKey = "origin_ca_key"
    }
}

extension CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery {
    public enum ActorType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case cloudflareAdmin = "cloudflare_admin"
        case delegatedService = "delegated_service"
        case system
        case user
    }
}

extension CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery {
    public enum ResourceScope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accounts
        case user
        case zones
        case memberships
    }
}

extension CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery {
    public enum ActionResultNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case success
        case failure
    }
}

extension CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery {
    public enum ActionTypeNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case create
        case delete
        case view
        case update
    }
}

extension CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery {
    public enum ActorContextNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case api
        case apiKey = "api_key"
        case apiToken = "api_token"
        case dash
        case oauth
        case originCaKey = "origin_ca_key"
    }
}

extension CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery {
    public enum ActorTypeNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case cloudflareAdmin = "cloudflare_admin"
        case delegatedService = "delegated_service"
        case system
        case user
    }
}

extension CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery {
    public enum ResourceScopeNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accounts
        case user
        case zones
        case memberships
    }
}

extension CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc
        case asc
    }
}
