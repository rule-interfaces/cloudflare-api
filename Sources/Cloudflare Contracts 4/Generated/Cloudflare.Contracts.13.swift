public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Categories: Categories.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Categories.Reply.Get
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Categories: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Categories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/categories"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Categories.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Categories.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Categories {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Categories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Categories.Reply.Get.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Categories.Reply.Get.Success

        public init(errors: [Cloudflare.Errors5], result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Categories.Reply.Get.Result) {
            self.errors = errors
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Categories.Reply.Get.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Categories.Reply.Get.Success
        ) {
            self.errors = errors
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Categories.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Categories: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String

        public init(description: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String) {
            self.description = description
            self.id = id
            self.name = name
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Categories.Reply.Get.Success {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Categories.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var categories: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Categories.Reply.Get.Result.Categories]

        public init(categories: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Categories.Reply.Get.Result.Categories]) {
            self.categories = categories
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Categories.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Poll: Poll.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ query: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Request.CreateQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Reply.Create
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/feeds/poll"
        HTTP.Query.form(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Request.CreateQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var feedId: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Request.CreateQuery.FeedId?

        public init(feedId: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Request.CreateQuery.FeedId? = nil) {
            self.feedId = feedId
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Reply.Create.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Reply.Create.Success

        public init(errors: [Cloudflare.Errors5], result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Reply.Create.Result) {
            self.errors = errors
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Reply.Create.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Reply.Create.Success
        ) {
            self.errors = errors
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Request.CreateQuery.FeedId {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(String.fields, node) { return .all(value) }
                if let value = Cloudflare.read(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.fields, node) { return .uuid(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .all(let value): try String.fields.serialize(value, into: &node)
                case .uuid(let value): try Coder::Coder.Text<IETF.RFC.`9562`.UUID>.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Request.CreateQuery {
    public indirect enum FeedId: Hashable, Sendable, Form.Coded {
        case uuid(Coder::Coder.Text<IETF.RFC.`9562`.UUID>)
        case all(String)
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Reply.Create.Result.Feeds.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workflow_created": .workflowCreated
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workflowCreated: "workflow_created"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Reply.Create.Result.Feeds {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workflowCreated
        case error
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Reply.Create.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Feeds: Hashable, Sendable, JSON.Coded {
        public var feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Reply.Create.Result.Feeds.Status
        public var workflowId: String
        public var feedEnabled: Bool?

        public init(
            feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            status: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Reply.Create.Result.Feeds.Status,
            workflowId: String,
            feedEnabled: Bool? = nil
        ) {
            self.feedId = feedId
            self.status = status
            self.workflowId = workflowId
            self.feedEnabled = feedEnabled
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Reply.Create.Success {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var errors: Double
        public var feeds: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Reply.Create.Result.Feeds]
        public var triggered: Double

        public init(errors: Double, feeds: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Reply.Create.Result.Feeds], triggered: Double) {
            self.errors = errors
            self.feeds = feeds
            self.triggered = triggered
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Raw: Raw.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Raw.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> String
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Raw: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Raw.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/feeds"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "raw"
        HTTP.Query.form(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Raw.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Raw {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Raw.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var format: String?

        public init(format: String? = nil) {
            self.format = format
        }
    }
}
