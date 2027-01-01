public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts6.Accounts.EmailSecurity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            var monthlyReport: CloudflareContracts6.Accounts.EmailSecurity.Analytics.MonthlyReport { get }
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Analytics: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                jobId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Messages.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Messages.Reply.List
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Messages: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Messages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email-security/investigate/bulk"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "messages"
        HTTP.Query.form(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Messages.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Messages.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Messages.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Messages {
    public enum Request {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var status: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Messages.Request.ListQuery.Status?

        public init(page: Int64? = nil, perPage: Int64? = nil, status: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Messages.Request.ListQuery.Status? = nil) {
            self.page = page
            self.perPage = perPage
            self.status = status
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Messages {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Messages.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Messages.Reply.List.Success
        public var result: [Cloudflare.EmailSecurityBulkActionMessageDetail]
        public var resultInfo: Cloudflare.EmailSecurityCursorResultInfo

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.EmailSecurityBulkActionMessageDetail], resultInfo: Cloudflare.EmailSecurityCursorResultInfo) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Messages.Reply.List.Success,
            result: [Cloudflare.EmailSecurityBulkActionMessageDetail],
            resultInfo: Cloudflare.EmailSecurityCursorResultInfo
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Messages.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Messages.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending = "PENDING"
        case processing = "PROCESSING"
        case completed = "COMPLETED"
        case failed = "FAILED"
        case cancelled = "CANCELLED"
        case skipped = "SKIPPED"
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Messages.Reply.List.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Messages.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            var messages: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Messages { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Create
            func get(accountId: String, jobId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Get
            func delete(accountId: String, jobId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Delete
            func cancel(accountId: String, jobId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Cancel
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email-security/investigate/bulk"
        HTTP.Query.form(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email-security/investigate/bulk"
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email-security/investigate/bulk"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "email-security/investigate/bulk"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email-security/investigate/bulk"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "cancel"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Cancel.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Cancel.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk {
    public enum Request {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var actionType: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.ListQuery.ActionType?
        public var status: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.ListQuery.Status?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            actionType: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.ListQuery.ActionType? = nil,
            status: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.ListQuery.Status? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.actionType = actionType
            self.status = status
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var action: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.Create.Action
        public var searchParams: Cloudflare.EmailSecurityBulkSearchParams
        public var comment: String?
        public var destination: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.Create.Destination?
        public var expectedDisposition: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.Create.ExpectedDisposition?

        public init(
            action: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.Create.Action,
            searchParams: Cloudflare.EmailSecurityBulkSearchParams,
            comment: String? = nil,
            destination: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.Create.Destination? = nil,
            expectedDisposition: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.Create.ExpectedDisposition? = nil
        ) {
            self.action = action
            self.searchParams = searchParams
            self.comment = comment
            self.destination = destination
            self.expectedDisposition = expectedDisposition
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.List.Success
        public var result: [Cloudflare.EmailSecurityBulkJobDetail]
        public var resultInfo: Cloudflare.EmailSecurityCursorResultInfo

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.EmailSecurityBulkJobDetail], resultInfo: Cloudflare.EmailSecurityCursorResultInfo) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.List.Success,
            result: [Cloudflare.EmailSecurityBulkJobDetail],
            resultInfo: Cloudflare.EmailSecurityCursorResultInfo
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Create.Success
        public var result: Cloudflare.EmailSecurityBulkJobDetail

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityBulkJobDetail) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Create.Success,
            result: Cloudflare.EmailSecurityBulkJobDetail
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Get.Success
        public var result: Cloudflare.EmailSecurityBulkJobDetail

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityBulkJobDetail) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Get.Success,
            result: Cloudflare.EmailSecurityBulkJobDetail
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Delete.Success
        public var result: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Delete.Result

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Delete.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Delete.Success,
            result: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Delete.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Cancel.Success
        public var result: Cloudflare.EmailSecurityBulkJobDetail

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityBulkJobDetail) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Cancel.Success,
            result: Cloudflare.EmailSecurityBulkJobDetail
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.ListQuery.ActionType {
    public var description: String { rawValue }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.ListQuery {
    public enum ActionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case move = "MOVE"
        case release = "RELEASE"
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending = "PENDING"
        case discovering = "DISCOVERING"
        case processing = "PROCESSING"
        case completed = "COMPLETED"
        case failed = "FAILED"
        case cancelled = "CANCELLED"
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.List.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.Create.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MOVE": .move
            case "RELEASE": .release
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .move: "MOVE"
        case .release: "RELEASE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.Create.Destination {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Inbox": .inbox
            case "JunkEmail": .junkEmail
            case "DeletedItems": .deletedItems
            case "RecoverableItemsDeletions": .recoverableItemsDeletions
            case "RecoverableItemsPurges": .recoverableItemsPurges
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inbox: "Inbox"
        case .junkEmail: "JunkEmail"
        case .deletedItems: "DeletedItems"
        case .recoverableItemsDeletions: "RecoverableItemsDeletions"
        case .recoverableItemsPurges: "RecoverableItemsPurges"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.Create.ExpectedDisposition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MALICIOUS": .malicious
            case "MALICIOUS-BEC": .maliciousBec
            case "SUSPICIOUS": .suspicious
            case "SPOOF": .spoof
            case "SPAM": .spam
            case "BULK": .bulk
            case "ENCRYPTED": .encrypted
            case "EXTERNAL": .external
            case "UNKNOWN": .unknown
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .malicious: "MALICIOUS"
        case .maliciousBec: "MALICIOUS-BEC"
        case .suspicious: "SUSPICIOUS"
        case .spoof: "SPOOF"
        case .spam: "SPAM"
        case .bulk: "BULK"
        case .encrypted: "ENCRYPTED"
        case .external: "EXTERNAL"
        case .unknown: "UNKNOWN"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.Create {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case move
        case release
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.Create {
    public enum Destination: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inbox
        case junkEmail
        case deletedItems
        case recoverableItemsDeletions
        case recoverableItemsPurges
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Request.Create {
    public enum ExpectedDisposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case malicious
        case maliciousBec
        case suspicious
        case spoof
        case spam
        case bulk
        case encrypted
        case external
        case unknown
        case none
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Create.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Get.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Delete.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Cancel.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Reply.Cancel {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
