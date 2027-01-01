public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_12
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsResponseRule: Hashable, Sendable, JSON.Coded {
        public var action: String
        public var enabled: Bool
        public var expression: String
        public var id: String
        public var ref: String
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var version: String
        public var actionParameters: Cloudflare.RulesetsResponseRule.ActionParameters?
        public var categories: [String]?
        public var description: String?
        public var exposedCredentialCheck: Cloudflare.RulesetsRuleExposedCredentialCheck?
        public var logging: Cloudflare.RulesetsRuleLogging?
        public var ratelimit: Cloudflare.RulesetsRuleRatelimit?

        public init(
            action: String,
            enabled: Bool,
            expression: String,
            id: String,
            ref: String,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            version: String,
            actionParameters: Cloudflare.RulesetsResponseRule.ActionParameters? = nil,
            categories: [String]? = nil,
            description: String? = nil,
            exposedCredentialCheck: Cloudflare.RulesetsRuleExposedCredentialCheck? = nil,
            logging: Cloudflare.RulesetsRuleLogging? = nil,
            ratelimit: Cloudflare.RulesetsRuleRatelimit? = nil
        ) {
            self.action = action
            self.enabled = enabled
            self.expression = expression
            self.id = id
            self.ref = ref
            self.lastUpdated = lastUpdated
            self.version = version
            self.actionParameters = actionParameters
            self.categories = categories
            self.description = description
            self.exposedCredentialCheck = exposedCredentialCheck
            self.logging = logging
            self.ratelimit = ratelimit
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.Response {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseValue: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var contentType: String
        public var statusCode: Int64
        public var headers: [Cloudflare.RulesetsResponseHeader]?

        public init(content: String, contentType: String, statusCode: Int64, headers: [Cloudflare.RulesetsResponseHeader]? = nil) {
            self.content = content
            self.contentType = contentType
            self.statusCode = statusCode
            self.headers = headers
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.Algorithms.AlgorithmsValue.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "auto": .auto
            case "default": .`default`
            case "gzip": .gzip
            case "brotli": .brotli
            case "zstd": .zstd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .auto: "auto"
        case .`default`: "default"
        case .gzip: "gzip"
        case .brotli: "brotli"
        case .zstd: "zstd"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.Algorithms.AlgorithmsValue {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case auto
        case `default`
        case gzip
        case brotli
        case zstd
        case other(String)
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.Algorithms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlgorithmsValue: Hashable, Sendable, JSON.Coded {
        public var name: Cloudflare.RulesetsResponseRule.ActionParameters.Algorithms.AlgorithmsValue.Name?

        public init(name: Cloudflare.RulesetsResponseRule.ActionParameters.Algorithms.AlgorithmsValue.Name? = nil) {
            self.name = name
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.CookieFields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CookieFieldsValue: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.CookieFields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RawResponseFields: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var preserveDuplicates: Bool?

        public init(name: String, preserveDuplicates: Bool? = nil) {
            self.name = name
            self.preserveDuplicates = preserveDuplicates
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.CookieFields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestFields: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.CookieFields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFields: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var preserveDuplicates: Bool?

        public init(name: String, preserveDuplicates: Bool? = nil) {
            self.name = name
            self.preserveDuplicates = preserveDuplicates
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.CookieFields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformedRequestFields: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.AddStaticHeader.Operation {
    public var description: String { rawValue }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.AddStaticHeader {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case add
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.AddDynamicHeader.Operation {
    public var description: String { rawValue }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.AddDynamicHeader {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case add
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.SetStaticHeader.Operation {
    public var description: String { rawValue }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.SetStaticHeader {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case set
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.SetDynamicHeader.Operation {
    public var description: String { rawValue }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.SetDynamicHeader {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case set
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.RemoveHeader.Operation {
    public var description: String { rawValue }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.RemoveHeader {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case remove
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["operation"] == .string("add") {
                    do throws(JSON.Error) {
                        return .addStaticHeader(try Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.AddStaticHeader.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["operation"] == .string("add") {
                    return .addDynamicHeader(try Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.AddDynamicHeader.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("set") {
                    do throws(JSON.Error) {
                        return .setStaticHeader(try Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.SetStaticHeader.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["operation"] == .string("set") {
                    return .setDynamicHeader(try Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.SetDynamicHeader.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("remove") {
                    return .removeHeader(try Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.RemoveHeader.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .addStaticHeader(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.AddStaticHeader.coder.json(value)
                case .addDynamicHeader(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.AddDynamicHeader.coder.json(value)
                case .setStaticHeader(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.SetStaticHeader.coder.json(value)
                case .setDynamicHeader(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.SetDynamicHeader.coder.json(value)
                case .removeHeader(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.RemoveHeader.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddStaticHeader: Hashable, Sendable, JSON.Coded {
        public let operation: Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.AddStaticHeader.Operation
        public var value: String

        public init(value: String) {
            self.value = value
            self.operation = .add
        }

        private init(operation: Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.AddStaticHeader.Operation, value: String) {
            self.operation = operation
            self.value = value
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddDynamicHeader: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public let operation: Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.AddDynamicHeader.Operation

        public init(expression: String) {
            self.expression = expression
            self.operation = .add
        }

        private init(expression: String, operation: Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.AddDynamicHeader.Operation) {
            self.expression = expression
            self.operation = operation
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetStaticHeader: Hashable, Sendable, JSON.Coded {
        public let operation: Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.SetStaticHeader.Operation
        public var value: String

        public init(value: String) {
            self.value = value
            self.operation = .set
        }

        private init(operation: Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.SetStaticHeader.Operation, value: String) {
            self.operation = operation
            self.value = value
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetDynamicHeader: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public let operation: Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.SetDynamicHeader.Operation

        public init(expression: String) {
            self.expression = expression
            self.operation = .set
        }

        private init(expression: String, operation: Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.SetDynamicHeader.Operation) {
            self.expression = expression
            self.operation = operation
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveHeader: Hashable, Sendable, JSON.Coded {
        public let operation: Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.RemoveHeader.Operation

        public init() {
            self.operation = .remove
        }

        private init(operation: Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.RemoveHeader.Operation) {
            self.operation = operation
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.Uri {
    public enum Headers: Hashable, Sendable, JSON.Coded {
        indirect case addStaticHeader(Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.AddStaticHeader)
        indirect case addDynamicHeader(Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.AddDynamicHeader)
        indirect case setStaticHeader(Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.SetStaticHeader)
        indirect case setDynamicHeader(Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.SetDynamicHeader)
        indirect case removeHeader(Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers.RemoveHeader)
        case other(JSON)
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.ContentType.ContentTypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "application/json": .applicationJson
            case "text/html": .textHtml
            case "text/plain": .textPlain
            case "text/xml": .textXml
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .applicationJson: "application/json"
        case .textHtml: "text/html"
        case .textPlain: "text/plain"
        case .textXml: "text/xml"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.ContentType {
    public enum ContentTypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case applicationJson
        case textHtml
        case textPlain
        case textXml
        case other(String)
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.AddCacheTagsValues.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.AddCacheTagsValues {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case set
        case other(String)
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.AddCacheTagsExpression.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.AddCacheTagsExpression {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case set
        case other(String)
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.RemoveCacheTagsValues.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.RemoveCacheTagsValues {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case set
        case other(String)
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.RemoveCacheTagsExpression.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.RemoveCacheTagsExpression {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case set
        case other(String)
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.SetCacheTagsValues.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.SetCacheTagsValues {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case set
        case other(String)
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.SetCacheTagsExpression.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.SetCacheTagsExpression {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case set
        case other(String)
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.`Any` {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["operation", "values"]) {
                    do throws(JSON.Error) {
                        return .addCacheTagsValues(try Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.AddCacheTagsValues.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["operation", "expression"]) {
                    do throws(JSON.Error) {
                        return .addCacheTagsExpression(try Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.AddCacheTagsExpression.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["operation", "values"]) {
                    do throws(JSON.Error) {
                        return .removeCacheTagsValues(try Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.RemoveCacheTagsValues.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["operation", "expression"]) {
                    do throws(JSON.Error) {
                        return .removeCacheTagsExpression(try Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.RemoveCacheTagsExpression.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["operation", "values"]) {
                    return .setCacheTagsValues(try Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.SetCacheTagsValues.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["operation", "expression"]) {
                    return .setCacheTagsExpression(try Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.SetCacheTagsExpression.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .addCacheTagsValues(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.AddCacheTagsValues.coder.json(value)
                case .addCacheTagsExpression(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.AddCacheTagsExpression.coder.json(value)
                case .removeCacheTagsValues(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.RemoveCacheTagsValues.coder.json(value)
                case .removeCacheTagsExpression(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.RemoveCacheTagsExpression.coder.json(value)
                case .setCacheTagsValues(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.SetCacheTagsValues.coder.json(value)
                case .setCacheTagsExpression(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.SetCacheTagsExpression.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddCacheTagsValues: Hashable, Sendable, JSON.Coded {
        public var operation: Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.AddCacheTagsValues.Operation
        public var values: [String]

        public init(operation: Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.AddCacheTagsValues.Operation, values: [String]) {
            self.operation = operation
            self.values = values
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddCacheTagsExpression: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var operation: Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.AddCacheTagsExpression.Operation

        public init(expression: String, operation: Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.AddCacheTagsExpression.Operation) {
            self.expression = expression
            self.operation = operation
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveCacheTagsValues: Hashable, Sendable, JSON.Coded {
        public var operation: Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.RemoveCacheTagsValues.Operation
        public var values: [String]

        public init(operation: Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.RemoveCacheTagsValues.Operation, values: [String]) {
            self.operation = operation
            self.values = values
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveCacheTagsExpression: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var operation: Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.RemoveCacheTagsExpression.Operation

        public init(expression: String, operation: Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.RemoveCacheTagsExpression.Operation) {
            self.expression = expression
            self.operation = operation
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetCacheTagsValues: Hashable, Sendable, JSON.Coded {
        public var operation: Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.SetCacheTagsValues.Operation
        public var values: [String]

        public init(operation: Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.SetCacheTagsValues.Operation, values: [String]) {
            self.operation = operation
            self.values = values
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetCacheTagsExpression: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var operation: Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.SetCacheTagsExpression.Operation

        public init(expression: String, operation: Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.SetCacheTagsExpression.Operation) {
            self.expression = expression
            self.operation = operation
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.AutomaticHttpsRewrites.Polish {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "lossless": .lossless
            case "lossy": .lossy
            case "webp": .webp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .lossless: "lossless"
        case .lossy: "lossy"
        case .webp: "webp"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.AutomaticHttpsRewrites.RequestBodyBuffering {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "standard": .standard
            case "full": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .standard: "standard"
        case .full: "full"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.AutomaticHttpsRewrites.ResponseBodyBuffering {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.AutomaticHttpsRewrites.SecurityLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "essentially_off": .essentiallyOff
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "under_attack": .underAttack
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .essentiallyOff: "essentially_off"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .underAttack: "under_attack"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.AutomaticHttpsRewrites.Ssl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "flexible": .flexible
            case "full": .full
            case "strict": .strict
            case "origin_pull": .originPull
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .flexible: "flexible"
        case .full: "full"
        case .strict: "strict"
        case .originPull: "origin_pull"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.AutomaticHttpsRewrites {
    public enum Polish: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case lossless
        case lossy
        case webp
        case other(String)
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.AutomaticHttpsRewrites {
    public enum RequestBodyBuffering: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case standard
        case full
        case other(String)
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.AutomaticHttpsRewrites {
    public enum ResponseBodyBuffering: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case standard
        case other(String)
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.AutomaticHttpsRewrites {
    public enum SecurityLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case essentiallyOff
        case low
        case medium
        case high
        case underAttack
        case other(String)
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.AutomaticHttpsRewrites {
    public enum Ssl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case flexible
        case full
        case strict
        case originPull
        case other(String)
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.Current.Phases {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ddos_l4": .ddosL4
            case "ddos_l7": .ddosL7
            case "http_config_settings": .httpConfigSettings
            case "http_custom_errors": .httpCustomErrors
            case "http_log_custom_fields": .httpLogCustomFields
            case "http_ratelimit": .httpRatelimit
            case "http_request_cache_settings": .httpRequestCacheSettings
            case "http_request_dynamic_redirect": .httpRequestDynamicRedirect
            case "http_request_firewall_custom": .httpRequestFirewallCustom
            case "http_request_firewall_managed": .httpRequestFirewallManaged
            case "http_request_late_transform": .httpRequestLateTransform
            case "http_request_origin": .httpRequestOrigin
            case "http_request_redirect": .httpRequestRedirect
            case "http_request_sanitize": .httpRequestSanitize
            case "http_request_sbfm": .httpRequestSbfm
            case "http_request_transform": .httpRequestTransform
            case "http_response_cache_settings": .httpResponseCacheSettings
            case "http_response_compression": .httpResponseCompression
            case "http_response_firewall_custom": .httpResponseFirewallCustom
            case "http_response_firewall_managed": .httpResponseFirewallManaged
            case "http_response_headers_transform": .httpResponseHeadersTransform
            case "magic_transit": .magicTransit
            case "magic_transit_ids_managed": .magicTransitIdsManaged
            case "magic_transit_managed": .magicTransitManaged
            case "magic_transit_ratelimit": .magicTransitRatelimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ddosL4: "ddos_l4"
        case .ddosL7: "ddos_l7"
        case .httpConfigSettings: "http_config_settings"
        case .httpCustomErrors: "http_custom_errors"
        case .httpLogCustomFields: "http_log_custom_fields"
        case .httpRatelimit: "http_ratelimit"
        case .httpRequestCacheSettings: "http_request_cache_settings"
        case .httpRequestDynamicRedirect: "http_request_dynamic_redirect"
        case .httpRequestFirewallCustom: "http_request_firewall_custom"
        case .httpRequestFirewallManaged: "http_request_firewall_managed"
        case .httpRequestLateTransform: "http_request_late_transform"
        case .httpRequestOrigin: "http_request_origin"
        case .httpRequestRedirect: "http_request_redirect"
        case .httpRequestSanitize: "http_request_sanitize"
        case .httpRequestSbfm: "http_request_sbfm"
        case .httpRequestTransform: "http_request_transform"
        case .httpResponseCacheSettings: "http_response_cache_settings"
        case .httpResponseCompression: "http_response_compression"
        case .httpResponseFirewallCustom: "http_response_firewall_custom"
        case .httpResponseFirewallManaged: "http_response_firewall_managed"
        case .httpResponseHeadersTransform: "http_response_headers_transform"
        case .magicTransit: "magic_transit"
        case .magicTransitIdsManaged: "magic_transit_ids_managed"
        case .magicTransitManaged: "magic_transit_managed"
        case .magicTransitRatelimit: "magic_transit_ratelimit"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.Current.Products {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bic": .bic
            case "hot": .hot
            case "rateLimit": .rateLimit
            case "securityLevel": .securityLevel
            case "uaBlock": .uaBlock
            case "waf": .waf
            case "zoneLockdown": .zoneLockdown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bic: "bic"
        case .hot: "hot"
        case .rateLimit: "rateLimit"
        case .securityLevel: "securityLevel"
        case .uaBlock: "uaBlock"
        case .waf: "waf"
        case .zoneLockdown: "zoneLockdown"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.Current {
    public enum Phases: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ddosL4
        case ddosL7
        case httpConfigSettings
        case httpCustomErrors
        case httpLogCustomFields
        case httpRatelimit
        case httpRequestCacheSettings
        case httpRequestDynamicRedirect
        case httpRequestFirewallCustom
        case httpRequestFirewallManaged
        case httpRequestLateTransform
        case httpRequestOrigin
        case httpRequestRedirect
        case httpRequestSanitize
        case httpRequestSbfm
        case httpRequestTransform
        case httpResponseCacheSettings
        case httpResponseCompression
        case httpResponseFirewallCustom
        case httpResponseFirewallManaged
        case httpResponseHeadersTransform
        case magicTransit
        case magicTransitIdsManaged
        case magicTransitManaged
        case magicTransitRatelimit
        case other(String)
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters.Current {
    public enum Products: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bic
        case hot
        case rateLimit
        case securityLevel
        case uaBlock
        case waf
        case zoneLockdown
        case other(String)
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["algorithms"]) { return .algorithms(try Cloudflare.RulesetsResponseRule.ActionParameters.Algorithms.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["id"]) { return .id(try Cloudflare.RulesetsResponseRule.ActionParameters.Id.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["increment"]) { return .increment(try Cloudflare.RulesetsResponseRule.ActionParameters.Increment.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["content_type"]) { return .contentType(try Cloudflare.RulesetsResponseRule.ActionParameters.ContentType.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["link_maze"]) { return .linkMaze(try Cloudflare.RulesetsResponseRule.ActionParameters.LinkMaze.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .response(try Cloudflare.RulesetsResponseRule.ActionParameters.Response.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .actionParameters(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .cookieFields(try Cloudflare.RulesetsResponseRule.ActionParameters.CookieFields.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .fromList(try Cloudflare.RulesetsResponseRule.ActionParameters.FromList.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .uri(try Cloudflare.RulesetsResponseRule.ActionParameters.Uri.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .hostHeader(try Cloudflare.RulesetsResponseRule.ActionParameters.HostHeader.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .immutable(try Cloudflare.RulesetsResponseRule.ActionParameters.Immutable.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .additionalCacheablePorts(try Cloudflare.RulesetsResponseRule.ActionParameters.AdditionalCacheablePorts.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .any(try Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .automaticHttpsRewrites(try Cloudflare.RulesetsResponseRule.ActionParameters.AutomaticHttpsRewrites.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .current(try Cloudflare.RulesetsResponseRule.ActionParameters.Current.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .response(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.Response.coder.json(value)
                case .actionParameters(let value): try JSON.coder.json(value)
                case .algorithms(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.Algorithms.coder.json(value)
                case .id(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.Id.coder.json(value)
                case .cookieFields(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.CookieFields.coder.json(value)
                case .fromList(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.FromList.coder.json(value)
                case .uri(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.Uri.coder.json(value)
                case .hostHeader(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.HostHeader.coder.json(value)
                case .increment(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.Increment.coder.json(value)
                case .contentType(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.ContentType.coder.json(value)
                case .immutable(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.Immutable.coder.json(value)
                case .additionalCacheablePorts(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.AdditionalCacheablePorts.coder.json(value)
                case .any(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.coder.json(value)
                case .automaticHttpsRewrites(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.AutomaticHttpsRewrites.coder.json(value)
                case .current(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.Current.coder.json(value)
                case .linkMaze(let value): try Cloudflare.RulesetsResponseRule.ActionParameters.LinkMaze.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Response: Hashable, Sendable, JSON.Coded {
        public var response: Cloudflare.RulesetsResponseRule.ActionParameters.Response.ResponseValue?

        public init(response: Cloudflare.RulesetsResponseRule.ActionParameters.Response.ResponseValue? = nil) {
            self.response = response
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Algorithms: Hashable, Sendable, JSON.Coded {
        public var algorithms: [Cloudflare.RulesetsResponseRule.ActionParameters.Algorithms.AlgorithmsValue]

        public init(algorithms: [Cloudflare.RulesetsResponseRule.ActionParameters.Algorithms.AlgorithmsValue]) {
            self.algorithms = algorithms
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Id: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var matchedData: Cloudflare.RulesetsExecuteMatchedData?
        public var overrides: Cloudflare.RulesetsExecuteOverrides?

        public init(id: String, matchedData: Cloudflare.RulesetsExecuteMatchedData? = nil, overrides: Cloudflare.RulesetsExecuteOverrides? = nil) {
            self.id = id
            self.matchedData = matchedData
            self.overrides = overrides
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CookieFields: Hashable, Sendable, JSON.Coded {
        public var cookieFields: [Cloudflare.RulesetsResponseRule.ActionParameters.CookieFields.CookieFieldsValue]?
        public var rawResponseFields: [Cloudflare.RulesetsResponseRule.ActionParameters.CookieFields.RawResponseFields]?
        public var requestFields: [Cloudflare.RulesetsResponseRule.ActionParameters.CookieFields.RequestFields]?
        public var responseFields: [Cloudflare.RulesetsResponseRule.ActionParameters.CookieFields.ResponseFields]?
        public var transformedRequestFields: [Cloudflare.RulesetsResponseRule.ActionParameters.CookieFields.TransformedRequestFields]?

        public init(
            cookieFields: [Cloudflare.RulesetsResponseRule.ActionParameters.CookieFields.CookieFieldsValue]? = nil,
            rawResponseFields: [Cloudflare.RulesetsResponseRule.ActionParameters.CookieFields.RawResponseFields]? = nil,
            requestFields: [Cloudflare.RulesetsResponseRule.ActionParameters.CookieFields.RequestFields]? = nil,
            responseFields: [Cloudflare.RulesetsResponseRule.ActionParameters.CookieFields.ResponseFields]? = nil,
            transformedRequestFields: [Cloudflare.RulesetsResponseRule.ActionParameters.CookieFields.TransformedRequestFields]? = nil
        ) {
            self.cookieFields = cookieFields
            self.rawResponseFields = rawResponseFields
            self.requestFields = requestFields
            self.responseFields = responseFields
            self.transformedRequestFields = transformedRequestFields
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FromList: Hashable, Sendable, JSON.Coded {
        public var fromList: Cloudflare.RulesetsRedirectFromList?
        public var fromValue: Cloudflare.RulesetsRedirectFromValue?

        public init(fromList: Cloudflare.RulesetsRedirectFromList? = nil, fromValue: Cloudflare.RulesetsRedirectFromValue? = nil) {
            self.fromList = fromList
            self.fromValue = fromValue
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Uri: Hashable, Sendable, JSON.Coded {
        public var headers: [String: Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers]?
        public var uri: Cloudflare.RulesetsRewriteUri?

        public init(headers: [String: Cloudflare.RulesetsResponseRule.ActionParameters.Uri.Headers]? = nil, uri: Cloudflare.RulesetsRewriteUri? = nil) {
            self.headers = headers
            self.uri = uri
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostHeader: Hashable, Sendable, JSON.Coded {
        public var hostHeader: String?
        public var origin: Cloudflare.RulesetsRouteOrigin?
        public var sni: Cloudflare.RulesetsRouteSNI?

        public init(hostHeader: String? = nil, origin: Cloudflare.RulesetsRouteOrigin? = nil, sni: Cloudflare.RulesetsRouteSNI? = nil) {
            self.hostHeader = hostHeader
            self.origin = origin
            self.sni = sni
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Increment: Hashable, Sendable, JSON.Coded {
        public var increment: Int64

        public init(increment: Int64) {
            self.increment = increment
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentType: Hashable, Sendable, JSON.Coded {
        public var contentType: Cloudflare.RulesetsResponseRule.ActionParameters.ContentType.ContentTypeValue
        public var headers: [Cloudflare.RulesetsResponseHeader]?
        public var statusCode: Int64?
        public var content: String?
        public var assetName: String?

        public init(
            contentType: Cloudflare.RulesetsResponseRule.ActionParameters.ContentType.ContentTypeValue,
            headers: [Cloudflare.RulesetsResponseHeader]? = nil,
            statusCode: Int64? = nil,
            content: String? = nil,
            assetName: String? = nil
        ) {
            self.contentType = contentType
            self.headers = headers
            self.statusCode = statusCode
            self.content = content
            self.assetName = assetName
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Immutable: Hashable, Sendable, JSON.Coded {
        public var immutable: Cloudflare.RulesetsSetCacheControlDirective?
        @Named("max-age")
        public var maxAge: Cloudflare.RulesetsSetCacheControlDirectiveWithValue?
        @Named("must-revalidate")
        public var mustRevalidate: Cloudflare.RulesetsSetCacheControlDirective?
        @Named("must-understand")
        public var mustUnderstand: Cloudflare.RulesetsSetCacheControlDirective?
        @Named("no-cache")
        public var noCache: Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers?
        @Named("no-store")
        public var noStore: Cloudflare.RulesetsSetCacheControlDirective?
        @Named("no-transform")
        public var noTransform: Cloudflare.RulesetsSetCacheControlDirective?
        public var `private`: Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers?
        @Named("proxy-revalidate")
        public var proxyRevalidate: Cloudflare.RulesetsSetCacheControlDirective?
        public var `public`: Cloudflare.RulesetsSetCacheControlDirective?
        @Named("s-maxage")
        public var sMaxage: Cloudflare.RulesetsSetCacheControlDirectiveWithValue?
        @Named("stale-if-error")
        public var staleIfError: Cloudflare.RulesetsSetCacheControlDirectiveWithValue?
        @Named("stale-while-revalidate")
        public var staleWhileRevalidate: Cloudflare.RulesetsSetCacheControlDirectiveWithValue?

        public init(
            immutable: Cloudflare.RulesetsSetCacheControlDirective? = nil,
            maxAge: Cloudflare.RulesetsSetCacheControlDirectiveWithValue? = nil,
            mustRevalidate: Cloudflare.RulesetsSetCacheControlDirective? = nil,
            mustUnderstand: Cloudflare.RulesetsSetCacheControlDirective? = nil,
            noCache: Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers? = nil,
            noStore: Cloudflare.RulesetsSetCacheControlDirective? = nil,
            noTransform: Cloudflare.RulesetsSetCacheControlDirective? = nil,
            private: Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers? = nil,
            proxyRevalidate: Cloudflare.RulesetsSetCacheControlDirective? = nil,
            public: Cloudflare.RulesetsSetCacheControlDirective? = nil,
            sMaxage: Cloudflare.RulesetsSetCacheControlDirectiveWithValue? = nil,
            staleIfError: Cloudflare.RulesetsSetCacheControlDirectiveWithValue? = nil,
            staleWhileRevalidate: Cloudflare.RulesetsSetCacheControlDirectiveWithValue? = nil
        ) {
            self.immutable = immutable
            self.maxAge = maxAge
            self.mustRevalidate = mustRevalidate
            self.mustUnderstand = mustUnderstand
            self.noCache = noCache
            self.noStore = noStore
            self.noTransform = noTransform
            self.`private` = `private`
            self.proxyRevalidate = proxyRevalidate
            self.`public` = `public`
            self.sMaxage = sMaxage
            self.staleIfError = staleIfError
            self.staleWhileRevalidate = staleWhileRevalidate
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalCacheablePorts: Hashable, Sendable, JSON.Coded {
        public var additionalCacheablePorts: [Int64]?
        public var browserTtl: Cloudflare.RulesetsSetCacheSettingsBrowserTTL?
        public var cache: Bool?
        public var cacheKey: Cloudflare.RulesetsSetCacheSettingsCacheKey?
        public var cacheReserve: Cloudflare.RulesetsSetCacheSettingsCacheReserve?
        public var edgeTtl: Cloudflare.RulesetsSetCacheSettingsEdgeTTL?
        public var originCacheControl: Bool?
        public var originErrorPagePassthru: Bool?
        public var originRangeRequests: Cloudflare.RulesetsSetCacheSettingsOriginRangeRequests?
        public var readTimeout: Int64?
        public var respectStrongEtags: Bool?
        public var serveStale: Cloudflare.RulesetsSetCacheSettingsServeStale?
        public var sharedDictionary: Cloudflare.RulesetsSetCacheSettingsSharedDictionary?
        public var stripEtags: Bool?
        public var stripLastModified: Bool?
        public var stripSetCookie: Bool?
        public var vary: Cloudflare.RulesetsSetCacheSettingsVary?

        public init(
            additionalCacheablePorts: [Int64]? = nil,
            browserTtl: Cloudflare.RulesetsSetCacheSettingsBrowserTTL? = nil,
            cache: Bool? = nil,
            cacheKey: Cloudflare.RulesetsSetCacheSettingsCacheKey? = nil,
            cacheReserve: Cloudflare.RulesetsSetCacheSettingsCacheReserve? = nil,
            edgeTtl: Cloudflare.RulesetsSetCacheSettingsEdgeTTL? = nil,
            originCacheControl: Bool? = nil,
            originErrorPagePassthru: Bool? = nil,
            originRangeRequests: Cloudflare.RulesetsSetCacheSettingsOriginRangeRequests? = nil,
            readTimeout: Int64? = nil,
            respectStrongEtags: Bool? = nil,
            serveStale: Cloudflare.RulesetsSetCacheSettingsServeStale? = nil,
            sharedDictionary: Cloudflare.RulesetsSetCacheSettingsSharedDictionary? = nil,
            stripEtags: Bool? = nil,
            stripLastModified: Bool? = nil,
            stripSetCookie: Bool? = nil,
            vary: Cloudflare.RulesetsSetCacheSettingsVary? = nil
        ) {
            self.additionalCacheablePorts = additionalCacheablePorts
            self.browserTtl = browserTtl
            self.cache = cache
            self.cacheKey = cacheKey
            self.cacheReserve = cacheReserve
            self.edgeTtl = edgeTtl
            self.originCacheControl = originCacheControl
            self.originErrorPagePassthru = originErrorPagePassthru
            self.originRangeRequests = originRangeRequests
            self.readTimeout = readTimeout
            self.respectStrongEtags = respectStrongEtags
            self.serveStale = serveStale
            self.sharedDictionary = sharedDictionary
            self.stripEtags = stripEtags
            self.stripLastModified = stripLastModified
            self.stripSetCookie = stripSetCookie
            self.vary = vary
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case addCacheTagsValues(Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.AddCacheTagsValues)
        indirect case addCacheTagsExpression(Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.AddCacheTagsExpression)
        indirect case removeCacheTagsValues(Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.RemoveCacheTagsValues)
        indirect case removeCacheTagsExpression(Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.RemoveCacheTagsExpression)
        indirect case setCacheTagsValues(Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.SetCacheTagsValues)
        indirect case setCacheTagsExpression(Cloudflare.RulesetsResponseRule.ActionParameters.`Any`.SetCacheTagsExpression)
        case other(JSON)
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomaticHttpsRewrites: Hashable, Sendable, JSON.Coded {
        public var automaticHttpsRewrites: Bool?
        public var autominify: Cloudflare.RulesetsSetConfigAutominify?
        public var bic: Bool?
        public var contentConverter: Bool?
        public var disableApps: Bool?
        public var disableGoogleTagGateway: Bool?
        public var disablePayPerCrawl: Bool?
        public var disableRum: Bool?
        public var disableZaraz: Bool?
        public var emailObfuscation: Bool?
        public var fonts: Bool?
        public var hotlinkProtection: Bool?
        public var mirage: Bool?
        public var opportunisticEncryption: Bool?
        public var polish: Cloudflare.RulesetsResponseRule.ActionParameters.AutomaticHttpsRewrites.Polish?
        public var redirectsForAiTraining: Bool?
        public var requestBodyBuffering: Cloudflare.RulesetsResponseRule.ActionParameters.AutomaticHttpsRewrites.RequestBodyBuffering?
        public var responseBodyBuffering: Cloudflare.RulesetsResponseRule.ActionParameters.AutomaticHttpsRewrites.ResponseBodyBuffering?
        public var rocketLoader: Bool?
        public var securityLevel: Cloudflare.RulesetsResponseRule.ActionParameters.AutomaticHttpsRewrites.SecurityLevel?
        public var serverSideExcludes: Bool?
        public var ssl: Cloudflare.RulesetsResponseRule.ActionParameters.AutomaticHttpsRewrites.Ssl?
        public var sxg: Bool?
        public var webmcpDefaultPacks: Bool?
        public var webmcpEnabled: Bool?
        public var webmcpPacks: [String]?

        public init(
            automaticHttpsRewrites: Bool? = nil,
            autominify: Cloudflare.RulesetsSetConfigAutominify? = nil,
            bic: Bool? = nil,
            contentConverter: Bool? = nil,
            disableApps: Bool? = nil,
            disableGoogleTagGateway: Bool? = nil,
            disablePayPerCrawl: Bool? = nil,
            disableRum: Bool? = nil,
            disableZaraz: Bool? = nil,
            emailObfuscation: Bool? = nil,
            fonts: Bool? = nil,
            hotlinkProtection: Bool? = nil,
            mirage: Bool? = nil,
            opportunisticEncryption: Bool? = nil,
            polish: Cloudflare.RulesetsResponseRule.ActionParameters.AutomaticHttpsRewrites.Polish? = nil,
            redirectsForAiTraining: Bool? = nil,
            requestBodyBuffering: Cloudflare.RulesetsResponseRule.ActionParameters.AutomaticHttpsRewrites.RequestBodyBuffering? = nil,
            responseBodyBuffering: Cloudflare.RulesetsResponseRule.ActionParameters.AutomaticHttpsRewrites.ResponseBodyBuffering? = nil,
            rocketLoader: Bool? = nil,
            securityLevel: Cloudflare.RulesetsResponseRule.ActionParameters.AutomaticHttpsRewrites.SecurityLevel? = nil,
            serverSideExcludes: Bool? = nil,
            ssl: Cloudflare.RulesetsResponseRule.ActionParameters.AutomaticHttpsRewrites.Ssl? = nil,
            sxg: Bool? = nil,
            webmcpDefaultPacks: Bool? = nil,
            webmcpEnabled: Bool? = nil,
            webmcpPacks: [String]? = nil
        ) {
            self.automaticHttpsRewrites = automaticHttpsRewrites
            self.autominify = autominify
            self.bic = bic
            self.contentConverter = contentConverter
            self.disableApps = disableApps
            self.disableGoogleTagGateway = disableGoogleTagGateway
            self.disablePayPerCrawl = disablePayPerCrawl
            self.disableRum = disableRum
            self.disableZaraz = disableZaraz
            self.emailObfuscation = emailObfuscation
            self.fonts = fonts
            self.hotlinkProtection = hotlinkProtection
            self.mirage = mirage
            self.opportunisticEncryption = opportunisticEncryption
            self.polish = polish
            self.redirectsForAiTraining = redirectsForAiTraining
            self.requestBodyBuffering = requestBodyBuffering
            self.responseBodyBuffering = responseBodyBuffering
            self.rocketLoader = rocketLoader
            self.securityLevel = securityLevel
            self.serverSideExcludes = serverSideExcludes
            self.ssl = ssl
            self.sxg = sxg
            self.webmcpDefaultPacks = webmcpDefaultPacks
            self.webmcpEnabled = webmcpEnabled
            self.webmcpPacks = webmcpPacks
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Current: Hashable, Sendable, JSON.Coded {
        public var phase: String?
        public var phases: [Cloudflare.RulesetsResponseRule.ActionParameters.Current.Phases]?
        public var products: [Cloudflare.RulesetsResponseRule.ActionParameters.Current.Products]?
        public var rules: [String: [String]]?
        public var ruleset: String?
        public var rulesets: [String]?

        public init(
            phase: String? = nil,
            phases: [Cloudflare.RulesetsResponseRule.ActionParameters.Current.Phases]? = nil,
            products: [Cloudflare.RulesetsResponseRule.ActionParameters.Current.Products]? = nil,
            rules: [String: [String]]? = nil,
            ruleset: String? = nil,
            rulesets: [String]? = nil
        ) {
            self.phase = phase
            self.phases = phases
            self.products = products
            self.rules = rules
            self.ruleset = ruleset
            self.rulesets = rulesets
        }
    }
}

extension Cloudflare.RulesetsResponseRule.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkMaze: Hashable, Sendable, JSON.Coded {
        public var linkMaze: JSON

        public init(linkMaze: JSON) {
            self.linkMaze = linkMaze
        }
    }
}

extension Cloudflare.RulesetsResponseRule {
    public enum ActionParameters: Hashable, Sendable, JSON.Coded {
        indirect case response(Cloudflare.RulesetsResponseRule.ActionParameters.Response)
        indirect case actionParameters(JSON)
        indirect case algorithms(Cloudflare.RulesetsResponseRule.ActionParameters.Algorithms)
        indirect case id(Cloudflare.RulesetsResponseRule.ActionParameters.Id)
        indirect case cookieFields(Cloudflare.RulesetsResponseRule.ActionParameters.CookieFields)
        indirect case fromList(Cloudflare.RulesetsResponseRule.ActionParameters.FromList)
        indirect case uri(Cloudflare.RulesetsResponseRule.ActionParameters.Uri)
        indirect case hostHeader(Cloudflare.RulesetsResponseRule.ActionParameters.HostHeader)
        indirect case increment(Cloudflare.RulesetsResponseRule.ActionParameters.Increment)
        indirect case contentType(Cloudflare.RulesetsResponseRule.ActionParameters.ContentType)
        indirect case immutable(Cloudflare.RulesetsResponseRule.ActionParameters.Immutable)
        indirect case additionalCacheablePorts(Cloudflare.RulesetsResponseRule.ActionParameters.AdditionalCacheablePorts)
        indirect case any(Cloudflare.RulesetsResponseRule.ActionParameters.`Any`)
        indirect case automaticHttpsRewrites(Cloudflare.RulesetsResponseRule.ActionParameters.AutomaticHttpsRewrites)
        indirect case current(Cloudflare.RulesetsResponseRule.ActionParameters.Current)
        indirect case linkMaze(Cloudflare.RulesetsResponseRule.ActionParameters.LinkMaze)
        case other(JSON)
    }
}
