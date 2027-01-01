public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts25.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Queues: Queues.Interface, Sendable {
        public protocol Interface {
            var consumers: CloudflareContracts25.Accounts.Queues.Consumers { get }
            var messages: CloudflareContracts25.Accounts.Queues.Messages { get }
            var metrics: CloudflareContracts25.Accounts.Queues.Metrics { get }
            var purge: CloudflareContracts25.Accounts.Queues.Purge { get }
            func list(accountId: String, _ query: CloudflareContracts25.Accounts.Queues.Request.ListQuery) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Reply.List
            func create(accountId: String, _ request: CloudflareContracts25.Accounts.Queues.Request.Create) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Reply.Create
            func get(accountId: String, queueId: String) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Reply.Get
            func replace(
                accountId: String,
                queueId: String,
                _ request: CloudflareContracts25.Accounts.Queues.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Reply.Replace
            func update(
                accountId: String,
                queueId: String,
                _ request: CloudflareContracts25.Accounts.Queues.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Reply.Update
            func delete(accountId: String, queueId: String) async throws(Cloudflare.Failure) -> Cloudflare.MqApiV4Success
        }
    }
}

extension CloudflareContracts25.Accounts.Queues: HTTP.Interface {}

extension CloudflareContracts25.Accounts.Queues.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "queues"
        HTTP.Query.form(CloudflareContracts25.Accounts.Queues.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.Queues.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.Queues.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.Queues.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "queues"
        HTTP.Body.json(CloudflareContracts25.Accounts.Queues.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.Queues.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.Queues.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.Queues.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "queues"
        \.queueId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.Queues.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.Queues.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.Queues.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "queues"
        \.queueId
        HTTP.Body.json(CloudflareContracts25.Accounts.Queues.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.Queues.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.Queues.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.Queues.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "queues"
        \.queueId
        HTTP.Body.json(CloudflareContracts25.Accounts.Queues.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.Queues.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.Queues.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.Queues.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "queues"
        \.queueId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MqApiV4Success.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MqApiV4Success.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.Queues {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.Queues.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var name: [String]?

        public init(page: Int64? = nil, perPage: Int64? = nil, name: [String]? = nil) {
            self.page = page
            self.perPage = perPage
            self.name = name
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var queueName: String
        public var jurisdiction: CloudflareContracts25.Accounts.Queues.Request.Create.Jurisdiction?
        public var settings: CloudflareContracts25.Accounts.Queues.Request.Create.Settings?

        public init(
            queueName: String,
            jurisdiction: CloudflareContracts25.Accounts.Queues.Request.Create.Jurisdiction? = nil,
            settings: CloudflareContracts25.Accounts.Queues.Request.Create.Settings? = nil
        ) {
            self.queueName = queueName
            self.jurisdiction = jurisdiction
            self.settings = settings
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var consumers: [Cloudflare.MqConsumerResponse]?
        public var consumersTotalCount: Int64?
        public var createdOn: String?
        public var jurisdiction: CloudflareContracts25.Accounts.Queues.Request.Replace.Jurisdiction?
        public var modifiedOn: String?
        public var producers: [Cloudflare.MqProducer]?
        public var producersTotalCount: Int64?
        public var queueId: String?
        public var queueName: String?
        public var settings: CloudflareContracts25.Accounts.Queues.Request.Replace.Settings?

        public init(
            consumers: [Cloudflare.MqConsumerResponse]? = nil,
            consumersTotalCount: Int64? = nil,
            createdOn: String? = nil,
            jurisdiction: CloudflareContracts25.Accounts.Queues.Request.Replace.Jurisdiction? = nil,
            modifiedOn: String? = nil,
            producers: [Cloudflare.MqProducer]? = nil,
            producersTotalCount: Int64? = nil,
            queueId: String? = nil,
            queueName: String? = nil,
            settings: CloudflareContracts25.Accounts.Queues.Request.Replace.Settings? = nil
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

extension CloudflareContracts25.Accounts.Queues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var consumers: [Cloudflare.MqConsumerResponse]?
        public var consumersTotalCount: Int64?
        public var createdOn: String?
        public var jurisdiction: CloudflareContracts25.Accounts.Queues.Request.Update.Jurisdiction?
        public var modifiedOn: String?
        public var producers: [Cloudflare.MqProducer]?
        public var producersTotalCount: Int64?
        public var queueId: String?
        public var queueName: String?
        public var settings: CloudflareContracts25.Accounts.Queues.Request.Update.Settings?

        public init(
            consumers: [Cloudflare.MqConsumerResponse]? = nil,
            consumersTotalCount: Int64? = nil,
            createdOn: String? = nil,
            jurisdiction: CloudflareContracts25.Accounts.Queues.Request.Update.Jurisdiction? = nil,
            modifiedOn: String? = nil,
            producers: [Cloudflare.MqProducer]? = nil,
            producersTotalCount: Int64? = nil,
            queueId: String? = nil,
            queueName: String? = nil,
            settings: CloudflareContracts25.Accounts.Queues.Request.Update.Settings? = nil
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

extension CloudflareContracts25.Accounts.Queues {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.Queues.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: [Cloudflare.MqQueue]?
        public var resultInfo: Cloudflare.ResultInfo?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: [Cloudflare.MqQueue]? = nil, resultInfo: Cloudflare.ResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: Cloudflare.MqQueue?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: Cloudflare.MqQueue? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: Cloudflare.MqQueue?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: Cloudflare.MqQueue? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: CloudflareContracts25.Accounts.Queues.Reply.Replace.Result?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: CloudflareContracts25.Accounts.Queues.Reply.Replace.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: CloudflareContracts25.Accounts.Queues.Reply.Update.Result?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: CloudflareContracts25.Accounts.Queues.Reply.Update.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Request.Create.Jurisdiction {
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

extension CloudflareContracts25.Accounts.Queues.Request.Create {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case us
        case fedramp
        case other(String)
    }
}

extension CloudflareContracts25.Accounts.Queues.Request.Create {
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

extension CloudflareContracts25.Accounts.Queues.Request.Replace.Jurisdiction {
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

extension CloudflareContracts25.Accounts.Queues.Request.Replace {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case us
        case fedramp
        case other(String)
    }
}

extension CloudflareContracts25.Accounts.Queues.Request.Replace {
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

extension CloudflareContracts25.Accounts.Queues.Reply.Replace.Result.Jurisdiction {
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

extension CloudflareContracts25.Accounts.Queues.Reply.Replace.Result {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case us
        case fedramp
        case other(String)
    }
}

extension CloudflareContracts25.Accounts.Queues.Reply.Replace.Result {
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

extension CloudflareContracts25.Accounts.Queues.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var consumers: [Cloudflare.MqConsumerResponse]?
        public var consumersTotalCount: Int64?
        public var createdOn: String?
        public var jurisdiction: CloudflareContracts25.Accounts.Queues.Reply.Replace.Result.Jurisdiction?
        public var modifiedOn: String?
        public var producers: [Cloudflare.MqProducer]?
        public var producersTotalCount: Int64?
        public var queueId: String?
        public var queueName: String?
        public var settings: CloudflareContracts25.Accounts.Queues.Reply.Replace.Result.Settings?

        public init(
            consumers: [Cloudflare.MqConsumerResponse]? = nil,
            consumersTotalCount: Int64? = nil,
            createdOn: String? = nil,
            jurisdiction: CloudflareContracts25.Accounts.Queues.Reply.Replace.Result.Jurisdiction? = nil,
            modifiedOn: String? = nil,
            producers: [Cloudflare.MqProducer]? = nil,
            producersTotalCount: Int64? = nil,
            queueId: String? = nil,
            queueName: String? = nil,
            settings: CloudflareContracts25.Accounts.Queues.Reply.Replace.Result.Settings? = nil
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

extension CloudflareContracts25.Accounts.Queues.Request.Update.Jurisdiction {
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

extension CloudflareContracts25.Accounts.Queues.Request.Update {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case us
        case fedramp
        case other(String)
    }
}

extension CloudflareContracts25.Accounts.Queues.Request.Update {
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

extension CloudflareContracts25.Accounts.Queues.Reply.Update.Result.Jurisdiction {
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

extension CloudflareContracts25.Accounts.Queues.Reply.Update.Result {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case us
        case fedramp
        case other(String)
    }
}

extension CloudflareContracts25.Accounts.Queues.Reply.Update.Result {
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

extension CloudflareContracts25.Accounts.Queues.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var consumers: [Cloudflare.MqConsumerResponse]?
        public var consumersTotalCount: Int64?
        public var createdOn: String?
        public var jurisdiction: CloudflareContracts25.Accounts.Queues.Reply.Update.Result.Jurisdiction?
        public var modifiedOn: String?
        public var producers: [Cloudflare.MqProducer]?
        public var producersTotalCount: Int64?
        public var queueId: String?
        public var queueName: String?
        public var settings: CloudflareContracts25.Accounts.Queues.Reply.Update.Result.Settings?

        public init(
            consumers: [Cloudflare.MqConsumerResponse]? = nil,
            consumersTotalCount: Int64? = nil,
            createdOn: String? = nil,
            jurisdiction: CloudflareContracts25.Accounts.Queues.Reply.Update.Result.Jurisdiction? = nil,
            modifiedOn: String? = nil,
            producers: [Cloudflare.MqProducer]? = nil,
            producersTotalCount: Int64? = nil,
            queueId: String? = nil,
            queueName: String? = nil,
            settings: CloudflareContracts25.Accounts.Queues.Reply.Update.Result.Settings? = nil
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
