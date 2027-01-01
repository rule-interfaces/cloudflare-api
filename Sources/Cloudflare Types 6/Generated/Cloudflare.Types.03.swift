public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiSearchNamespaceInstanceCreateOrUpdateItemReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result22
        public var success: Bool

        public init(result: Cloudflare.Result22, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiSearchOptions2: Hashable, Sendable, JSON.Coded {
        public var instanceIds: [String]
        public var cache: Cloudflare.Cache?
        public var customMetadata: [String: Cloudflare.AiSearchOptions2.CustomMetadata]?
        public var queryRewrite: Cloudflare.QueryRewrite?
        public var reranking: Cloudflare.Reranking?
        public var retrieval: Cloudflare.Retrieval?

        public init(
            instanceIds: [String],
            cache: Cloudflare.Cache? = nil,
            customMetadata: [String: Cloudflare.AiSearchOptions2.CustomMetadata]? = nil,
            queryRewrite: Cloudflare.QueryRewrite? = nil,
            reranking: Cloudflare.Reranking? = nil,
            retrieval: Cloudflare.Retrieval? = nil
        ) {
            self.instanceIds = instanceIds
            self.cache = cache
            self.customMetadata = customMetadata
            self.queryRewrite = queryRewrite
            self.reranking = reranking
            self.retrieval = retrieval
        }
    }
}

extension Cloudflare.AiSearchOptions2.CustomMetadata {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AiSearchOptions2 {
    public enum CustomMetadata: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Choices: Hashable, Sendable, JSON.Coded {
        public var message: Cloudflare.Messages
        public var index: Int64?

