public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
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

extension CloudflareContracts19.Accounts.EventSubscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Reply.Create
            func get(accountId: String, subscriptionId: String) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Reply.Get
            func update(
                accountId: String,
                subscriptionId: String,
                _ request: CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Reply.Update
            func delete(accountId: String, subscriptionId: String) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Reply.Delete
        }
    }
}

extension CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions: HTTP.Interface {}

extension CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "event_subscriptions/subscriptions"
        HTTP.Query.form(CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "event_subscriptions/subscriptions"
        HTTP.Body.json(CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "event_subscriptions/subscriptions"
        \.subscriptionId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "event_subscriptions/subscriptions"
        \.subscriptionId
        HTTP.Body.json(CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "event_subscriptions/subscriptions"
        \.subscriptionId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var queueId: String?
        public var page: Int64?
        public var perPage: Int64?
        public var order: CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Request.ListQuery.Order?
        public var direction: CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Request.ListQuery.Direction?

        public init(
            queueId: String? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Request.ListQuery.Direction? = nil
        ) {
            self.queueId = queueId
            self.page = page
            self.perPage = perPage
            self.order = order
            self.direction = direction
        }
    }
}

extension CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var destination: Cloudflare.MqEventDestinationQueue?
        public var enabled: Bool?
        public var events: [String]?
        public var name: String?
        public var source: Cloudflare.MqEventSource?

        public init(destination: Cloudflare.MqEventDestinationQueue? = nil, enabled: Bool? = nil, events: [String]? = nil, name: String? = nil, source: Cloudflare.MqEventSource? = nil) {
            self.destination = destination
            self.enabled = enabled
            self.events = events
            self.name = name
            self.source = source
        }
    }
}

extension CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var destination: Cloudflare.MqEventDestinationQueue?
        public var enabled: Bool?
        public var events: [String]?
        public var name: String?

        public init(destination: Cloudflare.MqEventDestinationQueue? = nil, enabled: Bool? = nil, events: [String]? = nil, name: String? = nil) {
            self.destination = destination
            self.enabled = enabled
            self.events = events
            self.name = name
        }
    }
}

extension CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions {
    public enum Reply {}
}

extension CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: [Cloudflare.MqEventSubscription]?
        public var resultInfo: Cloudflare.ResultInfo2?

        public init(
            errors: [Cloudflare.ImagesMessages2]? = nil,
            messages: [String]? = nil,
            success: Bool? = nil,
            result: [Cloudflare.MqEventSubscription]? = nil,
            resultInfo: Cloudflare.ResultInfo2? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: Cloudflare.MqEventSubscription?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: Cloudflare.MqEventSubscription? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: Cloudflare.MqEventSubscription?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: Cloudflare.MqEventSubscription? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: Cloudflare.MqEventSubscription?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: Cloudflare.MqEventSubscription? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: Cloudflare.MqEventSubscription?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: Cloudflare.MqEventSubscription? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case name
        case enabled
        case source
    }
}

extension CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts19.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EventSubscriptions: EventSubscriptions.Interface, Sendable {
        public protocol Interface {
            var subscriptions: CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions { get }
        }
    }
}

extension CloudflareContracts19.Accounts.EventSubscriptions: HTTP.Interface {}
