public import Async_Sequence
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_3
public import Cloudflare_Types_8
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts25.Accounts.Queues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            var ack: CloudflareContracts25.Accounts.Queues.Messages.Ack { get }
            var batch: CloudflareContracts25.Accounts.Queues.Messages.Batch { get }
            var extend: CloudflareContracts25.Accounts.Queues.Messages.Extend { get }
            var peek: CloudflareContracts25.Accounts.Queues.Messages.Peek { get }
            var preview: CloudflareContracts25.Accounts.Queues.Messages.Preview { get }
            var pull: CloudflareContracts25.Accounts.Queues.Messages.Pull { get }
            var purge: CloudflareContracts25.Accounts.Queues.Messages.Purge { get }
            func callAsFunction(
                accountId: String,
                queueId: String,
                _ request: CloudflareContracts25.Accounts.Queues.Messages.RequestValues.CallAsFunction
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Messages.Reply.CallAsFunction
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages: HTTP.Interface {}

extension CloudflareContracts25.Accounts.Queues.Messages.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "queues"
        \.queueId
        "messages"
        HTTP.Body.json(CloudflareContracts25.Accounts.Queues.Messages.RequestValues.CallAsFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.Queues.Messages.Reply.CallAsFunction.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.Queues.Messages.Reply.CallAsFunction.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages {
    public enum RequestValues {}
}

extension CloudflareContracts25.Accounts.Queues.Messages.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var delaySeconds: Int64?
        public var body: CloudflareContracts25.Accounts.Queues.Messages.RequestValues.CallAsFunction.Body?
        public var contentType: CloudflareContracts25.Accounts.Queues.Messages.RequestValues.CallAsFunction.ContentType?

        public init(
            delaySeconds: Int64? = nil,
            body: CloudflareContracts25.Accounts.Queues.Messages.RequestValues.CallAsFunction.Body? = nil,
            contentType: CloudflareContracts25.Accounts.Queues.Messages.RequestValues.CallAsFunction.ContentType? = nil
        ) {
            self.delaySeconds = delaySeconds
            self.body = body
            self.contentType = contentType
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.Queues.Messages.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: Cloudflare.Result42?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: Cloudflare.Result42? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.RequestValues.CallAsFunction.Body {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.RequestValues.CallAsFunction.ContentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "json": .json
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .json: "json"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.RequestValues.CallAsFunction {
    public enum Body: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.RequestValues.CallAsFunction {
    public enum ContentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case json
        case other(String)
    }
}

extension CloudflareContracts25.Accounts.Queues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            func getStream(accountId: String, queueId: String) async throws(Cloudflare.Failure) -> Async.Sequence.Witness<Cloudflare.MqQueueMetrics, Cloudflare.Failure>
            func get(accountId: String, queueId: String) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Metrics.Reply.Get
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Metrics: HTTP.Interface {}

extension CloudflareContracts25.Accounts.Queues.Metrics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "queues"
        \.queueId
        "metrics"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.Queues.Metrics.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.Queues.Metrics.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.Queues.Metrics.GetStream: HTTP.Streaming {
    public typealias Part = Cloudflare.MqQueueMetrics

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "queues"
        \.queueId
        "metrics"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
    }

    public static var stream: HTTP.Reply.Stream { .init(.events) }
}

extension CloudflareContracts25.Accounts.Queues.Metrics {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.Queues.Metrics.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: Cloudflare.MqQueueMetrics?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: Cloudflare.MqQueueMetrics? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.Queues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Purge: Purge.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, queueId: String) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Purge.Reply.Get
            func create(
                accountId: String,
                queueId: String,
                _ request: CloudflareContracts25.Accounts.Queues.Purge.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Purge.Reply.Create
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Purge: HTTP.Interface {}

extension CloudflareContracts25.Accounts.Queues.Purge.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "queues"
        \.queueId
        "purge"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.Queues.Purge.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.Queues.Purge.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.Queues.Purge.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "queues"
        \.queueId
        "purge"
        HTTP.Body.json(CloudflareContracts25.Accounts.Queues.Purge.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.Queues.Purge.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.Queues.Purge.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.Queues.Purge {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.Queues.Purge.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var deleteMessagesPermanently: Bool?

        public init(deleteMessagesPermanently: Bool? = nil) {
            self.deleteMessagesPermanently = deleteMessagesPermanently
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Purge {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.Queues.Purge.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: CloudflareContracts25.Accounts.Queues.Purge.Reply.Get.Result?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: CloudflareContracts25.Accounts.Queues.Purge.Reply.Get.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Purge.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: CloudflareContracts25.Accounts.Queues.Purge.Reply.Create.Result?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: CloudflareContracts25.Accounts.Queues.Purge.Reply.Create.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Purge.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var completed: String?
        public var startedAt: String?

        public init(completed: String? = nil, startedAt: String? = nil) {
            self.completed = completed
            self.startedAt = startedAt
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Purge.Reply.Create.Result.Jurisdiction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eu": .eu
            case "us": .us
            case "fedramp": .fedramp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eu: "eu"
        case .us: "us"
        case .fedramp: "fedramp"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Purge.Reply.Create.Result {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case us
        case fedramp
        case other(String)
    }
}

extension CloudflareContracts25.Accounts.Queues.Purge.Reply.Create.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var deliveryDelay: Int64?
        public var deliveryPaused: Bool?
        public var messageRetentionPeriod: Int64?

        public init(deliveryDelay: Int64? = nil, deliveryPaused: Bool? = nil, messageRetentionPeriod: Int64? = nil) {
            self.deliveryDelay = deliveryDelay
            self.deliveryPaused = deliveryPaused
            self.messageRetentionPeriod = messageRetentionPeriod
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Purge.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var consumers: [Cloudflare.MqConsumerResponse]?
        public var consumersTotalCount: Int64?
        public var createdOn: String?
        public var jurisdiction: CloudflareContracts25.Accounts.Queues.Purge.Reply.Create.Result.Jurisdiction?
        public var modifiedOn: String?
        public var producers: [Cloudflare.MqProducer]?
        public var producersTotalCount: Int64?
        public var queueId: String?
        public var queueName: String?
        public var settings: CloudflareContracts25.Accounts.Queues.Purge.Reply.Create.Result.Settings?

        public init(
            consumers: [Cloudflare.MqConsumerResponse]? = nil,
            consumersTotalCount: Int64? = nil,
            createdOn: String? = nil,
            jurisdiction: CloudflareContracts25.Accounts.Queues.Purge.Reply.Create.Result.Jurisdiction? = nil,
            modifiedOn: String? = nil,
            producers: [Cloudflare.MqProducer]? = nil,
            producersTotalCount: Int64? = nil,
            queueId: String? = nil,
            queueName: String? = nil,
            settings: CloudflareContracts25.Accounts.Queues.Purge.Reply.Create.Result.Settings? = nil
        ) {
            self.consumers = consumers
            self.consumersTotalCount = consumersTotalCount
            self.createdOn = createdOn
            self.jurisdiction = jurisdiction
            self.modifiedOn = modifiedOn
            self.producers = producers
            self.producersTotalCount = producersTotalCount
            self.queueId = queueId
            self.queueName = queueName
            self.settings = settings
        }
    }
}
