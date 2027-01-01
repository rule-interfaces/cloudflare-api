public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import Coder
public import Email
import Email_Form
import Email_JSON
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts19.Accounts.Email.Sending {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Suppressions: Suppressions.Interface, Sendable {
        public protocol Interface {
            var bulk: CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts19.Accounts.Email.Sending.Suppressions.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.Email.Sending.Suppressions.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts19.Accounts.Email.Sending.Suppressions.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostPublicCreateSendingSuppressionReply
            func get(accountId: String, suppressionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.GetPublicGetSendingSuppressionReply
            func update(
                accountId: String,
                suppressionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts19.Accounts.Email.Sending.Suppressions.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetPublicGetSendingSuppressionReply
            func delete(accountId: String, suppressionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.PostPublicCreateSendingSuppressionReply
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email/sending/suppressions"
        HTTP.Query.form(CloudflareContracts19.Accounts.Email.Sending.Suppressions.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts19.Accounts.Email.Sending.Suppressions.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts19.Accounts.Email.Sending.Suppressions.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email/sending/suppressions"
        HTTP.Body.json(CloudflareContracts19.Accounts.Email.Sending.Suppressions.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostPublicCreateSendingSuppressionReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostPublicCreateSendingSuppressionReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email/sending/suppressions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.GetPublicGetSendingSuppressionReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.GetPublicGetSendingSuppressionReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "email/sending/suppressions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts19.Accounts.Email.Sending.Suppressions.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.GetPublicGetSendingSuppressionReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.GetPublicGetSendingSuppressionReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "email/sending/suppressions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PostPublicCreateSendingSuppressionReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PostPublicCreateSendingSuppressionReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var cursor: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var search: String?
        public var reason: CloudflareContracts19.Accounts.Email.Sending.Suppressions.Request.ListQuery.Reason?
        public var scopeType: CloudflareContracts19.Accounts.Email.Sending.Suppressions.Request.ListQuery.ScopeType?
        public var scopeValue: String?

        public init(
            perPage: Int64? = nil,
            cursor: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            search: String? = nil,
            reason: CloudflareContracts19.Accounts.Email.Sending.Suppressions.Request.ListQuery.Reason? = nil,
            scopeType: CloudflareContracts19.Accounts.Email.Sending.Suppressions.Request.ListQuery.ScopeType? = nil,
            scopeValue: String? = nil
        ) {
            self.perPage = perPage
            self.cursor = cursor
            self.email = email
            self.search = search
            self.reason = reason
            self.scopeType = scopeType
            self.scopeValue = scopeValue
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var note: String?
        public var scope: Cloudflare.Scope?

        public init(email: Coder::Coder.Text<Email::Email.Address>, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, note: String? = nil, scope: Cloudflare.Scope? = nil) {
            self.email = email
            self.expiresAt = expiresAt
            self.note = note
            self.scope = scope
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var note: String?
        public var scope: JSON?

        public init(expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, note: String? = nil, scope: JSON? = nil) {
            self.expiresAt = expiresAt
            self.note = note
            self.scope = scope
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions {
    public enum Reply {}
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [JSON]
        public var result: [Cloudflare.Result37]
        public var resultInfo: CloudflareContracts19.Accounts.Email.Sending.Suppressions.Reply.List.ResultInfo
        public var success: Bool

        public init(errors: [JSON], messages: [JSON], result: [Cloudflare.Result37], resultInfo: CloudflareContracts19.Accounts.Email.Sending.Suppressions.Reply.List.ResultInfo, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions.Request.ListQuery.Reason {
    public var description: String { rawValue }
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions.Request.ListQuery.ScopeType {
    public var description: String { rawValue }
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions.Request.ListQuery {
    public enum Reason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case manual
        case complaint
        case hardBounce = "hard_bounce"
        case softBounce = "soft_bounce"
        case policy
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions.Request.ListQuery {
    public enum ScopeType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case sendingDomain = "sending_domain"
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions.Reply.List {
    @Coded(keys: .snake)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var perPage: Int64
        public var nextCursor: String?

        public init(count: Int64, perPage: Int64, nextCursor: String? = nil) {
            self.count = count
            self.perPage = perPage
            self.nextCursor = nextCursor
        }
    }
}

extension CloudflareContracts19.Accounts.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sending: Sending.Interface, Sendable {
        public protocol Interface {
            var limits: CloudflareContracts19.Accounts.Email.Sending.Limits { get }
            var messages: CloudflareContracts19.Accounts.Email.Sending.Messages { get }
            var reputation: CloudflareContracts19.Accounts.Email.Sending.Reputation { get }
            var send: CloudflareContracts19.Accounts.Email.Sending.Send { get }
            var sendRaw: CloudflareContracts19.Accounts.Email.Sending.SendRaw { get }
            var suppressions: CloudflareContracts19.Accounts.Email.Sending.Suppressions { get }
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Sending: HTTP.Interface {}

extension CloudflareContracts19.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Email: Email.Interface, Sendable {
        public protocol Interface {
            var routing: CloudflareContracts19.Accounts.Email.Routing { get }
            var sending: CloudflareContracts19.Accounts.Email.Sending { get }
        }
    }
}

extension CloudflareContracts19.Accounts.Email: HTTP.Interface {}

extension CloudflareContracts19.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Entitlements: Entitlements.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Cloudflare.EntitlementsEntitlementsResponse?>
        }
    }
}

extension CloudflareContracts19.Accounts.Entitlements: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Entitlements.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "entitlements"
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<Cloudflare.EntitlementsEntitlementsResponse.Codec>>>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(Cloudflare.EntitlementsEntitlementsResponse.coder))), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
