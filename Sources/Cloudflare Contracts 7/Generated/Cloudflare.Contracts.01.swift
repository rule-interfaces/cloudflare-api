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
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts7.Accounts.EmailSecurity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Submissions: Submissions.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts7.Accounts.EmailSecurity.Submissions.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.CreateBody
            ) async throws(Cloudflare.Failure) -> CloudflareContracts7.Accounts.EmailSecurity.Submissions.Reply.Create
        }
    }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions: HTTP.Interface {}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email-security/submissions"
        HTTP.Query.form(CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts7.Accounts.EmailSecurity.Submissions.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts7.Accounts.EmailSecurity.Submissions.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email-security/submissions"
        HTTP.Body.json(CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.CreateBody.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts7.Accounts.EmailSecurity.Submissions.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts7.Accounts.EmailSecurity.Submissions.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions {
    public enum Request {}
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var type: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery.TypeValue?
        public var submissionId: String?
        public var originalDisposition: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery.OriginalDisposition?
        public var requestedDisposition: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery.RequestedDisposition?
        public var outcomeDisposition: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery.OutcomeDisposition?
        public var status: String?
        public var query: String?
        public var escalatedFromUser: Bool?
        public var order: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery.Order?
        public var direction: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery.Direction?
        public var page: Int64?
        public var perPage: Int64?

        public init(
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            type: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery.TypeValue? = nil,
            submissionId: String? = nil,
            originalDisposition: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery.OriginalDisposition? = nil,
            requestedDisposition: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery.RequestedDisposition? = nil,
            outcomeDisposition: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery.OutcomeDisposition? = nil,
            status: String? = nil,
            query: String? = nil,
            escalatedFromUser: Bool? = nil,
            order: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery.Direction? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil
        ) {
            self.start = start
            self.end = end
            self.type = type
            self.submissionId = submissionId
            self.originalDisposition = originalDisposition
            self.requestedDisposition = requestedDisposition
            self.outcomeDisposition = outcomeDisposition
            self.status = status
            self.query = query
            self.escalatedFromUser = escalatedFromUser
            self.order = order
            self.direction = direction
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case reclassification(CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.CreateBody.Reclassification)
        indirect case missedDetection(CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.CreateBody.MissedDetection)
        case other(JSON)
    }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions {
    public enum Reply {}
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo3?
        public var result: [Cloudflare.EmailSecuritySubmission]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo3? = nil, result: [Cloudflare.EmailSecuritySubmission]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Reply.List.Success,
            resultInfo: Cloudflare.ResultInfo3?,
            result: [Cloudflare.EmailSecuritySubmission]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Reply.Create.Success
        public var result: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Reply.Create.Result

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Reply.Create.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Reply.Create.Success,
            result: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Reply.Create.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery.OriginalDisposition {
    public var description: String { rawValue }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery.RequestedDisposition {
    public var description: String { rawValue }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery.OutcomeDisposition {
    public var description: String { rawValue }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case team = "TEAM"
        case user = "USER"
    }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery {
    public enum OriginalDisposition: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case malicious = "MALICIOUS"
        case suspicious = "SUSPICIOUS"
        case spoof = "SPOOF"
        case spam = "SPAM"
        case bulk = "BULK"
        case none = "NONE"
    }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery {
    public enum RequestedDisposition: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case malicious = "MALICIOUS"
        case suspicious = "SUSPICIOUS"
        case spoof = "SPOOF"
        case spam = "SPAM"
        case bulk = "BULK"
        case none = "NONE"
    }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery {
    public enum OutcomeDisposition: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case malicious = "MALICIOUS"
        case suspicious = "SUSPICIOUS"
        case spoof = "SPOOF"
        case spam = "SPAM"
        case bulk = "BULK"
        case none = "NONE"
    }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case submissionId = "submission_id"
        case subject
        case originalDisposition = "original_disposition"
        case requestedDisposition = "requested_disposition"
        case outcomeDisposition = "outcome_disposition"
        case requestedAt = "requested_at"
    }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Reply.List.Success {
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

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.CreateBody.Reclassification.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.CreateBody.Reclassification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reclassification
    }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.CreateBody.MissedDetection.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.CreateBody.MissedDetection {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case missedDetection = "missed_detection"
    }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.CreateBody {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("reclassification") {
                    return .reclassification(try CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.CreateBody.Reclassification.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("missed_detection") {
                    return .missedDetection(try CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.CreateBody.MissedDetection.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .reclassification(let value): try CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.CreateBody.Reclassification.coder.json(value)
                case .missedDetection(let value): try CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.CreateBody.MissedDetection.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reclassification: Hashable, Sendable, JSON.Coded {
        public var messages: [Cloudflare.EmailSecurityReclassificationSubmission]
        public let type: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.CreateBody.Reclassification.TypeValue

        public init(messages: [Cloudflare.EmailSecurityReclassificationSubmission]) {
            self.messages = messages
            self.type = .reclassification
        }

        private init(messages: [Cloudflare.EmailSecurityReclassificationSubmission], type: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.CreateBody.Reclassification.TypeValue) {
            self.messages = messages
            self.type = type
        }
    }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MissedDetection: Hashable, Sendable, JSON.Coded {
        public var messages: [Cloudflare.EmailSecurityMissedDetectionSubmission]
        public let type: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.CreateBody.MissedDetection.TypeValue

        public init(messages: [Cloudflare.EmailSecurityMissedDetectionSubmission]) {
            self.messages = messages
            self.type = .missedDetection
        }

        private init(messages: [Cloudflare.EmailSecurityMissedDetectionSubmission], type: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.CreateBody.MissedDetection.TypeValue) {
            self.messages = messages
            self.type = type
        }
    }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Reply.Create.Success {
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

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts7.Accounts.EmailSecurity.Submissions.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var results: [Cloudflare.EmailSecuritySubmissionResult]

        public init(results: [Cloudflare.EmailSecuritySubmissionResult]) {
            self.results = results
        }
    }
}
