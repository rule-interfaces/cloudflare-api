public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Coder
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
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts6.Accounts.EmailSecurity.Phishguard {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reports: Reports.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts6.Accounts.EmailSecurity.Phishguard.Reports.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Phishguard.Reports.Reply.List
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Phishguard.Reports: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Phishguard.Reports.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email-security/phishguard/reports"
        HTTP.Query.form(CloudflareContracts6.Accounts.EmailSecurity.Phishguard.Reports.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Phishguard.Reports.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Phishguard.Reports.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Phishguard.Reports {
    public enum Request {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Phishguard.Reports.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fromDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var toDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var page: Int64?
        public var perPage: Int64?

        public init(
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fromDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            toDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil
        ) {
            self.start = start
            self.end = end
            self.fromDate = fromDate
            self.toDate = toDate
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Phishguard.Reports {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Phishguard.Reports.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Phishguard.Reports.Reply.List.Success
        public var result: [Cloudflare.EmailSecurityPhishGuardReport]
        public var resultInfo: Cloudflare.ResultInfo3?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.EmailSecurityPhishGuardReport], resultInfo: Cloudflare.ResultInfo3? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Phishguard.Reports.Reply.List.Success,
            result: [Cloudflare.EmailSecurityPhishGuardReport],
            resultInfo: Cloudflare.ResultInfo3?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Phishguard.Reports.Reply.List.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Phishguard.Reports.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Phishguard: Phishguard.Interface, Sendable {
        public protocol Interface {
            var reports: CloudflareContracts6.Accounts.EmailSecurity.Phishguard.Reports { get }
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Phishguard: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Reply.Create
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email-security/settings/allow_policies/batch"
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch {
    public enum Request {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var deletes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Request.Create.Deletes]
        public var patches: [CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Request.Create.Patches]
        public var posts: [Cloudflare.EmailSecurityCreateAllowPolicy]
        public var puts: [CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Request.Create.Puts]

        public init(
            deletes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Request.Create.Deletes],
            patches: [CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Request.Create.Patches],
            posts: [Cloudflare.EmailSecurityCreateAllowPolicy],
            puts: [CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Request.Create.Puts]
        ) {
            self.deletes = deletes
            self.patches = patches
            self.posts = posts
            self.puts = puts
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Reply.Create.Success
        public var result: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Reply.Create.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Reply.Create.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Reply.Create.Success,
            result: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Reply.Create.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Request.Create.Patches.PatternType {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Request.Create.Patches {
    public enum PatternType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case domain
        case ip
        case unknown
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Request.Create.Puts.PatternType {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Request.Create.Puts {
    public enum PatternType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case domain
        case ip
        case unknown
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deletes: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Patches: Hashable, Sendable, JSON.Coded {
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
        public var patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Request.Create.Patches.PatternType?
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
            patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Request.Create.Patches.PatternType? = nil,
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Puts: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var isAcceptableSender: Bool
        public var isExemptRecipient: Bool
        public var isRegex: Bool
        public var isTrustedSender: Bool
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var pattern: String
        public var patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Request.Create.Puts.PatternType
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
            patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Request.Create.Puts.PatternType,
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Reply.Create.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var deletes: [Cloudflare.EmailSecurityDeletedAllowPolicy]?
        public var patches: [Cloudflare.EmailSecurityAllowPolicy]?
        public var posts: [Cloudflare.EmailSecurityAllowPolicy]?
        public var puts: [Cloudflare.EmailSecurityAllowPolicy]?

        public init(
            deletes: [Cloudflare.EmailSecurityDeletedAllowPolicy]? = nil,
            patches: [Cloudflare.EmailSecurityAllowPolicy]? = nil,
            posts: [Cloudflare.EmailSecurityAllowPolicy]? = nil,
            puts: [Cloudflare.EmailSecurityAllowPolicy]? = nil
        ) {
            self.deletes = deletes
            self.patches = patches
            self.posts = posts
            self.puts = puts
        }
    }
}
