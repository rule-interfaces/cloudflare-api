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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Reply.Create
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email-security/settings/block_senders/batch"
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch {
    public enum Request {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var deletes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Request.Create.Deletes]
        public var patches: [CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Request.Create.Patches]
        public var posts: [Cloudflare.EmailSecurityCreateBlockedSender]
        public var puts: [CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Request.Create.Puts]

        public init(
            deletes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Request.Create.Deletes],
            patches: [CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Request.Create.Patches],
            posts: [Cloudflare.EmailSecurityCreateBlockedSender],
            puts: [CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Request.Create.Puts]
        ) {
            self.deletes = deletes
            self.patches = patches
            self.posts = posts
            self.puts = puts
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Reply.Create.Success
        public var result: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Reply.Create.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Reply.Create.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Reply.Create.Success,
            result: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Reply.Create.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Request.Create.Patches.PatternType {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Request.Create.Patches {
    public enum PatternType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case domain
        case ip
        case unknown
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Request.Create.Puts.PatternType {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Request.Create.Puts {
    public enum PatternType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case domain
        case ip
        case unknown
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deletes: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Patches: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var comments: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var isRegex: Bool?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pattern: String?
        public var patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Request.Create.Patches.PatternType?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            comments: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isRegex: Bool? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pattern: String? = nil,
            patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Request.Create.Patches.PatternType? = nil
        ) {
            self.id = id
            self.comments = comments
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.isRegex = isRegex
            self.lastModified = lastModified
            self.modifiedAt = modifiedAt
            self.pattern = pattern
            self.patternType = patternType
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Puts: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var isRegex: Bool
        public var pattern: String
        public var patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Request.Create.Puts.PatternType
        public var comments: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            isRegex: Bool,
            pattern: String,
            patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Request.Create.Puts.PatternType,
            comments: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.isRegex = isRegex
            self.pattern = pattern
            self.patternType = patternType
            self.comments = comments
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.lastModified = lastModified
            self.modifiedAt = modifiedAt
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Reply.Create.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var deletes: [Cloudflare.EmailSecurityDeletedBlockedSender]?
        public var patches: [Cloudflare.EmailSecurityBlockedSender]?
        public var posts: [Cloudflare.EmailSecurityBlockedSender]?
        public var puts: [Cloudflare.EmailSecurityBlockedSender]?

        public init(
            deletes: [Cloudflare.EmailSecurityDeletedBlockedSender]? = nil,
            patches: [Cloudflare.EmailSecurityBlockedSender]? = nil,
            posts: [Cloudflare.EmailSecurityBlockedSender]? = nil,
            puts: [Cloudflare.EmailSecurityBlockedSender]? = nil
        ) {
            self.deletes = deletes
            self.patches = patches
            self.posts = posts
            self.puts = puts
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BlockSenders: BlockSenders.Interface, Sendable {
        public protocol Interface {
            var batch: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Create
            func get(
                accountId: String,
                patternId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Get
            func replace(
                accountId: String,
                patternId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Replace
            func update(
                accountId: String,
                patternId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Update
            func delete(
                accountId: String,
                patternId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Delete
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email-security/settings/block_senders"
        HTTP.Query.form(CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email-security/settings/block_senders"
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email-security/settings/block_senders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "email-security/settings/block_senders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "email-security/settings/block_senders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "email-security/settings/block_senders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders {
    public enum Request {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var search: String?
        public var order: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.ListQuery.Order?
        public var direction: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.ListQuery.Direction?
        public var patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.ListQuery.PatternType?
        public var pattern: String?
        public var expired: Bool?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            search: String? = nil,
            order: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.ListQuery.Direction? = nil,
            patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.ListQuery.PatternType? = nil,
            pattern: String? = nil,
            expired: Bool? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.search = search
            self.order = order
            self.direction = direction
            self.patternType = patternType
            self.pattern = pattern
            self.expired = expired
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var isRegex: Bool
        public var pattern: String
        public var patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.Create.PatternType
        public var comments: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            isRegex: Bool,
            pattern: String,
            patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.Create.PatternType,
            comments: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.isRegex = isRegex
            self.pattern = pattern
            self.patternType = patternType
            self.comments = comments
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.id = id
            self.lastModified = lastModified
            self.modifiedAt = modifiedAt
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var isRegex: Bool
        public var pattern: String
        public var patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.Replace.PatternType
        public var comments: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            isRegex: Bool,
            pattern: String,
            patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.Replace.PatternType,
            comments: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.isRegex = isRegex
            self.pattern = pattern
            self.patternType = patternType
            self.comments = comments
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.id = id
            self.lastModified = lastModified
            self.modifiedAt = modifiedAt
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var comments: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var isRegex: Bool?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pattern: String?
        public var patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.Update.PatternType?

        public init(
            comments: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            isRegex: Bool? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pattern: String? = nil,
            patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.Update.PatternType? = nil
        ) {
            self.comments = comments
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.id = id
            self.isRegex = isRegex
            self.lastModified = lastModified
            self.modifiedAt = modifiedAt
            self.pattern = pattern
            self.patternType = patternType
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo3?
        public var result: [Cloudflare.EmailSecurityBlockedSender]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo3? = nil, result: [Cloudflare.EmailSecurityBlockedSender]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.List.Success,
            resultInfo: Cloudflare.ResultInfo3?,
            result: [Cloudflare.EmailSecurityBlockedSender]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Create.Success
        public var result: Cloudflare.EmailSecurityBlockedSender?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityBlockedSender? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Create.Success,
            result: Cloudflare.EmailSecurityBlockedSender?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Get.Success
        public var result: Cloudflare.EmailSecurityBlockedSender?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityBlockedSender? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Get.Success,
            result: Cloudflare.EmailSecurityBlockedSender?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Replace.Success
        public var result: Cloudflare.EmailSecurityBlockedSender?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityBlockedSender? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Replace.Success,
            result: Cloudflare.EmailSecurityBlockedSender?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Update.Success
        public var result: Cloudflare.EmailSecurityBlockedSender?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityBlockedSender? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Update.Success,
            result: Cloudflare.EmailSecurityBlockedSender?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Delete.Success
        public var result: Cloudflare.EmailSecurityDeletedBlockedSender?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityDeletedBlockedSender? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Delete.Success,
            result: Cloudflare.EmailSecurityDeletedBlockedSender?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.ListQuery.PatternType {
    public var description: String { rawValue }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pattern
        case createdAt = "created_at"
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.ListQuery {
    public enum PatternType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case email = "EMAIL"
        case domain = "DOMAIN"
        case ip = "IP"
        case unknown = "UNKNOWN"
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.List.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.Create.PatternType {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.Create {
    public enum PatternType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case domain
        case ip
        case unknown
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Create.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Get.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.Replace.PatternType {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.Replace {
    public enum PatternType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case domain
        case ip
        case unknown
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Replace.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.Update.PatternType {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.Update {
    public enum PatternType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case domain
        case ip
        case unknown
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Update.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Delete.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
