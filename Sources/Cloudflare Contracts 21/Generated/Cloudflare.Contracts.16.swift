public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_6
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

extension CloudflareContracts21.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invoices: Invoices.Interface, Sendable {
        public protocol Interface {
            func update(accountId: String, _ request: CloudflareContracts21.Accounts.Invoices.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsApiResponseSingle
        }
    }
}

extension CloudflareContracts21.Accounts.Invoices: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Invoices.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "invoices"
        HTTP.Body.json(CloudflareContracts21.Accounts.Invoices.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsApiResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsApiResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Invoices {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Invoices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var toggle: Bool?

        public init(toggle: Bool? = nil) {
            self.toggle = toggle
        }
    }
}

extension CloudflareContracts21.Accounts.K2.Streams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, streamId: String) async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2MonitoredSubscriptionListResponse
        }
    }
}

extension CloudflareContracts21.Accounts.K2.Streams.Subscriptions: HTTP.Interface {}

extension CloudflareContracts21.Accounts.K2.Streams.Subscriptions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "k2/streams"
        \.streamId
        "subscriptions"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CloudflareK2K2MonitoredSubscriptionListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CloudflareK2K2MonitoredSubscriptionListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.K2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Streams: Streams.Interface, Sendable {
        public protocol Interface {
            var subscriptions: CloudflareContracts21.Accounts.K2.Streams.Subscriptions { get }
            func list(accountId: String, _ query: CloudflareContracts21.Accounts.K2.Streams.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2StreamListResponse
            func create(accountId: String, _ request: CloudflareContracts21.Accounts.K2.Streams.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2StreamResponse
            func get(accountId: String, streamId: String) async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2StreamResponse
            func update(
                accountId: String,
                streamId: String,
                _ request: CloudflareContracts21.Accounts.K2.Streams.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2StreamResponse
            func delete(accountId: String, streamId: String) async throws(Cloudflare.Failure) -> CloudflareContracts21.Accounts.K2.Streams.Reply.Delete
        }
    }
}

extension CloudflareContracts21.Accounts.K2.Streams: HTTP.Interface {}

extension CloudflareContracts21.Accounts.K2.Streams.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "k2/streams"
        HTTP.Query.form(CloudflareContracts21.Accounts.K2.Streams.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CloudflareK2K2StreamListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CloudflareK2K2StreamListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.K2.Streams.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "k2/streams"
        HTTP.Body.json(CloudflareContracts21.Accounts.K2.Streams.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CloudflareK2K2StreamResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CloudflareK2K2StreamResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.K2.Streams.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "k2/streams"
        \.streamId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CloudflareK2K2StreamResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CloudflareK2K2StreamResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.K2.Streams.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "k2/streams"
        \.streamId
        HTTP.Body.json(CloudflareContracts21.Accounts.K2.Streams.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CloudflareK2K2StreamResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CloudflareK2K2StreamResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.K2.Streams.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "k2/streams"
        \.streamId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts21.Accounts.K2.Streams.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts21.Accounts.K2.Streams.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.K2.Streams {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.K2.Streams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var page: Int64?
        public var perPage: Int64?

        public init(name: String? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.name = name
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts21.Accounts.K2.Streams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var http: Cloudflare.CloudflareK2K2StreamHttpInput?
        public var retentionSeconds: Int64?
        public var workerBinding: Cloudflare.CloudflareK2K2StreamWorkerBindingInput?

        public init(name: String, http: Cloudflare.CloudflareK2K2StreamHttpInput? = nil, retentionSeconds: Int64? = nil, workerBinding: Cloudflare.CloudflareK2K2StreamWorkerBindingInput? = nil) {
            self.name = name
            self.http = http
            self.retentionSeconds = retentionSeconds
            self.workerBinding = workerBinding
        }
    }
}

extension CloudflareContracts21.Accounts.K2.Streams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var http: Cloudflare.CloudflareK2K2StreamHttpInput?
        public var retentionSeconds: Int64?
        public var workerBinding: Cloudflare.CloudflareK2K2StreamWorkerBindingInput?

        public init(http: Cloudflare.CloudflareK2K2StreamHttpInput? = nil, retentionSeconds: Int64? = nil, workerBinding: Cloudflare.CloudflareK2K2StreamWorkerBindingInput? = nil) {
            self.http = http
            self.retentionSeconds = retentionSeconds
            self.workerBinding = workerBinding
        }
    }
}

extension CloudflareContracts21.Accounts.K2.Streams {
    public enum Reply {}
}

extension CloudflareContracts21.Accounts.K2.Streams.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [CloudflareContracts21.Accounts.K2.Streams.Reply.Delete.Errors]
        public var messages: [CloudflareContracts21.Accounts.K2.Streams.Reply.Delete.Messages]
        public var result: JSON
        public var success: Bool

        public init(errors: [CloudflareContracts21.Accounts.K2.Streams.Reply.Delete.Errors], messages: [CloudflareContracts21.Accounts.K2.Streams.Reply.Delete.Messages], result: JSON, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts21.Accounts.K2.Streams.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension CloudflareContracts21.Accounts.K2.Streams.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension CloudflareContracts21.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct K2: K2.Interface, Sendable {
        public protocol Interface {
            var streams: CloudflareContracts21.Accounts.K2.Streams { get }
        }
    }
}

extension CloudflareContracts21.Accounts.K2: HTTP.Interface {}
