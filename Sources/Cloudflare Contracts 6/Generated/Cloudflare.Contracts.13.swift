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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Batch.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Batch.Reply.Create
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Batch: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email-security/settings/sending_domain_restrictions/batch"
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Batch.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Batch.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Batch.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Batch {
    public enum Request {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var deletes: [Cloudflare.Deletes]

        public init(deletes: [Cloudflare.Deletes]) {
            self.deletes = deletes
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Batch {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Batch.Reply.Create.Success
        public var result: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Batch.Reply.Create.Result?

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            result: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Batch.Reply.Create.Result? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Batch.Reply.Create.Success,
            result: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Batch.Reply.Create.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Batch.Reply.Create.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Batch.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Batch.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var deletes: [Cloudflare.Deletes]

        public init(deletes: [Cloudflare.Deletes]) {
            self.deletes = deletes
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SendingDomainRestrictions: SendingDomainRestrictions.Interface, Sendable {
        public protocol Interface {
            var batch: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Batch { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Create
            func get(
                accountId: String,
                sendingDomainRestrictionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Get
            func update(
                accountId: String,
                sendingDomainRestrictionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Update
            func delete(
                accountId: String,
                sendingDomainRestrictionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Delete
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email-security/settings/sending_domain_restrictions"
        HTTP.Query.form(CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email-security/settings/sending_domain_restrictions"
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email-security/settings/sending_domain_restrictions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "email-security/settings/sending_domain_restrictions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "email-security/settings/sending_domain_restrictions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions {
    public enum Request {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var search: String?
        public var order: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Request.ListQuery.Order?
        public var direction: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Request.ListQuery.Direction?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            search: String? = nil,
            order: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Request.ListQuery.Direction? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.search = search
            self.order = order
            self.direction = direction
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var exclude: [String]
        public var comments: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            domain: String,
            exclude: [String],
            comments: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.domain = domain
            self.exclude = exclude
            self.comments = comments
            self.createdAt = createdAt
            self.id = id
            self.lastModified = lastModified
            self.modifiedAt = modifiedAt
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var comments: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var domain: String?
        public var exclude: [String]?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            comments: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            domain: String? = nil,
            exclude: [String]? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.comments = comments
            self.createdAt = createdAt
            self.domain = domain
            self.exclude = exclude
            self.id = id
            self.lastModified = lastModified
            self.modifiedAt = modifiedAt
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo3?
        public var result: [Cloudflare.EmailSecuritySendingDomainRestriction]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo3? = nil, result: [Cloudflare.EmailSecuritySendingDomainRestriction]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.List.Success,
            resultInfo: Cloudflare.ResultInfo3?,
            result: [Cloudflare.EmailSecuritySendingDomainRestriction]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Create.Success
        public var result: Cloudflare.EmailSecuritySendingDomainRestriction?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecuritySendingDomainRestriction? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Create.Success,
            result: Cloudflare.EmailSecuritySendingDomainRestriction?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Get.Success
        public var result: Cloudflare.EmailSecuritySendingDomainRestriction?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecuritySendingDomainRestriction? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Get.Success,
            result: Cloudflare.EmailSecuritySendingDomainRestriction?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Update.Success
        public var result: Cloudflare.EmailSecuritySendingDomainRestriction?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecuritySendingDomainRestriction? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Update.Success,
            result: Cloudflare.EmailSecuritySendingDomainRestriction?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Delete.Success
        public var result: Cloudflare.EmailSecurityDeletedSendingDomainRestriction?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityDeletedSendingDomainRestriction? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Delete.Success,
            result: Cloudflare.EmailSecurityDeletedSendingDomainRestriction?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case domain
        case createdAt = "created_at"
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.List.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Create.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Get.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Update.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Delete.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
