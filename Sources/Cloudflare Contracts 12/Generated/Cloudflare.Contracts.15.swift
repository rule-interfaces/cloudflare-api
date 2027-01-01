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
    public struct Responses: Responses.Interface, Sendable {
        public protocol Interface {
            func createStream(
                accountId: String,
                _ request: CloudflareContracts12.Accounts.Ai.V1.Responses.Request.Create
            ) async throws(Cloudflare.Failure) -> Async.Sequence.Witness<JSON, Cloudflare.Failure>
            func create(
                accountId: String,
                _ request: CloudflareContracts12.Accounts.Ai.V1.Responses.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.V1.Responses.Reply.Create
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Responses: HTTP.Interface {}

extension CloudflareContracts12.Accounts.Ai.V1.Responses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai/v1/responses"
        HTTP.Body.json(CloudflareContracts12.Accounts.Ai.V1.Responses.Request.Create.self, marking: "stream", as: false)
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Responses.CreateStream: HTTP.Streaming {
    public typealias Part = JSON

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai/v1/responses"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(CloudflareContracts12.Accounts.Ai.V1.Responses.Request.Create.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .part("type", ["response.completed", "response.failed", "response.incomplete"])) }
}

extension CloudflareContracts12.Accounts.Ai.V1.Responses {
    public enum Request {}
}

extension CloudflareContracts12.Accounts.Ai.V1.Responses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var input: CloudflareContracts12.Accounts.Ai.V1.Responses.Request.Create.Input?
        public var model: String?
        public var previousResponseId: String?
        public var store: Bool?

        public init(input: CloudflareContracts12.Accounts.Ai.V1.Responses.Request.Create.Input? = nil, model: String? = nil, previousResponseId: String? = nil, store: Bool? = nil) {
            self.input = input
            self.model = model
            self.previousResponseId = previousResponseId
            self.store = store
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Responses {
    public enum Reply {}
}

extension CloudflareContracts12.Accounts.Ai.V1.Responses.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var created: Double
        public var id: String
        public var model: String
        public var object: String

        public init(created: Double, id: String, model: String, object: String) {
            self.created = created
            self.id = id
            self.model = model
            self.object = object
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Responses.Request.Create.Input {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Responses.Request.Create {
    public enum Input: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([JSON])
        case other(JSON)
    }
}

extension CloudflareContracts12.Accounts.Ai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var chat: CloudflareContracts12.Accounts.Ai.V1.Chat { get }
            var embeddings: CloudflareContracts12.Accounts.Ai.V1.Embeddings { get }
            var messages: CloudflareContracts12.Accounts.Ai.V1.Messages { get }
            var responses: CloudflareContracts12.Accounts.Ai.V1.Responses { get }
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.V1: HTTP.Interface {}
