public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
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
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts17.Accounts.D1.Database.TimeTravel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Restore: Restore.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                databaseId: String,
                _ query: CloudflareContracts17.Accounts.D1.Database.TimeTravel.Restore.Request.CreateQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Database.TimeTravel.Restore.Reply.Create
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.TimeTravel.Restore: HTTP.Interface {}

extension CloudflareContracts17.Accounts.D1.Database.TimeTravel.Restore.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "d1/database"
        \.databaseId
        "time_travel/restore"
        HTTP.Query.form(CloudflareContracts17.Accounts.D1.Database.TimeTravel.Restore.Request.CreateQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts17.Accounts.D1.Database.TimeTravel.Restore.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts17.Accounts.D1.Database.TimeTravel.Restore.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.D1.Database.TimeTravel.Restore {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.D1.Database.TimeTravel.Restore.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var bookmark: String?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(bookmark: String? = nil, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.bookmark = bookmark
            self.timestamp = timestamp
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.TimeTravel.Restore {
    public enum Reply {}
}

extension CloudflareContracts17.Accounts.D1.Database.TimeTravel.Restore.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts17.Accounts.D1.Database.TimeTravel.Restore.Reply.Create.Success
        public var result: Cloudflare.D1TimeTravelRestoreResponse

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.D1TimeTravelRestoreResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts17.Accounts.D1.Database.TimeTravel.Restore.Reply.Create.Success,
            result: Cloudflare.D1TimeTravelRestoreResponse
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.TimeTravel.Restore.Reply.Create.Success {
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

extension CloudflareContracts17.Accounts.D1.Database.TimeTravel.Restore.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts17.Accounts.D1.Database {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeTravel: TimeTravel.Interface, Sendable {
        public protocol Interface {
            var bookmark: CloudflareContracts17.Accounts.D1.Database.TimeTravel.Bookmark { get }
            var restore: CloudflareContracts17.Accounts.D1.Database.TimeTravel.Restore { get }
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Database.TimeTravel: HTTP.Interface {}
