public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts25.Accounts.Queues.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Peek: Peek.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                queueId: String,
                _ request: CloudflareContracts25.Accounts.Queues.Messages.Peek.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Messages.Peek.Reply.Create
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Peek: HTTP.Interface {}

extension CloudflareContracts25.Accounts.Queues.Messages.Peek.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "queues"
        \.queueId
        "messages/peek"
        HTTP.Body.json(CloudflareContracts25.Accounts.Queues.Messages.Peek.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.Queues.Messages.Peek.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.Queues.Messages.Peek.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Peek {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.Queues.Messages.Peek.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var batchSize: Int64?

        public init(batchSize: Int64? = nil) {
            self.batchSize = batchSize
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Peek {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.Queues.Messages.Peek.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: CloudflareContracts25.Accounts.Queues.Messages.Peek.Reply.Create.Result?

        public init(
            errors: [Cloudflare.ImagesMessages2]? = nil,
            messages: [String]? = nil,
            success: Bool? = nil,
            result: CloudflareContracts25.Accounts.Queues.Messages.Peek.Reply.Create.Result? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Peek.Reply.Create.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var attempts: Double?
        public var body: String?
        public var id: String?
        public var metadata: JSON?
        public var ref: String?
        public var timestampMs: Double?

        public init(attempts: Double? = nil, body: String? = nil, id: String? = nil, metadata: JSON? = nil, ref: String? = nil, timestampMs: Double? = nil) {
            self.attempts = attempts
            self.body = body
            self.id = id
            self.metadata = metadata
            self.ref = ref
            self.timestampMs = timestampMs
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Peek.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var messages: [CloudflareContracts25.Accounts.Queues.Messages.Peek.Reply.Create.Result.Messages]?

        public init(messages: [CloudflareContracts25.Accounts.Queues.Messages.Peek.Reply.Create.Result.Messages]? = nil) {
            self.messages = messages
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Preview {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ack: Ack.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                queueId: String,
                _ request: CloudflareContracts25.Accounts.Queues.Messages.Preview.Ack.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Messages.Preview.Ack.Reply.Create
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Preview.Ack: HTTP.Interface {}

extension CloudflareContracts25.Accounts.Queues.Messages.Preview.Ack.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "queues"
        \.queueId
        "messages/preview/ack"
        HTTP.Body.json(CloudflareContracts25.Accounts.Queues.Messages.Preview.Ack.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.Queues.Messages.Preview.Ack.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.Queues.Messages.Preview.Ack.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Preview.Ack {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.Queues.Messages.Preview.Ack.Request {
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

extension CloudflareContracts25.Accounts.Queues.Messages.Preview.Ack {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.Queues.Messages.Preview.Ack.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: CloudflareContracts25.Accounts.Queues.Messages.Preview.Ack.Reply.Create.Result?

        public init(
            errors: [Cloudflare.ImagesMessages2]? = nil,
            messages: [String]? = nil,
            success: Bool? = nil,
            result: CloudflareContracts25.Accounts.Queues.Messages.Preview.Ack.Reply.Create.Result? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Preview.Ack.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var warnings: [String: String]?

        public init(warnings: [String: String]? = nil) {
            self.warnings = warnings
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            var ack: CloudflareContracts25.Accounts.Queues.Messages.Preview.Ack { get }
            func create(
                accountId: String,
                queueId: String,
                _ request: CloudflareContracts25.Accounts.Queues.Messages.Preview.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Messages.Preview.Reply.Create
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Preview: HTTP.Interface {}

extension CloudflareContracts25.Accounts.Queues.Messages.Preview.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "queues"
        \.queueId
        "messages/preview"
        HTTP.Body.json(CloudflareContracts25.Accounts.Queues.Messages.Preview.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.Queues.Messages.Preview.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.Queues.Messages.Preview.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Preview {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.Queues.Messages.Preview.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var batchSize: Int64?

        public init(batchSize: Int64? = nil) {
            self.batchSize = batchSize
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Preview {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.Queues.Messages.Preview.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: CloudflareContracts25.Accounts.Queues.Messages.Preview.Reply.Create.Result?

        public init(
            errors: [Cloudflare.ImagesMessages2]? = nil,
            messages: [String]? = nil,
            success: Bool? = nil,
            result: CloudflareContracts25.Accounts.Queues.Messages.Preview.Reply.Create.Result? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Preview.Reply.Create.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var attempts: Double?
        public var body: String?
        public var id: String?
        public var leaseId: String?
        public var metadata: JSON?
        public var timestampMs: Double?

        public init(attempts: Double? = nil, body: String? = nil, id: String? = nil, leaseId: String? = nil, metadata: JSON? = nil, timestampMs: Double? = nil) {
            self.attempts = attempts
            self.body = body
            self.id = id
            self.leaseId = leaseId
            self.metadata = metadata
            self.timestampMs = timestampMs
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Preview.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var messages: [CloudflareContracts25.Accounts.Queues.Messages.Preview.Reply.Create.Result.Messages]?

        public init(messages: [CloudflareContracts25.Accounts.Queues.Messages.Preview.Reply.Create.Result.Messages]? = nil) {
            self.messages = messages
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pull: Pull.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                queueId: String,
                _ request: CloudflareContracts25.Accounts.Queues.Messages.Pull.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Messages.Pull.Reply.Create
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Pull: HTTP.Interface {}

extension CloudflareContracts25.Accounts.Queues.Messages.Pull.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "queues"
        \.queueId
        "messages/pull"
        HTTP.Body.json(CloudflareContracts25.Accounts.Queues.Messages.Pull.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.Queues.Messages.Pull.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.Queues.Messages.Pull.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Pull {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.Queues.Messages.Pull.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var batchSize: Int64?
        public var visibilityTimeoutMs: Int64?

        public init(batchSize: Int64? = nil, visibilityTimeoutMs: Int64? = nil) {
            self.batchSize = batchSize
            self.visibilityTimeoutMs = visibilityTimeoutMs
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Pull {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.Queues.Messages.Pull.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: CloudflareContracts25.Accounts.Queues.Messages.Pull.Reply.Create.Result?

        public init(
            errors: [Cloudflare.ImagesMessages2]? = nil,
            messages: [String]? = nil,
            success: Bool? = nil,
            result: CloudflareContracts25.Accounts.Queues.Messages.Pull.Reply.Create.Result? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Pull.Reply.Create.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var attempts: Double?
        public var body: String?
        public var id: String?
        public var leaseId: String?
        public var metadata: JSON?
        public var timestampMs: Double?

        public init(attempts: Double? = nil, body: String? = nil, id: String? = nil, leaseId: String? = nil, metadata: JSON? = nil, timestampMs: Double? = nil) {
            self.attempts = attempts
            self.body = body
            self.id = id
            self.leaseId = leaseId
            self.metadata = metadata
            self.timestampMs = timestampMs
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Pull.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var messageBacklogCount: Double?
        public var messages: [CloudflareContracts25.Accounts.Queues.Messages.Pull.Reply.Create.Result.Messages]?
        public var metadata: Cloudflare.Metadata6?

        public init(messageBacklogCount: Double? = nil, messages: [CloudflareContracts25.Accounts.Queues.Messages.Pull.Reply.Create.Result.Messages]? = nil, metadata: Cloudflare.Metadata6? = nil) {
            self.messageBacklogCount = messageBacklogCount
            self.messages = messages
            self.metadata = metadata
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Purge: Purge.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                queueId: String,
                _ request: CloudflareContracts25.Accounts.Queues.Messages.Purge.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Messages.Purge.Reply.Create
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Purge: HTTP.Interface {}

extension CloudflareContracts25.Accounts.Queues.Messages.Purge.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "queues"
        \.queueId
        "messages/purge"
        HTTP.Body.json(CloudflareContracts25.Accounts.Queues.Messages.Purge.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.Queues.Messages.Purge.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.Queues.Messages.Purge.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Purge {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.Queues.Messages.Purge.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var refs: [CloudflareContracts25.Accounts.Queues.Messages.Purge.Request.Create.Refs]

        public init(refs: [CloudflareContracts25.Accounts.Queues.Messages.Purge.Request.Create.Refs]) {
            self.refs = refs
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Purge {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.Queues.Messages.Purge.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: CloudflareContracts25.Accounts.Queues.Messages.Purge.Reply.Create.Result?

        public init(
            errors: [Cloudflare.ImagesMessages2]? = nil,
            messages: [String]? = nil,
            success: Bool? = nil,
            result: CloudflareContracts25.Accounts.Queues.Messages.Purge.Reply.Create.Result? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Purge.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refs: Hashable, Sendable, JSON.Coded {
        public var ref: String

        public init(ref: String) {
            self.ref = ref
        }
    }
}

extension CloudflareContracts25.Accounts.Queues.Messages.Purge.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors10]?
        public var warnings: [String: String]?

        public init(errors: [Cloudflare.Errors10]? = nil, warnings: [String: String]? = nil) {
            self.errors = errors
            self.warnings = warnings
        }
    }
}
