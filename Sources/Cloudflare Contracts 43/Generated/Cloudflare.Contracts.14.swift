public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts43 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Produce: Produce.Interface, Sendable {
        public protocol Interface {
            func create(_ request: CloudflareContracts43.Produce.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2ProduceResponse
        }
    }
}

extension CloudflareContracts43.Produce: HTTP.Interface {}

extension CloudflareContracts43.Produce.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "produce"
        HTTP.Body.json(CloudflareContracts43.Produce.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CloudflareK2K2ProduceResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CloudflareK2K2ProduceResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Produce {
    public enum Request {}
}

extension CloudflareContracts43.Produce.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var records: [Cloudflare.CloudflareK2K2ProduceRecord]

        public init(records: [Cloudflare.CloudflareK2K2ProduceRecord]) {
            self.records = records
        }
    }
}

extension CloudflareContracts43 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ready: Ready.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts43.Ready: HTTP.Interface {}

extension CloudflareContracts43.Ready.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/ready"
    }
}

extension CloudflareContracts43 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SignedUrl: SignedUrl.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts43.SignedUrl: HTTP.Interface {}

extension CloudflareContracts43.SignedUrl.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/signed-url"
    }
}

extension CloudflareContracts43.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batches: Batches.Interface, Sendable {
        public protocol Interface {
            func ack(
                subscriptionId: String,
                batchId: String,
                _ request: CloudflareContracts43.Subscriptions.Batches.Request.Ack
            ) async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2EmptyResponse
            func extend(
                subscriptionId: String,
                batchId: String,
                _ request: CloudflareContracts43.Subscriptions.Batches.Request.Extend
            ) async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2ExtendResponse
            func nack(
                subscriptionId: String,
                batchId: String,
                _ request: CloudflareContracts43.Subscriptions.Batches.Request.Nack
            ) async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2EmptyResponse
        }
    }
}

extension CloudflareContracts43.Subscriptions.Batches: HTTP.Interface {}

extension CloudflareContracts43.Subscriptions.Batches.Ack: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "subscriptions"
        \.subscriptionId
        "batches"
        \.batchId
        "ack"
        HTTP.Body.json(CloudflareContracts43.Subscriptions.Batches.Request.Ack.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CloudflareK2K2EmptyResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CloudflareK2K2EmptyResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Subscriptions.Batches.Extend: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "subscriptions"
        \.subscriptionId
        "batches"
        \.batchId
        "extend"
        HTTP.Body.json(CloudflareContracts43.Subscriptions.Batches.Request.Extend.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CloudflareK2K2ExtendResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CloudflareK2K2ExtendResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Subscriptions.Batches.Nack: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "subscriptions"
        \.subscriptionId
        "batches"
        \.batchId
        "nack"
        HTTP.Body.json(CloudflareContracts43.Subscriptions.Batches.Request.Nack.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CloudflareK2K2EmptyResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CloudflareK2K2EmptyResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Subscriptions.Batches {
    public enum Request {}
}

extension CloudflareContracts43.Subscriptions.Batches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ack: Hashable, Sendable, JSON.Coded {
        public var workerId: String

        public init(workerId: String) {
            self.workerId = workerId
        }
    }
}

extension CloudflareContracts43.Subscriptions.Batches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Extend: Hashable, Sendable, JSON.Coded {
        public var workerId: String

        public init(workerId: String) {
            self.workerId = workerId
        }
    }
}

extension CloudflareContracts43.Subscriptions.Batches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Nack: Hashable, Sendable, JSON.Coded {
        public var workerId: String

        public init(workerId: String) {
            self.workerId = workerId
        }
    }
}
