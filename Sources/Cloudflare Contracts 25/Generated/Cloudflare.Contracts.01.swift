public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_8
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts25.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Profile: Profile.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Profile.Reply.Get
            func replace(accountId: String, _ request: CloudflareContracts25.Accounts.Profile.Request.Replace) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts25.Accounts.Profile: HTTP.Interface {}

extension CloudflareContracts25.Accounts.Profile.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "profile"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.Profile.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.Profile.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.Profile.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "profile"
        HTTP.Body.json(CloudflareContracts25.Accounts.Profile.Request.Replace.self)
    }
}

extension CloudflareContracts25.Accounts.Profile {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.Profile.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var businessAddress: String?
        public var businessEmail: String?
        public var businessName: String?
        public var businessPhone: String?
        public var externalMetadata: String?

        public init(businessAddress: String? = nil, businessEmail: String? = nil, businessName: String? = nil, businessPhone: String? = nil, externalMetadata: String? = nil) {
            self.businessAddress = businessAddress
            self.businessEmail = businessEmail
            self.businessName = businessName
            self.businessPhone = businessPhone
            self.externalMetadata = externalMetadata
        }
    }
}

extension CloudflareContracts25.Accounts.Profile {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.Profile.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.OrganizationsV4Message]
        public let success: CloudflareContracts25.Accounts.Profile.Reply.Get.Success
        public var result: Cloudflare.OrganizationsProfile

        public init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], result: Cloudflare.OrganizationsProfile) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], success: CloudflareContracts25.Accounts.Profile.Reply.Get.Success, result: Cloudflare.OrganizationsProfile) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.Profile.Reply.Get.Success {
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

extension CloudflareContracts25.Accounts.Profile.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts25.Accounts.Queues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Consumers: Consumers.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, queueId: String) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Consumers.Reply.List
            func create(accountId: String, queueId: String, _ request: Cloudflare.MqConsumerRequest) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Consumers.Reply.Create
            func get(accountId: String, queueId: String, consumerId: String) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Consumers.Reply.Get
            func replace(
                accountId: String,
                queueId: String,
                consumerId: String,
                _ request: Cloudflare.MqConsumerRequest
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Consumers.Reply.Replace
            func delete(accountId: String, queueId: String, consumerId: String) async throws(Cloudflare.Failure) -> Cloudflare.MqApiV4Success
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Consumers: HTTP.Interface {}

extension CloudflareContracts25.Accounts.Queues.Consumers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "queues"
        \.queueId
        "consumers"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.Queues.Consumers.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.Queues.Consumers.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.Queues.Consumers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "queues"
        \.queueId
        "consumers"
        HTTP.Body.json(Cloudflare.MqConsumerRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.Queues.Consumers.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.Queues.Consumers.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.Queues.Consumers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "queues"
        \.queueId
        "consumers"
        \.consumerId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.Queues.Consumers.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.Queues.Consumers.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.Queues.Consumers.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "queues"
        \.queueId
        "consumers"
        \.consumerId
        HTTP.Body.json(Cloudflare.MqConsumerRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.Queues.Consumers.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.Queues.Consumers.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.Queues.Consumers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "queues"
        \.queueId
        "consumers"
        \.consumerId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MqApiV4Success.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MqApiV4Success.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.Queues.Consumers {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.Queues.Consumers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: [Cloudflare.MqConsumerResponse]?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: [Cloudflare.MqConsumerResponse]? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Consumers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: Cloudflare.MqConsumerResponse?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: Cloudflare.MqConsumerResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Consumers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: Cloudflare.MqConsumerResponse?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: Cloudflare.MqConsumerResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Consumers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: Cloudflare.MqConsumerResponse?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: Cloudflare.MqConsumerResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ack: Ack.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                queueId: String,
                _ request: CloudflareContracts25.Accounts.Queues.Messages.Ack.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Messages.Ack.Reply.Create
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Ack: HTTP.Interface {}

extension CloudflareContracts25.Accounts.Queues.Messages.Ack.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "queues"
        \.queueId
        "messages/ack"
        HTTP.Body.json(CloudflareContracts25.Accounts.Queues.Messages.Ack.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.Queues.Messages.Ack.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.Queues.Messages.Ack.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Ack {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.Queues.Messages.Ack.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var acks: [Cloudflare.Acks]?
        public var retries: [Cloudflare.Retries]?

        public init(acks: [Cloudflare.Acks]? = nil, retries: [Cloudflare.Retries]? = nil) {
            self.acks = acks
            self.retries = retries
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Ack {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.Queues.Messages.Ack.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: CloudflareContracts25.Accounts.Queues.Messages.Ack.Reply.Create.Result?

        public init(
            errors: [Cloudflare.ImagesMessages2]? = nil,
            messages: [String]? = nil,
            success: Bool? = nil,
            result: CloudflareContracts25.Accounts.Queues.Messages.Ack.Reply.Create.Result? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Ack.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("ackCount")
        public var ackCount: Double?
        @Named("retryCount")
        public var retryCount: Double?
        public var warnings: [String: String]?

        public init(ackCount: Double? = nil, retryCount: Double? = nil, warnings: [String: String]? = nil) {
            self.ackCount = ackCount
            self.retryCount = retryCount
            self.warnings = warnings
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                queueId: String,
                _ request: CloudflareContracts25.Accounts.Queues.Messages.Batch.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Messages.Batch.Reply.Create
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Batch: HTTP.Interface {}

extension CloudflareContracts25.Accounts.Queues.Messages.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "queues"
        \.queueId
        "messages/batch"
        HTTP.Body.json(CloudflareContracts25.Accounts.Queues.Messages.Batch.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.Queues.Messages.Batch.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.Queues.Messages.Batch.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Batch {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.Queues.Messages.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var delaySeconds: Int64?
        public var messages: [Cloudflare.MqQueueMessage]?

        public init(delaySeconds: Int64? = nil, messages: [Cloudflare.MqQueueMessage]? = nil) {
            self.delaySeconds = delaySeconds
            self.messages = messages
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Batch {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.Queues.Messages.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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

extension CloudflareContracts25.Accounts.Queues.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Extend: Extend.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                queueId: String,
                _ request: CloudflareContracts25.Accounts.Queues.Messages.Extend.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Messages.Extend.Reply.Create
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Extend: HTTP.Interface {}

extension CloudflareContracts25.Accounts.Queues.Messages.Extend.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "queues"
        \.queueId
        "messages/extend"
        HTTP.Body.json(CloudflareContracts25.Accounts.Queues.Messages.Extend.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.Queues.Messages.Extend.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.Queues.Messages.Extend.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Extend {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.Queues.Messages.Extend.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var extend: [Cloudflare.Acks]?
        public var visibilityTimeoutMs: Int64?

        public init(extend: [Cloudflare.Acks]? = nil, visibilityTimeoutMs: Int64? = nil) {
            self.extend = extend
            self.visibilityTimeoutMs = visibilityTimeoutMs
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Extend {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.Queues.Messages.Extend.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: CloudflareContracts25.Accounts.Queues.Messages.Extend.Reply.Create.Result?

        public init(
            errors: [Cloudflare.ImagesMessages2]? = nil,
            messages: [String]? = nil,
            success: Bool? = nil,
            result: CloudflareContracts25.Accounts.Queues.Messages.Extend.Reply.Create.Result? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Extend.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("extendCount")
        public var extendCount: Double?
        public var warnings: [String: String]?

        public init(extendCount: Double? = nil, warnings: [String: String]? = nil) {
            self.extendCount = extendCount
            self.warnings = warnings
        }
    }
}
