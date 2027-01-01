public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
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

extension CloudflareContracts43.Feedback {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Send: Send.Interface, Sendable {
        public protocol Interface {
            func create(_ request: CloudflareContracts43.Feedback.Send.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.FeedbackFeedbackReceipt
        }
    }
}

extension CloudflareContracts43.Feedback.Send: HTTP.Interface {}

extension CloudflareContracts43.Feedback.Send.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/feedback/send"
        HTTP.Body.json(CloudflareContracts43.Feedback.Send.Request.Create.self)
    }
}

extension CloudflareContracts43.Feedback.Send {
    public enum Request {}
}

extension CloudflareContracts43.Feedback.Send.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var schemaVersion: Int64
        public var submissionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var actual: String?
        public var agent: Cloudflare.FeedbackFeedbackAgent?
        public var attempted: String?
        public var client: Cloudflare.FeedbackFeedbackClient?
        public var command: String?
        public var expected: String?
        public var fields: [String: String]?
        public var impact: CloudflareContracts43.Feedback.Send.Request.Create.Impact?
        public var message: String?
        public var product: String?
        public var rating: Int64?
        public var sentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sentiment: CloudflareContracts43.Feedback.Send.Request.Create.Sentiment?
        public var suggestion: String?
        public var task: String?
        public var type: CloudflareContracts43.Feedback.Send.Request.Create.TypeValue?

        @inline(never)
        public init(
            schemaVersion: Int64,
            submissionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            actual: String? = nil,
            agent: Cloudflare.FeedbackFeedbackAgent? = nil,
            attempted: String? = nil,
            client: Cloudflare.FeedbackFeedbackClient? = nil,
            command: String? = nil,
            expected: String? = nil,
            fields: [String: String]? = nil,
            impact: CloudflareContracts43.Feedback.Send.Request.Create.Impact? = nil,
            message: String? = nil,
            product: String? = nil,
            rating: Int64? = nil,
            sentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sentiment: CloudflareContracts43.Feedback.Send.Request.Create.Sentiment? = nil,
            suggestion: String? = nil,
            task: String? = nil,
            type: CloudflareContracts43.Feedback.Send.Request.Create.TypeValue? = nil
        ) {
            self.schemaVersion = schemaVersion
            self.submissionId = submissionId
            self.actual = actual
            self.agent = agent
            self.attempted = attempted
            self.client = client
            self.command = command
            self.expected = expected
            self.fields = fields
            self.impact = impact
            self.message = message
            self.product = product
            self.rating = rating
            self.sentAt = sentAt
            self.sentiment = sentiment
            self.suggestion = suggestion
            self.task = task
            self.type = type
        }
    }
}

extension CloudflareContracts43.Feedback.Send.Request.Create.Impact {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "blocked": .blocked
            case "worked_around": .workedAround
            case "friction": .friction
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocked: "blocked"
        case .workedAround: "worked_around"
        case .friction: "friction"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts43.Feedback.Send.Request.Create.Sentiment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "positive": .positive
            case "neutral": .neutral
            case "negative": .negative
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .positive: "positive"
        case .neutral: "neutral"
        case .negative: "negative"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts43.Feedback.Send.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bug": .bug
            case "friction": .friction
            case "feature": .feature
            case "docs": .docs
            case "praise": .praise
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bug: "bug"
        case .friction: "friction"
        case .feature: "feature"
        case .docs: "docs"
        case .praise: "praise"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension CloudflareContracts43.Feedback.Send.Request.Create {
    public enum Impact: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case workedAround
        case friction
        case none
        case other(String)
    }
}

extension CloudflareContracts43.Feedback.Send.Request.Create {
    public enum Sentiment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case positive
        case neutral
        case negative
        case other(String)
    }
}

extension CloudflareContracts43.Feedback.Send.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bug
        case friction
        case feature
        case docs
        case praise
        case other
        case otherValue(String)
    }
}

extension CloudflareContracts43 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Feedback: Feedback.Interface, Sendable {
        public protocol Interface {
            var diagnosis: CloudflareContracts43.Feedback.Diagnosis { get }
            var send: CloudflareContracts43.Feedback.Send { get }
        }
    }
}

extension CloudflareContracts43.Feedback: HTTP.Interface {}

extension CloudflareContracts43.Internal {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Submit: Submit.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts43.Internal.Submit: HTTP.Interface {}

extension CloudflareContracts43.Internal.Submit.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/internal/submit"
    }
}

extension CloudflareContracts43 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Internal: Internal.Interface, Sendable {
        public protocol Interface {
            var submit: CloudflareContracts43.Internal.Submit { get }
        }
    }
}

extension CloudflareContracts43.Internal: HTTP.Interface {}

extension CloudflareContracts43 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ips: Ips.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts43.Ips.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts43.Ips.Reply.Get
        }
    }
}

extension CloudflareContracts43.Ips: HTTP.Interface {}

extension CloudflareContracts43.Ips.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/ips"
        HTTP.Query.form(CloudflareContracts43.Ips.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts43.Ips.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts43.Ips.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Ips {
    public enum Request {}
}

extension CloudflareContracts43.Ips.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var networks: String?

        public init(networks: String? = nil) {
            self.networks = networks
        }
    }
}

extension CloudflareContracts43.Ips {
    public enum Reply {}
}

extension CloudflareContracts43.Ips.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts43.Ips.Reply.Get.Success
        public var result: CloudflareContracts43.Ips.Reply.Get.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: CloudflareContracts43.Ips.Reply.Get.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts43.Ips.Reply.Get.Success, result: CloudflareContracts43.Ips.Reply.Get.Result?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts43.Ips.Reply.Get.Success {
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

extension CloudflareContracts43.Ips.Reply.Get.Result {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .publicIpIps(try Cloudflare.PublicIpIps.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .publicIpIpsJdcloud(try Cloudflare.PublicIpIpsJdcloud.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .publicIpIps(let value): try Cloudflare.PublicIpIps.coder.json(value)
                case .publicIpIpsJdcloud(let value): try Cloudflare.PublicIpIpsJdcloud.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts43.Ips.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts43.Ips.Reply.Get {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case publicIpIps(Cloudflare.PublicIpIps)
        indirect case publicIpIpsJdcloud(Cloudflare.PublicIpIpsJdcloud)
        case other(JSON)
    }
}

extension CloudflareContracts43 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Live: Live.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts43.Live: HTTP.Interface {}

extension CloudflareContracts43.Live.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/live"
    }
}
