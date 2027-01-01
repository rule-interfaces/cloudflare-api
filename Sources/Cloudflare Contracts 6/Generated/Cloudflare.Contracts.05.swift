public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trace: Trace.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, investigateId: String) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Trace.Reply.Get
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Trace: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Trace.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/email-security/investigate/bulk/{}")
        "client/v4/accounts"
        \.accountId
        "email-security/investigate"
        \.investigateId
        "trace"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Investigate.Trace.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Trace.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Trace {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Trace.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Trace.Reply.Get.Success
        public var result: Cloudflare.EmailSecurityMessageTrace

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityMessageTrace) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Trace.Reply.Get.Success,
            result: Cloudflare.EmailSecurityMessageTrace
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Trace.Reply.Get.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Trace.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Investigate: Investigate.Interface, Sendable {
        public protocol Interface {
            var bulk: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk { get }
            var move: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move { get }
            var preview: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview { get }
            var release: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Release { get }
            var actionLog: CloudflareContracts6.Accounts.EmailSecurity.Investigate.ActionLog { get }
            var detections: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Detections { get }
            var raw: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Raw { get }
            var trace: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Trace { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.ListQuery
            ) async throws(Cloudflare.Failure)
                -> HTTP.Reply.Message<CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.ListHeaders, CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.ListReply>
            func get(
                accountId: String,
                investigateId: String,
                _ query: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.Get
            func moveInvestigateId(
                accountId: String,
                investigateId: String,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.MoveInvestigateId
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.MoveInvestigateId
            func reclassify(
                accountId: String,
                investigateId: String,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.Reclassify
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.Reclassify
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email-security/investigate"
        HTTP.Query.form(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.ListHeaders>,
                HTTP.Reply.Cases<CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.ListReply>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.ListHeaders.self),
                CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.ListReply.coder
            ),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/email-security/investigate/bulk")
        "client/v4/accounts"
        \.accountId
        "email-security/investigate"
        \.investigateId
        HTTP.Query.form(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.MoveInvestigateId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email-security/investigate"
        \.investigateId
        "move"
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.MoveInvestigateId.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.MoveInvestigateId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.MoveInvestigateId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reclassify: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email-security/investigate"
        \.investigateId
        "reclassify"
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.Reclassify.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.Reclassify.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.Reclassify.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate {
    public enum Request {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var query: String?
        public var detectionsOnly: Bool?
        public var finalDisposition: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.ListQuery.FinalDisposition?
        public var metric: String?
        public var messageAction: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.ListQuery.MessageAction?
        public var recipient: String?
        public var sender: String?
        public var smtpHeloIp: String?
        public var alertId: String?
        public var domain: String?
        public var messageId: String?
        public var subject: String?
        public var deliveryStatus: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.ListQuery.DeliveryStatus?
        public var cursor: String?
        public var perPage: Int64?
        public var page: Int64?

        public init(
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            query: String? = nil,
            detectionsOnly: Bool? = nil,
            finalDisposition: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.ListQuery.FinalDisposition? = nil,
            metric: String? = nil,
            messageAction: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.ListQuery.MessageAction? = nil,
            recipient: String? = nil,
            sender: String? = nil,
            smtpHeloIp: String? = nil,
            alertId: String? = nil,
            domain: String? = nil,
            messageId: String? = nil,
            subject: String? = nil,
            deliveryStatus: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.ListQuery.DeliveryStatus? = nil,
            cursor: String? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil
        ) {
            self.start = start
            self.end = end
            self.query = query
            self.detectionsOnly = detectionsOnly
            self.finalDisposition = finalDisposition
            self.metric = metric
            self.messageAction = messageAction
            self.recipient = recipient
            self.sender = sender
            self.smtpHeloIp = smtpHeloIp
            self.alertId = alertId
            self.domain = domain
            self.messageId = messageId
            self.subject = subject
            self.deliveryStatus = deliveryStatus
            self.cursor = cursor
            self.perPage = perPage
            self.page = page
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var submission: Bool?

        public init(submission: Bool? = nil) {
            self.submission = submission
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoveInvestigateId: Hashable, Sendable, JSON.Coded {
        public var destination: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.MoveInvestigateId.Destination
        public var expectedDisposition: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.MoveInvestigateId.ExpectedDisposition?

        public init(
            destination: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.MoveInvestigateId.Destination,
            expectedDisposition: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.MoveInvestigateId.ExpectedDisposition? = nil
        ) {
            self.destination = destination
            self.expectedDisposition = expectedDisposition
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reclassify: Hashable, Sendable, JSON.Coded {
        public var expectedDisposition: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.Reclassify.ExpectedDisposition
        public var emlContent: String?
        public var escalatedSubmissionId: String?

        public init(
            expectedDisposition: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.Reclassify.ExpectedDisposition,
            emlContent: String? = nil,
            escalatedSubmissionId: String? = nil
        ) {
            self.expectedDisposition = expectedDisposition
            self.emlContent = emlContent
            self.escalatedSubmissionId = escalatedSubmissionId
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.List.Success
        public var result: [Cloudflare.EmailSecurityMessageDetails]
        public var resultInfo: Cloudflare.EmailSecurityCursorResultInfo

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.EmailSecurityMessageDetails], resultInfo: Cloudflare.EmailSecurityCursorResultInfo) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.List.Success,
            result: [Cloudflare.EmailSecurityMessageDetails],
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

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAccepted: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.ListAccepted.Success
        public var result: [String]
        public var resultInfo: Cloudflare.EmailSecurityCursorResultInfo

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [String], resultInfo: Cloudflare.EmailSecurityCursorResultInfo) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.ListAccepted.Success,
            result: [String],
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

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply {
    public enum ListReply: Hashable, Sendable {
        case ok(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.List)
        case accepted(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.ListAccepted)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.Get.Success
        public var result: Cloudflare.EmailSecurityMessageDetails

        @inline(never)
        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityMessageDetails) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.Get.Success,
            result: Cloudflare.EmailSecurityMessageDetails
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoveInvestigateId: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.MoveInvestigateId.Success
        public var result: [Cloudflare.EmailSecurityMoveResponseItem]

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.EmailSecurityMoveResponseItem]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.MoveInvestigateId.Success,
            result: [Cloudflare.EmailSecurityMoveResponseItem]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reclassify: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.Reclassify.Success
        public var result: JSON

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.Reclassify.Success, result: JSON) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.ListQuery.FinalDisposition {
    public var description: String { rawValue }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.ListQuery.MessageAction {
    public var description: String { rawValue }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.ListQuery.DeliveryStatus {
    public var description: String { rawValue }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.ListQuery {
    public enum FinalDisposition: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case malicious = "MALICIOUS"
        case suspicious = "SUSPICIOUS"
        case spoof = "SPOOF"
        case spam = "SPAM"
        case bulk = "BULK"
        case none = "NONE"
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.ListQuery {
    public enum MessageAction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case preview = "PREVIEW"
        case quarantineReleased = "QUARANTINE_RELEASED"
        case moved = "MOVED"
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.ListQuery {
    public enum DeliveryStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case delivered
        case moved
        case quarantined
        case rejected
        case deferred
        case bounced
        case queued
        case moveFailed = "move_failed"
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.ListHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.List.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.ListAccepted.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.ListAccepted {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.ListReply {
    static var coder: HTTP.Reply.Cases<CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.ListReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.List.coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.ListAccepted.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.ListReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.List.coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.ListAccepted.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.Get.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.MoveInvestigateId.Destination {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.MoveInvestigateId.ExpectedDisposition {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.MoveInvestigateId {
    public enum Destination: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inbox
        case junkEmail
        case deletedItems
        case recoverableItemsDeletions
        case recoverableItemsPurges
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.MoveInvestigateId {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.MoveInvestigateId.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.MoveInvestigateId {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.Reclassify.ExpectedDisposition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "BULK": .bulk
            case "MALICIOUS": .malicious
            case "SPAM": .spam
            case "SPOOF": .spoof
            case "SUSPICIOUS": .suspicious
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .bulk: "BULK"
        case .malicious: "MALICIOUS"
        case .spam: "SPAM"
        case .spoof: "SPOOF"
        case .suspicious: "SUSPICIOUS"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.Reclassify {
    public enum ExpectedDisposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case bulk
        case malicious
        case spam
        case spoof
        case suspicious
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.Reclassify.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.Reclassify {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
