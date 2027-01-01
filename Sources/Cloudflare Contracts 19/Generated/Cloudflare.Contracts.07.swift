public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Coder
public import Email
import Email_JSON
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

extension CloudflareContracts19.Accounts.Email.Sending {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SendRaw: SendRaw.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts19.Accounts.Email.Sending.SendRaw.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.EmailSendingAccountSendBuilderReply
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.SendRaw: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Email.Sending.SendRaw.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email/sending/send_raw"
        HTTP.Body.json(CloudflareContracts19.Accounts.Email.Sending.SendRaw.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailSendingAccountSendBuilderReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailSendingAccountSendBuilderReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.SendRaw {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.Email.Sending.SendRaw.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var from: String
        public var mimeMessage: String
        public var recipients: [String]

        public init(from: String, mimeMessage: String, recipients: [String]) {
            self.from = from
            self.mimeMessage = mimeMessage
            self.recipients = recipients
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Reply.Create
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email/sending/suppressions/bulk"
        HTTP.Body.json(CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var items: [CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Request.Create.Items]

        public init(items: [CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Request.Create.Items]) {
            self.items = items
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk {
    public enum Reply {}
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [JSON]
        public var result: CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Reply.Create.Result
        public var success: Bool

        public init(errors: [JSON], messages: [JSON], result: CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Reply.Create.Result, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var note: String?
        public var scope: Cloudflare.Scope?

        public init(email: String, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, note: String? = nil, scope: Cloudflare.Scope? = nil) {
            self.email = email
            self.expiresAt = expiresAt
            self.note = note
            self.scope = scope
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Reply.Create.Result.Items.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "processed": .processed
            case "invalid": .invalid
            case "error": .error
            case "skipped": .skipped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .processed: "processed"
        case .invalid: "invalid"
        case .error: "error"
        case .skipped: "skipped"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Reply.Create.Result.Items {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case processed
        case invalid
        case error
        case skipped
        case other(String)
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Reply.Create.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public var status: CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Reply.Create.Result.Items.Status
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var error: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var scope: Cloudflare.Scope?

        public init(
            index: Int64,
            status: CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Reply.Create.Result.Items.Status,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            error: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            scope: Cloudflare.Scope? = nil
        ) {
            self.index = index
            self.status = status
            self.email = email
            self.error = error
            self.id = id
            self.scope = scope
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var deduplicated: Int64
        public var errors: Int64
        public var invalid: Int64
        public var items: [CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Reply.Create.Result.Items]
        public var processed: Int64
        public var skipped: Int64
        public var total: Int64

        public init(
            deduplicated: Int64,
            errors: Int64,
            invalid: Int64,
            items: [CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Reply.Create.Result.Items],
            processed: Int64,
            skipped: Int64,
            total: Int64
        ) {
            self.deduplicated = deduplicated
            self.errors = errors
            self.invalid = invalid
            self.items = items
            self.processed = processed
            self.skipped = skipped
            self.total = total
        }
    }
}
