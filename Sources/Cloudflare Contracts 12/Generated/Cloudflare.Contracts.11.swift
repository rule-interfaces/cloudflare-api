public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_8
import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts12.Accounts.Ai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Run: Run.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, _ request: CloudflareContracts12.Accounts.Ai.Run.Request.Create) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Run.Reply.Create
            func run(
                accountId: String,
                modelName: String,
                _ request: CloudflareContracts12.Accounts.Ai.Run.Request.RunBody
            ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Run.Reply.Run
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run: HTTP.Interface {}

extension CloudflareContracts12.Accounts.Ai.Run.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai/run"
        HTTP.Body.json(CloudflareContracts12.Accounts.Ai.Run.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts12.Accounts.Ai.Run.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts12.Accounts.Ai.Run.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai/run"
        HTTP.Segments.Reserved<String>()
        HTTP.Body.json(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.self)
    }
}

extension CloudflareContracts12.Accounts.Ai.Run {
    public enum Request {}
}

extension CloudflareContracts12.Accounts.Ai.Run.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var input: JSON
        public var model: String
        public var options: CloudflareContracts12.Accounts.Ai.Run.Request.Create.Options?

        public init(input: JSON, model: String, options: CloudflareContracts12.Accounts.Ai.Run.Request.Create.Options? = nil) {
            self.input = input
            self.model = model
            self.options = options
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request {
    public enum RunBody: Hashable, Sendable, JSON.Coded {
        indirect case textClassification(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextClassification)
        indirect case textToImage(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextToImage)
        indirect case textToSpeech(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextToSpeech)
        indirect case textEmbeddings(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextEmbeddings)
        indirect case automaticSpeechRecognition(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.AutomaticSpeechRecognition)
        indirect case imageClassification(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageClassification)
        indirect case objectDetection(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ObjectDetection)
        indirect case textGeneration(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration)
        indirect case translation(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.Translation)
        indirect case summarization(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.Summarization)
        indirect case imageToText(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageToText)
        indirect case imageTextToText(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageTextToText)
        indirect case multimodalEmbeddings(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.MultimodalEmbeddings)
        case other(JSON)
    }
}

extension CloudflareContracts12.Accounts.Ai.Run {
    public enum Reply {}
}

extension CloudflareContracts12.Accounts.Ai.Run.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [JSON]
        public var result: JSON
        public var success: Bool

        public init(errors: [JSON], messages: [JSON], result: JSON, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Run: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result?

        public init(result: CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result? = nil) {
            self.result = result
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.Create.Options {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gateway: Hashable, Sendable, JSON.Coded {
        @Named("cacheTtl")
        public var cacheTtl: Int64?
        public var id: String?
        @Named("skipCache")
        public var skipCache: Bool?

        public init(cacheTtl: Int64? = nil, id: String? = nil, skipCache: Bool? = nil) {
            self.cacheTtl = cacheTtl
            self.id = id
            self.skipCache = skipCache
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        @Named("extraHeaders")
        public var extraHeaders: [String: String]?
        public var gateway: CloudflareContracts12.Accounts.Ai.Run.Request.Create.Options.Gateway?

        public init(extraHeaders: [String: String]? = nil, gateway: CloudflareContracts12.Accounts.Ai.Run.Request.Create.Options.Gateway? = nil) {
            self.extraHeaders = extraHeaders
            self.gateway = gateway
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextEmbeddings.Text {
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

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextEmbeddings {
    public enum Text: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.AutomaticSpeechRecognition {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["audio"]) {
                    return .object(try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.AutomaticSpeechRecognition.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.AutomaticSpeechRecognition.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.AutomaticSpeechRecognition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var audio: [Double]
        public var sourceLang: String?
        public var targetLang: String?

        public init(audio: [Double], sourceLang: String? = nil, targetLang: String? = nil) {
            self.audio = audio
            self.sourceLang = sourceLang
            self.targetLang = targetLang
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageClassification {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["image"]) { return .object(try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageClassification.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageClassification.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageClassification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var image: [Double]

        public init(image: [Double]) {
            self.image = image
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ObjectDetection {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ObjectDetection.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ObjectDetection.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ObjectDetection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var image: [Double]?

        public init(image: [Double]? = nil) {
            self.image = image
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.MessagesValue.Content {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.MessagesValue.Content.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.MessagesValue.Content.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.MessagesValue.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var text: String?
        public var type: String?

        public init(text: String? = nil, type: String? = nil) {
            self.text = text
            self.type = type
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.MessagesValue {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.MessagesValue.Content.List])
        case other(JSON)
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.Tools.Function {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionValue: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String
        public var parameters: Cloudflare.Parameters2

        public init(description: String, name: String, parameters: Cloudflare.Parameters2) {
            self.description = description
            self.name = name
            self.parameters = parameters
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.Tools {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["name", "description", "parameters"]) {
                    return .description(try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.Tools.Description.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["type", "function"]) {
                    return .function(try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.Tools.Function.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .description(let value): try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.Tools.Description.coder.json(value)
                case .function(let value): try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.Tools.Function.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.Tools {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Description: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String
        public var parameters: Cloudflare.Parameters2

        public init(description: String, name: String, parameters: Cloudflare.Parameters2) {
            self.description = description
            self.name = name
            self.parameters = parameters
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.Tools {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var function: CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.Tools.Function.FunctionValue
        public var type: String

        public init(function: CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.Tools.Function.FunctionValue, type: String) {
            self.function = function
            self.type = type
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesValue: Hashable, Sendable, JSON.Coded {
        public var content: CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.MessagesValue.Content
        public var role: String

        public init(content: CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.MessagesValue.Content, role: String) {
            self.content = content
            self.role = role
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case description(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.Tools.Description)
        indirect case function(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.Tools.Function)
        case other(JSON)
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["prompt"]) { return .prompt(try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Prompt.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["messages"]) { return .messages(try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .prompt(let value): try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Prompt.coder.json(value)
                case .messages(let value): try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Prompt: Hashable, Sendable, JSON.Coded {
        public var prompt: String
        public var frequencyPenalty: Double?
        public var lora: String?
        public var maxTokens: Int64?
        public var presencePenalty: Double?
        public var raw: Bool?
        public var repetitionPenalty: Double?
        public var responseFormat: Cloudflare.ResponseFormat?
        public var seed: Int64?
        public var stream: Bool?
        public var temperature: Double?
        public var topK: Int64?
        public var topP: Double?

        public init(
            prompt: String,
            frequencyPenalty: Double? = nil,
            lora: String? = nil,
            maxTokens: Int64? = nil,
            presencePenalty: Double? = nil,
            raw: Bool? = nil,
            repetitionPenalty: Double? = nil,
            responseFormat: Cloudflare.ResponseFormat? = nil,
            seed: Int64? = nil,
            stream: Bool? = nil,
            temperature: Double? = nil,
            topK: Int64? = nil,
            topP: Double? = nil
        ) {
            self.prompt = prompt
            self.frequencyPenalty = frequencyPenalty
            self.lora = lora
            self.maxTokens = maxTokens
            self.presencePenalty = presencePenalty
            self.raw = raw
            self.repetitionPenalty = repetitionPenalty
            self.responseFormat = responseFormat
            self.seed = seed
            self.stream = stream
            self.temperature = temperature
            self.topK = topK
            self.topP = topP
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var messages: [CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.MessagesValue]
        public var frequencyPenalty: Double?
        public var functions: [Cloudflare.Functions]?
        public var maxTokens: Int64?
        public var presencePenalty: Double?
        public var raw: Bool?
        public var repetitionPenalty: Double?
        public var responseFormat: Cloudflare.ResponseFormat?
        public var seed: Int64?
        public var stream: Bool?
        public var temperature: Double?
        public var tools: [CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.Tools]?
        public var topK: Int64?
        public var topP: Double?

        public init(
            messages: [CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.MessagesValue],
            frequencyPenalty: Double? = nil,
            functions: [Cloudflare.Functions]? = nil,
            maxTokens: Int64? = nil,
            presencePenalty: Double? = nil,
            raw: Bool? = nil,
            repetitionPenalty: Double? = nil,
            responseFormat: Cloudflare.ResponseFormat? = nil,
            seed: Int64? = nil,
            stream: Bool? = nil,
            temperature: Double? = nil,
            tools: [CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages.Tools]? = nil,
            topK: Int64? = nil,
            topP: Double? = nil
        ) {
            self.messages = messages
            self.frequencyPenalty = frequencyPenalty
            self.functions = functions
            self.maxTokens = maxTokens
            self.presencePenalty = presencePenalty
            self.raw = raw
            self.repetitionPenalty = repetitionPenalty
            self.responseFormat = responseFormat
            self.seed = seed
            self.stream = stream
            self.temperature = temperature
            self.tools = tools
            self.topK = topK
            self.topP = topP
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageToText.Object.Image {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Double.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Double.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageToText.Object {
    public enum Image: Hashable, Sendable, JSON.Coded {
        indirect case list([Double])
        indirect case text(String)
        case other(JSON)
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageToText {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["image"]) { return .object(try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageToText.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageToText.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageToText {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var image: CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageToText.Object.Image
        public var frequencyPenalty: Double?
        public var maxTokens: Int64?
        public var presencePenalty: Double?
        public var prompt: String?
        public var raw: Bool?
        public var repetitionPenalty: Double?
        public var seed: Int64?
        public var temperature: Double?
        public var topK: Int64?
        public var topP: Double?

        public init(
            image: CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageToText.Object.Image,
            frequencyPenalty: Double? = nil,
            maxTokens: Int64? = nil,
            presencePenalty: Double? = nil,
            prompt: String? = nil,
            raw: Bool? = nil,
            repetitionPenalty: Double? = nil,
            seed: Int64? = nil,
            temperature: Double? = nil,
            topK: Int64? = nil,
            topP: Double? = nil
        ) {
            self.image = image
            self.frequencyPenalty = frequencyPenalty
            self.maxTokens = maxTokens
            self.presencePenalty = presencePenalty
            self.prompt = prompt
            self.raw = raw
            self.repetitionPenalty = repetitionPenalty
            self.seed = seed
            self.temperature = temperature
            self.topK = topK
            self.topP = topP
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageTextToText.Messages.MessagesValue.Content {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageTextToText.Messages.MessagesValue.Content.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageTextToText.Messages.MessagesValue.Content.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageTextToText.Messages.MessagesValue.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var imageUrl: Cloudflare.ImageUrl?
        public var text: String?

        public init(type: String, imageUrl: Cloudflare.ImageUrl? = nil, text: String? = nil) {
            self.type = type
            self.imageUrl = imageUrl
            self.text = text
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageTextToText.Messages.MessagesValue {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageTextToText.Messages.MessagesValue.Content.List])
        case other(JSON)
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageTextToText.Messages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesValue: Hashable, Sendable, JSON.Coded {
        public var content: CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageTextToText.Messages.MessagesValue.Content
        public var role: String

        public init(content: CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageTextToText.Messages.MessagesValue.Content, role: String) {
            self.content = content
            self.role = role
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageTextToText {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["prompt", "image"]) {
                    return .prompt(try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageTextToText.Prompt.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["messages", "image"]) {
                    return .messages(try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageTextToText.Messages.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .prompt(let value): try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageTextToText.Prompt.coder.json(value)
                case .messages(let value): try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageTextToText.Messages.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageTextToText {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Prompt: Hashable, Sendable, JSON.Coded {
        public var image: String
        public var prompt: String
        public var frequencyPenalty: Double?
        public var ignoreEos: Bool?
        public var maxTokens: Int64?
        public var presencePenalty: Double?
        public var repetitionPenalty: Double?
        public var seed: Int64?
        public var temperature: Double?
        public var topK: Int64?
        public var topP: Double?

        public init(
            image: String,
            prompt: String,
            frequencyPenalty: Double? = nil,
            ignoreEos: Bool? = nil,
            maxTokens: Int64? = nil,
            presencePenalty: Double? = nil,
            repetitionPenalty: Double? = nil,
            seed: Int64? = nil,
            temperature: Double? = nil,
            topK: Int64? = nil,
            topP: Double? = nil
        ) {
            self.image = image
            self.prompt = prompt
            self.frequencyPenalty = frequencyPenalty
            self.ignoreEos = ignoreEos
            self.maxTokens = maxTokens
            self.presencePenalty = presencePenalty
            self.repetitionPenalty = repetitionPenalty
            self.seed = seed
            self.temperature = temperature
            self.topK = topK
            self.topP = topP
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageTextToText {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var image: String
        public var messages: [CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageTextToText.Messages.MessagesValue]
        public var frequencyPenalty: Double?
        public var ignoreEos: Bool?
        public var maxTokens: Int64?
        public var presencePenalty: Double?
        public var repetitionPenalty: Double?
        public var seed: Int64?
        public var temperature: Double?
        public var topK: Int64?
        public var topP: Double?

        public init(
            image: String,
            messages: [CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageTextToText.Messages.MessagesValue],
            frequencyPenalty: Double? = nil,
            ignoreEos: Bool? = nil,
            maxTokens: Int64? = nil,
            presencePenalty: Double? = nil,
            repetitionPenalty: Double? = nil,
            seed: Int64? = nil,
            temperature: Double? = nil,
            topK: Int64? = nil,
            topP: Double? = nil
        ) {
            self.image = image
            self.messages = messages
            self.frequencyPenalty = frequencyPenalty
            self.ignoreEos = ignoreEos
            self.maxTokens = maxTokens
            self.presencePenalty = presencePenalty
            self.repetitionPenalty = repetitionPenalty
            self.seed = seed
            self.temperature = temperature
            self.topK = topK
            self.topP = topP
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["text", "target_lang"]) {
                    return .translation(try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.Translation.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["text"]) {
                    do throws(JSON.Error) {
                        return .textClassification(try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextClassification.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["prompt"]) {
                    do throws(JSON.Error) {
                        return .textToImage(try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextToImage.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["prompt"]) { return .textToSpeech(try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextToSpeech.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["text"]) { return .textEmbeddings(try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextEmbeddings.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["input_text"]) { return .summarization(try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.Summarization.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .automaticSpeechRecognition(try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.AutomaticSpeechRecognition.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .imageClassification(try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageClassification.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .objectDetection(try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ObjectDetection.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .textGeneration(try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .imageToText(try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageToText.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .imageTextToText(try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageTextToText.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .multimodalEmbeddings(try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.MultimodalEmbeddings.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textClassification(let value): try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextClassification.coder.json(value)
                case .textToImage(let value): try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextToImage.coder.json(value)
                case .textToSpeech(let value): try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextToSpeech.coder.json(value)
                case .textEmbeddings(let value): try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextEmbeddings.coder.json(value)
                case .automaticSpeechRecognition(let value): try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.AutomaticSpeechRecognition.coder.json(value)
                case .imageClassification(let value): try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageClassification.coder.json(value)
                case .objectDetection(let value): try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ObjectDetection.coder.json(value)
                case .textGeneration(let value): try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.coder.json(value)
                case .translation(let value): try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.Translation.coder.json(value)
                case .summarization(let value): try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.Summarization.coder.json(value)
                case .imageToText(let value): try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageToText.coder.json(value)
                case .imageTextToText(let value): try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageTextToText.coder.json(value)
                case .multimodalEmbeddings(let value): try CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.MultimodalEmbeddings.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextClassification: Hashable, Sendable, JSON.Coded {
        public var text: String

        public init(text: String) {
            self.text = text
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextToImage: Hashable, Sendable, JSON.Coded {
        public var prompt: String
        public var guidance: Double?
        public var height: Int64?
        public var image: [Double]?
        public var imageB64: String?
        public var mask: [Int64]?
        public var negativePrompt: String?
        public var numSteps: Int64?
        public var seed: Int64?
        public var strength: Double?
        public var width: Int64?

        public init(
            prompt: String,
            guidance: Double? = nil,
            height: Int64? = nil,
            image: [Double]? = nil,
            imageB64: String? = nil,
            mask: [Int64]? = nil,
            negativePrompt: String? = nil,
            numSteps: Int64? = nil,
            seed: Int64? = nil,
            strength: Double? = nil,
            width: Int64? = nil
        ) {
            self.prompt = prompt
            self.guidance = guidance
            self.height = height
            self.image = image
            self.imageB64 = imageB64
            self.mask = mask
            self.negativePrompt = negativePrompt
            self.numSteps = numSteps
            self.seed = seed
            self.strength = strength
            self.width = width
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextToSpeech: Hashable, Sendable, JSON.Coded {
        public var prompt: String
        public var lang: String?

        public init(prompt: String, lang: String? = nil) {
            self.prompt = prompt
            self.lang = lang
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextEmbeddings: Hashable, Sendable, JSON.Coded {
        public var text: CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextEmbeddings.Text

        public init(text: CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextEmbeddings.Text) {
            self.text = text
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody {
    public enum AutomaticSpeechRecognition: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.AutomaticSpeechRecognition.Object)
        case other(JSON)
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody {
    public enum ImageClassification: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageClassification.Object)
        case other(JSON)
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody {
    public enum ObjectDetection: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ObjectDetection.Object)
        case other(JSON)
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody {
    public enum TextGeneration: Hashable, Sendable, JSON.Coded {
        indirect case prompt(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Prompt)
        indirect case messages(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.TextGeneration.Messages)
        case other(JSON)
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Translation: Hashable, Sendable, JSON.Coded {
        public var targetLang: String
        public var text: String
        public var sourceLang: String?

        public init(targetLang: String, text: String, sourceLang: String? = nil) {
            self.targetLang = targetLang
            self.text = text
            self.sourceLang = sourceLang
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summarization: Hashable, Sendable, JSON.Coded {
        public var inputText: String
        public var maxLength: Int64?

        public init(inputText: String, maxLength: Int64? = nil) {
            self.inputText = inputText
            self.maxLength = maxLength
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody {
    public enum ImageToText: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageToText.Object)
        case other(JSON)
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody {
    public enum ImageTextToText: Hashable, Sendable, JSON.Coded {
        indirect case prompt(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageTextToText.Prompt)
        indirect case messages(CloudflareContracts12.Accounts.Ai.Run.Request.RunBody.ImageTextToText.Messages)
        case other(JSON)
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Request.RunBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultimodalEmbeddings: Hashable, Sendable, JSON.Coded {
        public var image: String?
        public var text: [String]?

        public init(image: String? = nil, text: [String]? = nil) {
            self.image = image
            self.text = text
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.TextToSpeech {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.TextToSpeech.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.TextToSpeech.Object.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.TextToSpeech {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var audio: String?

        public init(audio: String? = nil) {
            self.audio = audio
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.AutomaticSpeechRecognition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Words: Hashable, Sendable, JSON.Coded {
        public var end: Double?
        public var start: Double?
        public var word: String?

        public init(end: Double? = nil, start: Double? = nil, word: String? = nil) {
            self.end = end
            self.start = start
            self.word = word
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.ObjectList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Box: Hashable, Sendable, JSON.Coded {
        public var xmax: Double?
        public var xmin: Double?
        public var ymax: Double?
        public var ymin: Double?

        public init(xmax: Double? = nil, xmin: Double? = nil, ymax: Double? = nil, ymin: Double? = nil) {
            self.xmax = xmax
            self.xmin = xmin
            self.ymax = ymax
            self.ymin = ymin
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.TextGeneration.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolCalls: Hashable, Sendable, JSON.Coded {
        public var arguments: JSON?
        public var name: String?

        public init(arguments: JSON? = nil, name: String? = nil) {
            self.arguments = arguments
            self.name = name
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.TextGeneration.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var completionTokens: Double?
        public var promptTokens: Double?
        public var totalTokens: Double?

        public init(completionTokens: Double? = nil, promptTokens: Double? = nil, totalTokens: Double? = nil) {
            self.completionTokens = completionTokens
            self.promptTokens = promptTokens
            self.totalTokens = totalTokens
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.TextGeneration {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["response"]) { return .object(try CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.TextGeneration.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.TextGeneration.Object.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.TextGeneration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var response: String
        public var toolCalls: [CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.TextGeneration.Object.ToolCalls]?
        public var usage: CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.TextGeneration.Object.Usage?

        public init(
            response: String,
            toolCalls: [CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.TextGeneration.Object.ToolCalls]? = nil,
            usage: CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.TextGeneration.Object.Usage? = nil
        ) {
            self.response = response
            self.toolCalls = toolCalls
            self.usage = usage
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["text"]) {
                    return .automaticSpeechRecognition(try CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.AutomaticSpeechRecognition.coder.parse(json: json))
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .textClassification(try JSON.Array(Cloudflare.Result25.coder).parse(json: json))
                    } catch {}
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .textToSpeech(try CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.TextToSpeech.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .textEmbeddings(try CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.TextEmbeddings.coder.parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .imageClassification(try JSON.Array(Cloudflare.Result25.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .objectList(try JSON.Array(CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.ObjectList.coder).parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .textGeneration(try CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.TextGeneration.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .translation(try CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.Translation.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .summarization(try CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.Summarization.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .imageToText(try CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.ImageToText.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .imageTextToText(try CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.ImageTextToText.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .multimodalEmbeddings(try CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.MultimodalEmbeddings.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textClassification(let value): try JSON.Array(Cloudflare.Result25.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .textToSpeech(let value): try CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.TextToSpeech.coder.json(value)
                case .textEmbeddings(let value): try CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.TextEmbeddings.coder.json(value)
                case .automaticSpeechRecognition(let value): try CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.AutomaticSpeechRecognition.coder.json(value)
                case .imageClassification(let value): try JSON.Array(Cloudflare.Result25.coder).json(value)
                case .objectList(let value): try JSON.Array(CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.ObjectList.coder).json(value)
                case .textGeneration(let value): try CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.TextGeneration.coder.json(value)
                case .translation(let value): try CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.Translation.coder.json(value)
                case .summarization(let value): try CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.Summarization.coder.json(value)
                case .imageToText(let value): try CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.ImageToText.coder.json(value)
                case .imageTextToText(let value): try CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.ImageTextToText.coder.json(value)
                case .multimodalEmbeddings(let value): try CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.MultimodalEmbeddings.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result {
    public enum TextToSpeech: Hashable, Sendable, JSON.Coded {
        indirect case object(CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.TextToSpeech.Object)
        indirect case text(String)
        case other(JSON)
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextEmbeddings: Hashable, Sendable, JSON.Coded {
        public var data: [[Double]]?
        public var shape: [Double]?

        public init(data: [[Double]]? = nil, shape: [Double]? = nil) {
            self.data = data
            self.shape = shape
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomaticSpeechRecognition: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var vtt: String?
        public var wordCount: Double?
        public var words: [CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.AutomaticSpeechRecognition.Words]?

        public init(text: String, vtt: String? = nil, wordCount: Double? = nil, words: [CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.AutomaticSpeechRecognition.Words]? = nil) {
            self.text = text
            self.vtt = vtt
            self.wordCount = wordCount
            self.words = words
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList: Hashable, Sendable, JSON.Coded {
        public var box: CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.ObjectList.Box?
        public var label: String?
        public var score: Double?

        public init(box: CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.ObjectList.Box? = nil, label: String? = nil, score: Double? = nil) {
            self.box = box
            self.label = label
            self.score = score
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result {
    public enum TextGeneration: Hashable, Sendable, JSON.Coded {
        indirect case object(CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.TextGeneration.Object)
        indirect case text(String)
        case other(JSON)
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Translation: Hashable, Sendable, JSON.Coded {
        public var translatedText: String?

        public init(translatedText: String? = nil) {
            self.translatedText = translatedText
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summarization: Hashable, Sendable, JSON.Coded {
        public var summary: String?

        public init(summary: String? = nil) {
            self.summary = summary
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageToText: Hashable, Sendable, JSON.Coded {
        public var description: String?

        public init(description: String? = nil) {
            self.description = description
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageTextToText: Hashable, Sendable, JSON.Coded {
        public var description: String?

        public init(description: String? = nil) {
            self.description = description
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultimodalEmbeddings: Hashable, Sendable, JSON.Coded {
        public var data: [[Double]]?
        public var shape: [Double]?

        public init(data: [[Double]]? = nil, shape: [Double]? = nil) {
            self.data = data
            self.shape = shape
        }
    }
}

extension CloudflareContracts12.Accounts.Ai.Run.Reply.Run {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case textClassification([Cloudflare.Result25])
        indirect case text(String)
        indirect case textToSpeech(CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.TextToSpeech)
        indirect case textEmbeddings(CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.TextEmbeddings)
        indirect case automaticSpeechRecognition(CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.AutomaticSpeechRecognition)
        indirect case imageClassification([Cloudflare.Result25])
        indirect case objectList([CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.ObjectList])
        indirect case textGeneration(CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.TextGeneration)
        indirect case translation(CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.Translation)
        indirect case summarization(CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.Summarization)
        indirect case imageToText(CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.ImageToText)
        indirect case imageTextToText(CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.ImageTextToText)
        indirect case multimodalEmbeddings(CloudflareContracts12.Accounts.Ai.Run.Reply.Run.Result.MultimodalEmbeddings)
        case other(JSON)
    }
}
