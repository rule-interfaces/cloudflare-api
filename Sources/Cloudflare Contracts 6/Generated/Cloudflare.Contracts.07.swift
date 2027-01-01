public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Coder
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AllowPolicies: AllowPolicies.Interface, Sendable {
        public protocol Interface {
            var batch: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Create
            func get(
                accountId: String,
                policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Get
            func replace(
                accountId: String,
                policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Replace
            func update(
                accountId: String,
                policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Update
            func delete(
                accountId: String,
                policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Delete
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email-security/settings/allow_policies"
        HTTP.Query.form(CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email-security/settings/allow_policies"
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email-security/settings/allow_policies"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "email-security/settings/allow_policies"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "email-security/settings/allow_policies"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "email-security/settings/allow_policies"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies {
    public enum Request {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var search: String?
        public var order: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.ListQuery.Order?
        public var direction: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.ListQuery.Direction?
        public var isExemptRecipient: Bool?
        public var isTrustedSender: Bool?
        public var isAcceptableSender: Bool?
        public var verifySender: Bool?
        public var patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.ListQuery.PatternType?
        public var pattern: String?
        public var expired: Bool?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            search: String? = nil,
            order: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.ListQuery.Direction? = nil,
            isExemptRecipient: Bool? = nil,
            isTrustedSender: Bool? = nil,
            isAcceptableSender: Bool? = nil,
            verifySender: Bool? = nil,
            patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.ListQuery.PatternType? = nil,
            pattern: String? = nil,
            expired: Bool? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.search = search
            self.order = order
            self.direction = direction
            self.isExemptRecipient = isExemptRecipient
            self.isTrustedSender = isTrustedSender
            self.isAcceptableSender = isAcceptableSender
            self.verifySender = verifySender
            self.patternType = patternType
            self.pattern = pattern
            self.expired = expired
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var isAcceptableSender: Bool
        public var isExemptRecipient: Bool
        public var isRegex: Bool
        public var isTrustedSender: Bool
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var pattern: String
        public var patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.Create.PatternType
        public var verifySender: Bool
        public var comments: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var isRecipient: Bool?
        public var isSender: Bool?
        public var isSpoof: Bool?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            isAcceptableSender: Bool,
            isExemptRecipient: Bool,
            isRegex: Bool,
            isTrustedSender: Bool,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            pattern: String,
            patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.Create.PatternType,
            verifySender: Bool,
            comments: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isRecipient: Bool? = nil,
            isSender: Bool? = nil,
            isSpoof: Bool? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.isAcceptableSender = isAcceptableSender
            self.isExemptRecipient = isExemptRecipient
            self.isRegex = isRegex
            self.isTrustedSender = isTrustedSender
            self.lastModified = lastModified
            self.pattern = pattern
            self.patternType = patternType
            self.verifySender = verifySender
            self.comments = comments
            self.expiresAt = expiresAt
            self.isRecipient = isRecipient
            self.isSender = isSender
            self.isSpoof = isSpoof
            self.modifiedAt = modifiedAt
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var isAcceptableSender: Bool
        public var isExemptRecipient: Bool
        public var isRegex: Bool
        public var isTrustedSender: Bool
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var pattern: String
        public var patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.Replace.PatternType
        public var verifySender: Bool
        public var comments: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var isRecipient: Bool?
        public var isSender: Bool?
        public var isSpoof: Bool?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            isAcceptableSender: Bool,
            isExemptRecipient: Bool,
            isRegex: Bool,
            isTrustedSender: Bool,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            pattern: String,
            patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.Replace.PatternType,
            verifySender: Bool,
            comments: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isRecipient: Bool? = nil,
            isSender: Bool? = nil,
            isSpoof: Bool? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.isAcceptableSender = isAcceptableSender
            self.isExemptRecipient = isExemptRecipient
            self.isRegex = isRegex
            self.isTrustedSender = isTrustedSender
            self.lastModified = lastModified
            self.pattern = pattern
            self.patternType = patternType
            self.verifySender = verifySender
            self.comments = comments
            self.expiresAt = expiresAt
            self.isRecipient = isRecipient
            self.isSender = isSender
            self.isSpoof = isSpoof
            self.modifiedAt = modifiedAt
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var comments: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var isAcceptableSender: Bool?
        public var isExemptRecipient: Bool?
        public var isRecipient: Bool?
        public var isRegex: Bool?
        public var isSender: Bool?
        public var isSpoof: Bool?
        public var isTrustedSender: Bool?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pattern: String?
        public var patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.Update.PatternType?
        public var verifySender: Bool?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            comments: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isAcceptableSender: Bool? = nil,
            isExemptRecipient: Bool? = nil,
            isRecipient: Bool? = nil,
            isRegex: Bool? = nil,
            isSender: Bool? = nil,
            isSpoof: Bool? = nil,
            isTrustedSender: Bool? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pattern: String? = nil,
            patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.Update.PatternType? = nil,
            verifySender: Bool? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.lastModified = lastModified
            self.comments = comments
            self.expiresAt = expiresAt
            self.isAcceptableSender = isAcceptableSender
            self.isExemptRecipient = isExemptRecipient
            self.isRecipient = isRecipient
            self.isRegex = isRegex
            self.isSender = isSender
            self.isSpoof = isSpoof
            self.isTrustedSender = isTrustedSender
            self.modifiedAt = modifiedAt
            self.pattern = pattern
            self.patternType = patternType
            self.verifySender = verifySender
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo3?
        public var result: [Cloudflare.EmailSecurityAllowPolicy]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo3? = nil, result: [Cloudflare.EmailSecurityAllowPolicy]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.List.Success,
            resultInfo: Cloudflare.ResultInfo3?,
            result: [Cloudflare.EmailSecurityAllowPolicy]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Create.Success
        public var result: Cloudflare.EmailSecurityAllowPolicy?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityAllowPolicy? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Create.Success,
            result: Cloudflare.EmailSecurityAllowPolicy?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Get.Success
        public var result: Cloudflare.EmailSecurityAllowPolicy?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityAllowPolicy? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Get.Success,
            result: Cloudflare.EmailSecurityAllowPolicy?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Replace.Success
        public var result: Cloudflare.EmailSecurityAllowPolicy?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityAllowPolicy? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Replace.Success,
            result: Cloudflare.EmailSecurityAllowPolicy?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Update.Success
        public var result: Cloudflare.EmailSecurityAllowPolicy?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityAllowPolicy? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Update.Success,
            result: Cloudflare.EmailSecurityAllowPolicy?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Delete.Success
        public var result: Cloudflare.EmailSecurityDeletedAllowPolicy?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityDeletedAllowPolicy? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Delete.Success,
            result: Cloudflare.EmailSecurityDeletedAllowPolicy?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.ListQuery.PatternType {
    public var description: String { rawValue }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pattern
        case createdAt = "created_at"
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.ListQuery {
    public enum PatternType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case email = "EMAIL"
        case domain = "DOMAIN"
        case ip = "IP"
        case unknown = "UNKNOWN"
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.List.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.Create.PatternType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EMAIL": .email
            case "DOMAIN": .domain
            case "IP": .ip
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "EMAIL"
        case .domain: "DOMAIN"
        case .ip: "IP"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.Create {
    public enum PatternType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case domain
        case ip
        case unknown
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Create.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Get.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.Replace.PatternType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EMAIL": .email
            case "DOMAIN": .domain
            case "IP": .ip
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "EMAIL"
        case .domain: "DOMAIN"
        case .ip: "IP"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.Replace {
    public enum PatternType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case domain
        case ip
        case unknown
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Replace.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.Update.PatternType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EMAIL": .email
            case "DOMAIN": .domain
            case "IP": .ip
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "EMAIL"
        case .domain: "DOMAIN"
        case .ip: "IP"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Request.Update {
    public enum PatternType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case domain
        case ip
        case unknown
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Update.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Delete.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
