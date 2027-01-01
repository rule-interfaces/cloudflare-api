public import Async_Sequence
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_3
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

extension CloudflareContracts12.Accounts.Ai.V1.Chat {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Completions: Completions.Interface, Sendable {
        public protocol Interface {
            func createStream(
                accountId: String,
                _ request: CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create
            ) async throws(Cloudflare.Failure) -> Async.Sequence.Witness<JSON, Cloudflare.Failure>
            func create(
                accountId: String,
                _ request: CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Reply.Create
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Chat.Completions: HTTP.Interface {}

extension CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai/v1/chat/completions"
        HTTP.Body.json(CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.self, marking: "stream", as: false)
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.CreateStream: HTTP.Streaming {
    public typealias Part = JSON

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai/v1/chat/completions"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .word("[DONE]")) }
}

extension CloudflareContracts12.Accounts.Ai.V1.Chat.Completions {
    public enum Request {}
}

extension CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var messages: [CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages]
        public var model: String

        public init(messages: [CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages], model: String) {
            self.messages = messages
            self.model = model
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Chat.Completions {
    public enum Reply {}
}

extension CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var choices: [CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Reply.Create.Choices]
        public var created: Double
        public var id: String
        public var model: String
        public var object: String

        public init(choices: [CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Reply.Create.Choices], created: Double, id: String, model: String, object: String) {
            self.choices = choices
            self.created = created
            self.id = id
            self.model = model
            self.object = object
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List.Text.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List.Text {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List.ImageUrl.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List.ImageUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageUrl = "image_url"
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List.VideoUrl.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List.VideoUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoUrl = "video_url"
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("image_url") {
                    return .imageUrl(try CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List.ImageUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("video_url") {
                    return .videoUrl(try CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List.VideoUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("text") {
                    return .text(try CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List.Text.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List.Text.coder.json(value)
                case .imageUrl(let value): try CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List.ImageUrl.coder.json(value)
                case .videoUrl(let value): try CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List.VideoUrl.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public let type: CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List.Text.TypeValue
        public var text: String?

        public init(text: String? = nil) {
            self.text = text
            self.type = .text
        }

        private init(type: CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List.Text.TypeValue, text: String?) {
            self.type = type
            self.text = text
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrl: Hashable, Sendable, JSON.Coded {
        public var imageUrl: Cloudflare.ImageUrl
        public let type: CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List.ImageUrl.TypeValue

        public init(imageUrl: Cloudflare.ImageUrl) {
            self.imageUrl = imageUrl
            self.type = .imageUrl
        }

        private init(imageUrl: Cloudflare.ImageUrl, type: CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List.ImageUrl.TypeValue) {
            self.imageUrl = imageUrl
            self.type = type
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoUrl: Hashable, Sendable, JSON.Coded {
        public let type: CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List.VideoUrl.TypeValue
        public var videoUrl: Cloudflare.ImageUrl

        public init(videoUrl: Cloudflare.ImageUrl) {
            self.videoUrl = videoUrl
            self.type = .videoUrl
        }

        private init(type: CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List.VideoUrl.TypeValue, videoUrl: Cloudflare.ImageUrl) {
            self.type = type
            self.videoUrl = videoUrl
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case text(CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List.Text)
        indirect case imageUrl(CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List.ImageUrl)
        indirect case videoUrl(CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List.VideoUrl)
        case other(JSON)
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content.List])
        case other(JSON)
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content?

        public init(role: String, content: CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Request.Create.Messages.Content? = nil) {
            self.role = role
            self.content = content
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Reply.Create.Choices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var role: String

        public init(content: String, role: String) {
            self.content = content
            self.role = role
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Choices: Hashable, Sendable, JSON.Coded {
        public var finishReason: String
        public var index: Double
        public var message: CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Reply.Create.Choices.Message
        public var logprobs: String?

        public init(finishReason: String, index: Double, message: CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Reply.Create.Choices.Message, logprobs: String? = nil) {
            self.finishReason = finishReason
            self.index = index
            self.message = message
            self.logprobs = logprobs
        }
    }
}
