public import Async_Sequence
public import Cloudflare_Namespace
public import Cloudflare_Types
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

extension CloudflareContracts12.Accounts.Ai.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            var completions: CloudflareContracts12.Accounts.Ai.V1.Chat.Completions { get }
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Chat: HTTP.Interface {}

extension CloudflareContracts12.Accounts.Ai.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Embeddings: Embeddings.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts12.Accounts.Ai.V1.Embeddings.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.V1.Embeddings.Reply.Create
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Embeddings: HTTP.Interface {}

extension CloudflareContracts12.Accounts.Ai.V1.Embeddings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai/v1/embeddings"
        HTTP.Body.json(CloudflareContracts12.Accounts.Ai.V1.Embeddings.Request.Create.self)
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Embeddings {
    public enum Request {}
}

extension CloudflareContracts12.Accounts.Ai.V1.Embeddings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var input: CloudflareContracts12.Accounts.Ai.V1.Embeddings.Request.Create.Input
        public var model: String

        public init(input: CloudflareContracts12.Accounts.Ai.V1.Embeddings.Request.Create.Input, model: String) {
            self.input = input
            self.model = model
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Embeddings {
    public enum Reply {}
}

extension CloudflareContracts12.Accounts.Ai.V1.Embeddings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: [CloudflareContracts12.Accounts.Ai.V1.Embeddings.Reply.Create.Data]
        public var model: String
        public var object: String

        public init(data: [CloudflareContracts12.Accounts.Ai.V1.Embeddings.Reply.Create.Data], model: String, object: String) {
            self.data = data
            self.model = model
            self.object = object
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Embeddings.Request.Create.Input {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Embeddings.Request.Create {
    public enum Input: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Embeddings.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var embedding: [Double]
        public var index: Double
        public var object: String

        public init(embedding: [Double], index: Double, object: String) {
            self.embedding = embedding
            self.index = index
            self.object = object
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            func createStream(
                accountId: String,
                _ request: CloudflareContracts12.Accounts.Ai.V1.Messages.Request.Create
            ) async throws(Cloudflare.Failure) -> Async.Sequence.Witness<JSON, Cloudflare.Failure>
            func create(
                accountId: String,
                _ request: CloudflareContracts12.Accounts.Ai.V1.Messages.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.V1.Messages.Reply.Create
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Messages: HTTP.Interface {}

extension CloudflareContracts12.Accounts.Ai.V1.Messages.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai/v1/messages"
        HTTP.Body.json(CloudflareContracts12.Accounts.Ai.V1.Messages.Request.Create.self, marking: "stream", as: false)
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Messages.CreateStream: HTTP.Streaming {
    public typealias Part = JSON

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai/v1/messages"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(CloudflareContracts12.Accounts.Ai.V1.Messages.Request.Create.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .part("type", ["message_stop"])) }
}

extension CloudflareContracts12.Accounts.Ai.V1.Messages {
    public enum Request {}
}

extension CloudflareContracts12.Accounts.Ai.V1.Messages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var maxTokens: Int64
        public var messages: [JSON]
        public var model: String

        public init(maxTokens: Int64, messages: [JSON], model: String) {
            self.maxTokens = maxTokens
            self.messages = messages
            self.model = model
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Messages {
    public enum Reply {}
}

extension CloudflareContracts12.Accounts.Ai.V1.Messages.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var model: String
        public var role: String
        public var type: String

        public init(id: String, model: String, role: String, type: String) {
            self.id = id
            self.model = model
            self.role = role
            self.type = type
        }
    }
}
