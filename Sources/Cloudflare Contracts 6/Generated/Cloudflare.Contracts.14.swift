public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import Coder
public import HTTP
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Reply.Create
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email-security/settings/trusted_domains/batch"
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch {
    public enum Request {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var deletes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Request.Create.Deletes]
        public var patches: [CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Request.Create.Patches]
        public var posts: [Cloudflare.EmailSecurityCreateTrustedDomain]
        public var puts: [CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Request.Create.Puts]

        public init(
            deletes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Request.Create.Deletes],
            patches: [CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Request.Create.Patches],
            posts: [Cloudflare.EmailSecurityCreateTrustedDomain],
            puts: [CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Request.Create.Puts]
        ) {
            self.deletes = deletes
            self.patches = patches
            self.posts = posts
            self.puts = puts
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Reply.Create.Success
        public var result: CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Reply.Create.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Reply.Create.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Reply.Create.Success,
            result: CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Reply.Create.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deletes: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Patches: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var comments: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var isRecent: Bool?
        public var isRegex: Bool?
        public var isSimilarity: Bool?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pattern: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            comments: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isRecent: Bool? = nil,
            isRegex: Bool? = nil,
            isSimilarity: Bool? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pattern: String? = nil
        ) {
            self.id = id
            self.comments = comments
            self.createdAt = createdAt
            self.isRecent = isRecent
            self.isRegex = isRegex
            self.isSimilarity = isSimilarity
            self.lastModified = lastModified
            self.modifiedAt = modifiedAt
            self.pattern = pattern
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Puts: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var isRecent: Bool
        public var isRegex: Bool
        public var isSimilarity: Bool
        public var pattern: String
        public var comments: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            isRecent: Bool,
            isRegex: Bool,
            isSimilarity: Bool,
            pattern: String,
            comments: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.isRecent = isRecent
            self.isRegex = isRegex
            self.isSimilarity = isSimilarity
            self.pattern = pattern
            self.comments = comments
            self.createdAt = createdAt
            self.lastModified = lastModified
            self.modifiedAt = modifiedAt
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Reply.Create.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var deletes: [Cloudflare.EmailSecurityDeletedTrustedDomain]?
        public var patches: [Cloudflare.EmailSecurityTrustedDomain]?
        public var posts: [Cloudflare.EmailSecurityTrustedDomain]?
        public var puts: [Cloudflare.EmailSecurityTrustedDomain]?

        public init(
            deletes: [Cloudflare.EmailSecurityDeletedTrustedDomain]? = nil,
            patches: [Cloudflare.EmailSecurityTrustedDomain]? = nil,
            posts: [Cloudflare.EmailSecurityTrustedDomain]? = nil,
            puts: [Cloudflare.EmailSecurityTrustedDomain]? = nil
        ) {
            self.deletes = deletes
            self.patches = patches
            self.posts = posts
            self.puts = puts
        }
    }
}
