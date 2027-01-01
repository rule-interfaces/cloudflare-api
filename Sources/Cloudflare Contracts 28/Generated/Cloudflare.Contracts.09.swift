public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CloudflareContracts28.Accounts.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StorageUsage: StorageUsage.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, _ query: CloudflareContracts28.Accounts.Stream.StorageUsage.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.StreamStorageUseResponse
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.StorageUsage: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Stream.StorageUsage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "stream/storage-usage"
        HTTP.Query.form(CloudflareContracts28.Accounts.Stream.StorageUsage.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamStorageUseResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamStorageUseResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.StorageUsage {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Stream.StorageUsage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var creator: String?

        public init(creator: String? = nil) {
            self.creator = creator
        }
    }
}

extension CloudflareContracts28.Accounts.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts28.Accounts.Stream.Usage.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.UsageAnalyticsStreamUsageResponse
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.Usage: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Stream.Usage.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "stream/usage"
        HTTP.Query.form(CloudflareContracts28.Accounts.Stream.Usage.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.UsageAnalyticsStreamUsageResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.UsageAnalyticsStreamUsageResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Usage {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Stream.Usage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var metrics: String?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var timeDelta: CloudflareContracts28.Accounts.Stream.Usage.Request.ListQuery.TimeDelta?
        public var limit: Int64?
        public var filters: String?

        public init(
            metrics: String? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeDelta: CloudflareContracts28.Accounts.Stream.Usage.Request.ListQuery.TimeDelta? = nil,
            limit: Int64? = nil,
            filters: String? = nil
        ) {
            self.metrics = metrics
            self.since = since
            self.until = until
            self.timeDelta = timeDelta
            self.limit = limit
            self.filters = filters
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.Usage.Request.ListQuery.TimeDelta {
    public var description: String { rawValue }
}

extension CloudflareContracts28.Accounts.Stream.Usage.Request.ListQuery {
    public enum TimeDelta: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hour
        case day
        case week
        case month
        case quarter
        case year
    }
}

extension CloudflareContracts28.Accounts.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watermarks: Watermarks.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamWatermarkResponseCollection
            func create(accountId: String, _ request: CloudflareContracts28.Accounts.Stream.Watermarks.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.StreamWatermarkResponseSingle
            func get(accountId: String, identifier: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamWatermarkResponseSingle
            func delete(accountId: String, identifier: String) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Stream.Watermarks.Reply.Delete
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.Watermarks: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Stream.Watermarks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "stream/watermarks"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamWatermarkResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamWatermarkResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Watermarks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "stream/watermarks"
        HTTP.Body.json(CloudflareContracts28.Accounts.Stream.Watermarks.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamWatermarkResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamWatermarkResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Watermarks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "stream/watermarks"
        \.identifier
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamWatermarkResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamWatermarkResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Watermarks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "stream/watermarks"
        \.identifier
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts28.Accounts.Stream.Watermarks.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts28.Accounts.Stream.Watermarks.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Watermarks {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Stream.Watermarks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var opacity: Double?
        public var padding: Double?
        public var position: String?
        public var scale: Double?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(name: String? = nil, opacity: Double? = nil, padding: Double? = nil, position: String? = nil, scale: Double? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.name = name
            self.opacity = opacity
            self.padding = padding
            self.position = position
            self.scale = scale
            self.url = url
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.Watermarks {
    public enum Reply {}
}

extension CloudflareContracts28.Accounts.Stream.Watermarks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts28.Accounts.Stream.Watermarks.Reply.Delete.Success
        public var result: String?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: String? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts28.Accounts.Stream.Watermarks.Reply.Delete.Success, result: String?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.Watermarks.Reply.Delete.Success {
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

extension CloudflareContracts28.Accounts.Stream.Watermarks.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts28.Accounts.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhook: Webhook.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamWebhookResponseSingle
            func replace(accountId: String, _ request: CloudflareContracts28.Accounts.Stream.Webhook.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.StreamWebhookResponseSingle
            func delete(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamDeletedResponse
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.Webhook: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Stream.Webhook.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "stream/webhook"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamWebhookResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamWebhookResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Webhook.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "stream/webhook"
        HTTP.Body.json(CloudflareContracts28.Accounts.Stream.Webhook.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamWebhookResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamWebhookResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Webhook.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "stream/webhook"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamDeletedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamDeletedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Webhook {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Stream.Webhook.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("notificationUrl")
        public var notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("notification_url")
        public var notificationUrl2: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, notificationUrl2: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.notificationUrl = notificationUrl
            self.notificationUrl2 = notificationUrl2
        }
    }
}