        public init(message: Cloudflare.Messages, index: Int64? = nil) {
            self.message = message
            self.index = index
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Chunks2: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var instanceId: String
        public var score: Double
        public var text: String
        public var type: String
        public var item: Cloudflare.Item?
        public var mediaEndMs: Int64?
        public var mediaStartMs: Int64?
        public var scoringDetails: Cloudflare.ScoringDetails?
        public var sourceMediaType: Cloudflare.Chunks2.SourceMediaType?

        public init(
            id: String,
            instanceId: String,
            score: Double,
            text: String,
            type: String,
            item: Cloudflare.Item? = nil,
            mediaEndMs: Int64? = nil,
            mediaStartMs: Int64? = nil,
            scoringDetails: Cloudflare.ScoringDetails? = nil,
            sourceMediaType: Cloudflare.Chunks2.SourceMediaType? = nil
        ) {
            self.id = id
            self.instanceId = instanceId
            self.score = score
            self.text = text
            self.type = type
            self.item = item
            self.mediaEndMs = mediaEndMs
            self.mediaStartMs = mediaStartMs
            self.scoringDetails = scoringDetails
            self.sourceMediaType = sourceMediaType
        }
    }
}

extension Cloudflare.Chunks2.SourceMediaType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "audio": .audio
            case "video": .video
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .audio: "audio"
        case .video: "video"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Chunks2 {
    public enum SourceMediaType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audio
        case video
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiSearchCreateTokensReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result23
        public let success: Cloudflare.AiSearchCreateTokensReply.Success

        public init(result: Cloudflare.Result23) {
            self.result = result
            self.success = .`true`
        }

        private init(result: Cloudflare.Result23, success: Cloudflare.AiSearchCreateTokensReply.Success) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.AiSearchCreateTokensReply.Success {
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

extension Cloudflare.AiSearchCreateTokensReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaSchemasResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.AaaSchemasResponseCollection.Errors]
        public var messages: [Cloudflare.AaaSchemasResponseCollection.Messages]
        public let success: Cloudflare.AaaSchemasResponseCollection.Success
        public var result: [String: [Cloudflare.AaaEligibility]]?

        public init(errors: [Cloudflare.AaaSchemasResponseCollection.Errors], messages: [Cloudflare.AaaSchemasResponseCollection.Messages], result: [String: [Cloudflare.AaaEligibility]]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.AaaSchemasResponseCollection.Errors],
            messages: [Cloudflare.AaaSchemasResponseCollection.Messages],
            success: Cloudflare.AaaSchemasResponseCollection.Success,
            result: [String: [Cloudflare.AaaEligibility]]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AaaSchemasResponseCollection.Success {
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

extension Cloudflare.AaaSchemasResponseCollection {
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

extension Cloudflare.AaaSchemasResponseCollection {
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

extension Cloudflare.AaaSchemasResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaIdResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.AaaIdResponse.Errors]
        public var messages: [Cloudflare.AaaIdResponse.Messages]
        public let success: Cloudflare.AaaIdResponse.Success
        public var result: Cloudflare.Result?

        public init(errors: [Cloudflare.AaaIdResponse.Errors], messages: [Cloudflare.AaaIdResponse.Messages], result: Cloudflare.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.AaaIdResponse.Errors], messages: [Cloudflare.AaaIdResponse.Messages], success: Cloudflare.AaaIdResponse.Success, result: Cloudflare.Result?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AaaIdResponse.Success {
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

extension Cloudflare.AaaIdResponse {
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

extension Cloudflare.AaaIdResponse {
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

extension Cloudflare.AaaIdResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaComponentsSchemasResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.AaaComponentsSchemasResponseCollection.Errors]
        public var messages: [Cloudflare.AaaComponentsSchemasResponseCollection.Messages]
        public let success: Cloudflare.AaaComponentsSchemasResponseCollection.Success
        public var result: [Cloudflare.AaaPagerduty]?

        public init(
            errors: [Cloudflare.AaaComponentsSchemasResponseCollection.Errors],
            messages: [Cloudflare.AaaComponentsSchemasResponseCollection.Messages],
            result: [Cloudflare.AaaPagerduty]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.AaaComponentsSchemasResponseCollection.Errors],
            messages: [Cloudflare.AaaComponentsSchemasResponseCollection.Messages],
            success: Cloudflare.AaaComponentsSchemasResponseCollection.Success,
            result: [Cloudflare.AaaPagerduty]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AaaComponentsSchemasResponseCollection.Success {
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

extension Cloudflare.AaaComponentsSchemasResponseCollection {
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

extension Cloudflare.AaaComponentsSchemasResponseCollection {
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

extension Cloudflare.AaaComponentsSchemasResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaHistoryComponentsSchemasResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.AaaHistoryComponentsSchemasResponseCollection.Errors]
        public var messages: [Cloudflare.AaaHistoryComponentsSchemasResponseCollection.Messages]
        public let success: Cloudflare.AaaHistoryComponentsSchemasResponseCollection.Success
        public var resultInfo: JSON?
        public var result: [Cloudflare.AaaHistory]?

        public init(
            errors: [Cloudflare.AaaHistoryComponentsSchemasResponseCollection.Errors],
            messages: [Cloudflare.AaaHistoryComponentsSchemasResponseCollection.Messages],
            resultInfo: JSON? = nil,
            result: [Cloudflare.AaaHistory]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.AaaHistoryComponentsSchemasResponseCollection.Errors],
            messages: [Cloudflare.AaaHistoryComponentsSchemasResponseCollection.Messages],
            success: Cloudflare.AaaHistoryComponentsSchemasResponseCollection.Success,
            resultInfo: JSON?,
            result: [Cloudflare.AaaHistory]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AaaHistoryComponentsSchemasResponseCollection.Success {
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

extension Cloudflare.AaaHistoryComponentsSchemasResponseCollection {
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

extension Cloudflare.AaaHistoryComponentsSchemasResponseCollection {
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

extension Cloudflare.AaaHistoryComponentsSchemasResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaUnsubscribeEmailSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.AaaUnsubscribeEmailSingleResponse.Errors]
        public var messages: [Cloudflare.AaaUnsubscribeEmailSingleResponse.Messages]
        public let success: Cloudflare.AaaUnsubscribeEmailSingleResponse.Success
        public var result: Cloudflare.AaaUnsubscribeEmail?

        public init(errors: [Cloudflare.AaaUnsubscribeEmailSingleResponse.Errors], messages: [Cloudflare.AaaUnsubscribeEmailSingleResponse.Messages], result: Cloudflare.AaaUnsubscribeEmail? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.AaaUnsubscribeEmailSingleResponse.Errors],
            messages: [Cloudflare.AaaUnsubscribeEmailSingleResponse.Messages],
            success: Cloudflare.AaaUnsubscribeEmailSingleResponse.Success,
            result: Cloudflare.AaaUnsubscribeEmail?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AaaUnsubscribeEmailSingleResponse.Success {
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

extension Cloudflare.AaaUnsubscribeEmailSingleResponse {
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

extension Cloudflare.AaaUnsubscribeEmailSingleResponse {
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

extension Cloudflare.AaaUnsubscribeEmailSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaUnsubscribeEmailPostSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.AaaUnsubscribeEmailPostSingleResponse.Errors]
        public var messages: [Cloudflare.AaaUnsubscribeEmailPostSingleResponse.Messages]
        public let success: Cloudflare.AaaUnsubscribeEmailPostSingleResponse.Success
        public var result: Cloudflare.AaaUnsubscribeEmailPost?

        public init(
            errors: [Cloudflare.AaaUnsubscribeEmailPostSingleResponse.Errors],
            messages: [Cloudflare.AaaUnsubscribeEmailPostSingleResponse.Messages],
            result: Cloudflare.AaaUnsubscribeEmailPost? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.AaaUnsubscribeEmailPostSingleResponse.Errors],
            messages: [Cloudflare.AaaUnsubscribeEmailPostSingleResponse.Messages],
            success: Cloudflare.AaaUnsubscribeEmailPostSingleResponse.Success,
            result: Cloudflare.AaaUnsubscribeEmailPost?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AaaUnsubscribeEmailPostSingleResponse.Success {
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

extension Cloudflare.AaaUnsubscribeEmailPostSingleResponse {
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

extension Cloudflare.AaaUnsubscribeEmailPostSingleResponse {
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

extension Cloudflare.AaaUnsubscribeEmailPostSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaMechanisms: Hashable, Sendable, JSON.Coded {
        public var email: [Cloudflare.Email]?
        public var pagerduty: [Cloudflare.Result]?
        public var webhooks: [Cloudflare.Result]?

        public init(email: [Cloudflare.Email]? = nil, pagerduty: [Cloudflare.Result]? = nil, webhooks: [Cloudflare.Result]? = nil) {
            self.email = email
            self.pagerduty = pagerduty
            self.webhooks = webhooks
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaSilencesComponentsSchemasResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.AaaSilencesComponentsSchemasResponseCollection.Errors]
        public var messages: [Cloudflare.AaaSilencesComponentsSchemasResponseCollection.Messages]
        public let success: Cloudflare.AaaSilencesComponentsSchemasResponseCollection.Success
        public var result: [Cloudflare.AaaSilence]?

        public init(
            errors: [Cloudflare.AaaSilencesComponentsSchemasResponseCollection.Errors],
            messages: [Cloudflare.AaaSilencesComponentsSchemasResponseCollection.Messages],
            result: [Cloudflare.AaaSilence]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.AaaSilencesComponentsSchemasResponseCollection.Errors],
            messages: [Cloudflare.AaaSilencesComponentsSchemasResponseCollection.Messages],
            success: Cloudflare.AaaSilencesComponentsSchemasResponseCollection.Success,
            result: [Cloudflare.AaaSilence]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AaaSilencesComponentsSchemasResponseCollection.Success {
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

extension Cloudflare.AaaSilencesComponentsSchemasResponseCollection {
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

extension Cloudflare.AaaSilencesComponentsSchemasResponseCollection {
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

extension Cloudflare.AaaSilencesComponentsSchemasResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaSilenceComponentsSchemasResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.AaaSilenceComponentsSchemasResponseCollection.Errors]
        public var messages: [Cloudflare.AaaSilenceComponentsSchemasResponseCollection.Messages]
        public let success: Cloudflare.AaaSilenceComponentsSchemasResponseCollection.Success
        public var result: Cloudflare.AaaSilence?

        public init(
            errors: [Cloudflare.AaaSilenceComponentsSchemasResponseCollection.Errors],
            messages: [Cloudflare.AaaSilenceComponentsSchemasResponseCollection.Messages],
            result: Cloudflare.AaaSilence? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.AaaSilenceComponentsSchemasResponseCollection.Errors],
            messages: [Cloudflare.AaaSilenceComponentsSchemasResponseCollection.Messages],
            success: Cloudflare.AaaSilenceComponentsSchemasResponseCollection.Success,
            result: Cloudflare.AaaSilence?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AaaSilenceComponentsSchemasResponseCollection.Success {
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

extension Cloudflare.AaaSilenceComponentsSchemasResponseCollection {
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

extension Cloudflare.AaaSilenceComponentsSchemasResponseCollection {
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

extension Cloudflare.AaaSilenceComponentsSchemasResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArtTopNResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ArtAPIError]
        public var messages: [Cloudflare.ArtAPIMessage]
        public var result: [JSON]
        public var success: Bool

        public init(errors: [Cloudflare.ArtAPIError], messages: [Cloudflare.ArtAPIMessage], result: [JSON], success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArtSummaryResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ArtAPIError]
        public var messages: [Cloudflare.ArtAPIMessage]
        public var result: Cloudflare.ArtSummaryResult
        public var success: Bool

        public init(errors: [Cloudflare.ArtAPIError], messages: [Cloudflare.ArtAPIMessage], result: Cloudflare.ArtSummaryResult, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArtDataSecurityFindingsTimeseriesResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ArtAPIError]
        public var messages: [Cloudflare.ArtAPIMessage]
        public var result: Cloudflare.ArtDataSecurityFindingsTimeseriesResult
        public var success: Bool

        public init(errors: [Cloudflare.ArtAPIError], messages: [Cloudflare.ArtAPIMessage], result: Cloudflare.ArtDataSecurityFindingsTimeseriesResult, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArtTimeseriesResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ArtAPIError]
        public var messages: [Cloudflare.ArtAPIMessage]
        public var result: Cloudflare.ArtTimeseriesResult
        public var success: Bool

        public init(errors: [Cloudflare.ArtAPIError], messages: [Cloudflare.ArtAPIMessage], result: Cloudflare.ArtTimeseriesResult, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalyticsSqlSqlQueryResponse: Hashable, Sendable, JSON.Coded {
        public var data: [JSON]
        public var rows: Int64
        public var statistics: Cloudflare.AnalyticsSqlSqlQueryStatistics

        public init(data: [JSON], rows: Int64, statistics: Cloudflare.AnalyticsSqlSqlQueryStatistics) {
            self.data = data
            self.rows = rows
            self.statistics = statistics
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalyticsSqlClickHouseJsonQueryResponse: Hashable, Sendable, JSON.Coded {
        public var data: [JSON]
        public var meta: [Cloudflare.AnalyticsSqlClickHouseJsonQueryResponse.Meta]
        public var rows: Int64
        public var rowsBeforeLimitAtLeast: Int64
        public var statistics: Cloudflare.AnalyticsSqlSqlQueryStatistics

        public init(data: [JSON], meta: [Cloudflare.AnalyticsSqlClickHouseJsonQueryResponse.Meta], rows: Int64, rowsBeforeLimitAtLeast: Int64, statistics: Cloudflare.AnalyticsSqlSqlQueryStatistics) {
            self.data = data
            self.meta = meta
            self.rows = rows
            self.rowsBeforeLimitAtLeast = rowsBeforeLimitAtLeast
            self.statistics = statistics
        }
    }
}

extension Cloudflare.AnalyticsSqlClickHouseJsonQueryResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String

        public init(name: String, type: String) {
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare {
    public enum AnalyticsSqlSqlQueryScope: Hashable, Sendable, JSON.Coded {
        indirect case analyticsSqlSqlQueryAccountScope(Cloudflare.AnalyticsSqlSqlQueryAccountScope)
        indirect case analyticsSqlSqlQueryZoneScope(Cloudflare.AnalyticsSqlSqlQueryZoneScope)
        case other(JSON)
    }
}

extension Cloudflare.AnalyticsSqlSqlQueryScope {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["accountTag"]) { return .analyticsSqlSqlQueryAccountScope(try Cloudflare.AnalyticsSqlSqlQueryAccountScope.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["zoneTag"]) { return .analyticsSqlSqlQueryZoneScope(try Cloudflare.AnalyticsSqlSqlQueryZoneScope.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .analyticsSqlSqlQueryAccountScope(let value): try Cloudflare.AnalyticsSqlSqlQueryAccountScope.coder.json(value)
                case .analyticsSqlSqlQueryZoneScope(let value): try Cloudflare.AnalyticsSqlSqlQueryZoneScope.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalyticsEngineJsonFormatResponse: Hashable, Sendable, JSON.Coded {
        public var data: [JSON]
        public var meta: [Cloudflare.Meta]
        public var rows: Int64

        public init(data: [JSON], meta: [Cloudflare.Meta], rows: Int64) {
            self.data = data
            self.meta = meta
            self.rows = rows
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArgoConfigCountZonesResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Int64
        public let success: Cloudflare.ArgoConfigCountZonesResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Int64) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Int64, success: Cloudflare.ArgoConfigCountZonesResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ArgoConfigCountZonesResponse.Success {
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

extension Cloudflare.ArgoConfigCountZonesResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct BillableUsageApiUsageInfoResponse: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.BillableUsageApiUsageInfoResponse.Result
        public let success: Cloudflare.BillableUsageApiUsageInfoResponse.Success
        public var errors: [Cloudflare.BillableUsageApiMessage]?
        public var messages: [Cloudflare.BillableUsageApiMessage]?

        public init(result: Cloudflare.BillableUsageApiUsageInfoResponse.Result, errors: [Cloudflare.BillableUsageApiMessage]? = nil, messages: [Cloudflare.BillableUsageApiMessage]? = nil) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(
            result: Cloudflare.BillableUsageApiUsageInfoResponse.Result,
            success: Cloudflare.BillableUsageApiUsageInfoResponse.Success,
            errors: [Cloudflare.BillableUsageApiMessage]?,
            messages: [Cloudflare.BillableUsageApiMessage]?
        ) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare.BillableUsageApiUsageInfoResponse.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subscriptions: Hashable, Sendable, JSON.Coded {
        public var billingCycleAnchorTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var startTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            billingCycleAnchorTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            startTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.billingCycleAnchorTimestamp = billingCycleAnchorTimestamp
            self.id = id
            self.startTimestamp = startTimestamp
            self.endTimestamp = endTimestamp
        }
    }
}

extension Cloudflare.BillableUsageApiUsageInfoResponse.Success {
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

extension Cloudflare.BillableUsageApiUsageInfoResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var covered: Bool
        public var subscriptions: [Cloudflare.BillableUsageApiUsageInfoResponse.Result.Subscriptions]

        public init(covered: Bool, subscriptions: [Cloudflare.BillableUsageApiUsageInfoResponse.Result.Subscriptions]) {
            self.covered = covered
            self.subscriptions = subscriptions
        }
    }
}

extension Cloudflare.BillableUsageApiUsageInfoResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
