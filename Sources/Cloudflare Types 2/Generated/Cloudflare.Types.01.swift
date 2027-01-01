public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorDetails: Hashable, Sendable, JSON.Coded {
        public var cause: String?
        public var isUpstream: Bool?
        public var mcpCode: Double?
        public var retryable: Bool?
        public var statusCode: Double?

        public init(cause: String? = nil, isUpstream: Bool? = nil, mcpCode: Double? = nil, retryable: Bool? = nil, statusCode: Double? = nil) {
            self.cause = cause
            self.isUpstream = isUpstream
            self.mcpCode = mcpCode
            self.retryable = retryable
            self.statusCode = statusCode
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filters: Hashable, Sendable, JSON.Coded {
        public var key: Cloudflare.Filters.Key
        public var `operator`: Cloudflare.Filters.Operator
        public var value: [Cloudflare.Filters.Value]

        public init(key: Cloudflare.Filters.Key, operator: Cloudflare.Filters.Operator, value: [Cloudflare.Filters.Value]) {
            self.key = key
            self.`operator` = `operator`
            self.value = value
        }
    }
}

extension Cloudflare.Filters.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created_at": .createdAt
            case "request_content_type": .requestContentType
            case "response_content_type": .responseContentType
            case "success": .success
            case "cached": .cached
            case "provider": .provider
            case "model": .model
            case "cost": .cost
            case "tokens": .tokens
            case "tokens_in": .tokensIn
            case "tokens_out": .tokensOut
            case "duration": .duration
            case "feedback": .feedback
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .createdAt: "created_at"
        case .requestContentType: "request_content_type"
        case .responseContentType: "response_content_type"
        case .success: "success"
        case .cached: "cached"
        case .provider: "provider"
        case .model: "model"
        case .cost: "cost"
        case .tokens: "tokens"
        case .tokensIn: "tokens_in"
        case .tokensOut: "tokens_out"
        case .duration: "duration"
        case .feedback: "feedback"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Filters.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "contains": .contains
            case "lt": .lt
            case "gt": .gt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .contains: "contains"
        case .lt: "lt"
        case .gt: "gt"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Filters.Value {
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

extension Cloudflare.Filters {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case createdAt
        case requestContentType
        case responseContentType
        case success
        case cached
        case provider
        case model
        case cost
        case tokens
        case tokensIn
        case tokensOut
        case duration
        case feedback
        case other(String)
    }
}

extension Cloudflare.Filters {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case contains
        case lt
        case gt
        case other(String)
    }
}

extension Cloudflare.Filters {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var deploymentId: String
        public var versionId: String

        public init(createdAt: String, deploymentId: String, versionId: String) {
            self.createdAt = createdAt
            self.deploymentId = deploymentId
            self.versionId = versionId
        }
    }
}

extension Cloudflare {
    public enum Dlp: Hashable, Sendable, JSON.Coded {
        indirect case action(Cloudflare.Dlp.Action)
        indirect case policies(Cloudflare.Dlp.Policies)
        case other(JSON)
    }
}

extension Cloudflare.Dlp.Action.ActionValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCK": .block
            case "FLAG": .flag
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "BLOCK"
        case .flag: "FLAG"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Dlp.Action {
    public enum ActionValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case flag
        case other(String)
    }
}

extension Cloudflare.Dlp.Policies.PoliciesValue.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FLAG": .flag
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flag: "FLAG"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Dlp.Policies.PoliciesValue.Check {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REQUEST": .request
            case "RESPONSE": .response
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .request: "REQUEST"
        case .response: "RESPONSE"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Dlp.Policies.PoliciesValue {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flag
        case block
        case other(String)
    }
}

extension Cloudflare.Dlp.Policies.PoliciesValue {
    public enum Check: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case request
        case response
        case other(String)
    }
}

extension Cloudflare.Dlp.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PoliciesValue: Hashable, Sendable, JSON.Coded {
        public var action: Cloudflare.Dlp.Policies.PoliciesValue.Action
        public var check: [Cloudflare.Dlp.Policies.PoliciesValue.Check]
        public var enabled: Bool
        public var id: String
        public var profiles: [String]

        public init(action: Cloudflare.Dlp.Policies.PoliciesValue.Action, check: [Cloudflare.Dlp.Policies.PoliciesValue.Check], enabled: Bool, id: String, profiles: [String]) {
            self.action = action
            self.check = check
            self.enabled = enabled
            self.id = id
            self.profiles = profiles
        }
    }
}

extension Cloudflare.Dlp {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["profiles", "enabled", "action"]) { return .action(try Cloudflare.Dlp.Action.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["enabled", "policies"]) { return .policies(try Cloudflare.Dlp.Policies.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .action(let value): try Cloudflare.Dlp.Action.coder.json(value)
                case .policies(let value): try Cloudflare.Dlp.Policies.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Dlp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var action: Cloudflare.Dlp.Action.ActionValue
        public var enabled: Bool
        public var profiles: [String]

        public init(action: Cloudflare.Dlp.Action.ActionValue, enabled: Bool, profiles: [String]) {
            self.action = action
            self.enabled = enabled
            self.profiles = profiles
        }
    }
}

extension Cloudflare.Dlp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Policies: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var policies: [Cloudflare.Dlp.Policies.PoliciesValue]

        public init(enabled: Bool, policies: [Cloudflare.Dlp.Policies.PoliciesValue]) {
            self.enabled = enabled
            self.policies = policies
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomMetadata: Hashable, Sendable, JSON.Coded {
        public var dataType: Cloudflare.CustomMetadata.DataType
        public var fieldName: String

        public init(dataType: Cloudflare.CustomMetadata.DataType, fieldName: String) {
            self.dataType = dataType
            self.fieldName = fieldName
        }
    }
}

extension Cloudflare.CustomMetadata.DataType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "number": .number
            case "boolean": .boolean
            case "datetime": .datetime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .number: "number"
        case .boolean: "boolean"
        case .datetime: "datetime"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CustomMetadata {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case number
        case boolean
        case datetime
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors12: Hashable, Sendable, JSON.Coded {
        public var instanceId: String
        public var message: String

        public init(instanceId: String, message: String) {
            self.instanceId = instanceId
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Functions: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var name: String

        public init(code: String, name: String) {
            self.code = code
            self.name = name
        }
    }
}

extension Cloudflare {
    public enum Filters2: Hashable, Sendable, JSON.Coded {
        indirect case key(Cloudflare.Filters2.Key)
        indirect case filters(Cloudflare.Filters2.Filters)
        case other(JSON)
    }
}

extension Cloudflare.Filters2.Key.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ne": .ne
            case "gt": .gt
            case "gte": .gte
            case "lt": .lt
            case "lte": .lte
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ne: "ne"
        case .gt: "gt"
        case .gte: "gte"
        case .lt: "lt"
        case .lte: "lte"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Filters2.Key.Value {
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

extension Cloudflare.Filters2.Key {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ne
        case gt
        case gte
        case lt
        case lte
        case other(String)
    }
}

extension Cloudflare.Filters2.Key {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare.Filters2.Filters.FiltersValue.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ne": .ne
            case "gt": .gt
            case "gte": .gte
            case "lt": .lt
            case "lte": .lte
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ne: "ne"
        case .gt: "gt"
        case .gte: "gte"
        case .lt: "lt"
        case .lte: "lte"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Filters2.Filters.FiltersValue.Value {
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

extension Cloudflare.Filters2.Filters.FiltersValue {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ne
        case gt
        case gte
        case lt
        case lte
        case other(String)
    }
}

extension Cloudflare.Filters2.Filters.FiltersValue {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare.Filters2.Filters.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "and": .and
            case "or": .or
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "and"
        case .or: "or"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Filters2.Filters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FiltersValue: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: Cloudflare.Filters2.Filters.FiltersValue.TypeValue
        public var value: Cloudflare.Filters2.Filters.FiltersValue.Value

        public init(key: String, type: Cloudflare.Filters2.Filters.FiltersValue.TypeValue, value: Cloudflare.Filters2.Filters.FiltersValue.Value) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare.Filters2.Filters {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}

extension Cloudflare.Filters2 {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["key", "type", "value"]) { return .key(try Cloudflare.Filters2.Key.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["type", "filters"]) { return .filters(try Cloudflare.Filters2.Filters.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .key(let value): try Cloudflare.Filters2.Key.coder.json(value)
                case .filters(let value): try Cloudflare.Filters2.Filters.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Filters2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: Cloudflare.Filters2.Key.TypeValue
        public var value: Cloudflare.Filters2.Key.Value

        public init(key: String, type: Cloudflare.Filters2.Key.TypeValue, value: Cloudflare.Filters2.Key.Value) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare.Filters2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filters: Hashable, Sendable, JSON.Coded {
        public var filters: [Cloudflare.Filters2.Filters.FiltersValue]
        public var type: Cloudflare.Filters2.Filters.TypeValue

        public init(filters: [Cloudflare.Filters2.Filters.FiltersValue], type: Cloudflare.Filters2.Filters.TypeValue) {
            self.filters = filters
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data3: Hashable, Sendable, JSON.Coded {
        public var score: Double
        public var attributes: JSON?
        public var content: [Cloudflare.Data3.Content]?
        public var fileId: String?
        public var filename: String?

        public init(score: Double, attributes: JSON? = nil, content: [Cloudflare.Data3.Content]? = nil, fileId: String? = nil, filename: String? = nil) {
            self.score = score
            self.attributes = attributes
            self.content = content
            self.fileId = fileId
            self.filename = filename
        }
    }
}

extension Cloudflare.Data3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var text: String?
        public var type: String?

        public init(text: String? = nil, type: String? = nil) {
            self.text = text
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors2: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteWatermarkDeprecatedReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.DeleteWatermarkDeprecatedReply.Result
        public let success: Cloudflare.DeleteWatermarkDeprecatedReply.Success

        public init(result: Cloudflare.DeleteWatermarkDeprecatedReply.Result) {
            self.result = result
            self.success = .`true`
        }

        private init(result: Cloudflare.DeleteWatermarkDeprecatedReply.Result, success: Cloudflare.DeleteWatermarkDeprecatedReply.Success) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.DeleteWatermarkDeprecatedReply.Success {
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

extension Cloudflare.DeleteWatermarkDeprecatedReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(deleted: Bool, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.deleted = deleted
            self.id = id
        }
    }
}

extension Cloudflare.DeleteWatermarkDeprecatedReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cookies: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String
        public var domain: String?
        public var expires: Double?
        @Named("httpOnly")
        public var httpOnly: Bool?
        @Named("partitionKey")
        public var partitionKey: String?
        public var path: String?
        public var priority: Cloudflare.Cookies.Priority?
        @Named("sameParty")
        public var sameParty: Bool?
        @Named("sameSite")
        public var sameSite: Cloudflare.Cookies.SameSite?
        public var secure: Bool?
        @Named("sourcePort")
        public var sourcePort: Int64?
        @Named("sourceScheme")
        public var sourceScheme: Cloudflare.Cookies.SourceScheme?
        public var url: String?

        public init(
            name: String,
            value: String,
            domain: String? = nil,
            expires: Double? = nil,
            httpOnly: Bool? = nil,
            partitionKey: String? = nil,
            path: String? = nil,
            priority: Cloudflare.Cookies.Priority? = nil,
            sameParty: Bool? = nil,
            sameSite: Cloudflare.Cookies.SameSite? = nil,
            secure: Bool? = nil,
            sourcePort: Int64? = nil,
            sourceScheme: Cloudflare.Cookies.SourceScheme? = nil,
            url: String? = nil
        ) {
            self.name = name
            self.value = value
            self.domain = domain
            self.expires = expires
            self.httpOnly = httpOnly
            self.partitionKey = partitionKey
            self.path = path
            self.priority = priority
            self.sameParty = sameParty
            self.sameSite = sameSite
            self.secure = secure
            self.sourcePort = sourcePort
            self.sourceScheme = sourceScheme
            self.url = url
        }
    }
}

extension Cloudflare.Cookies.Priority {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("Low")].contains(json) { return .low(try String.coder.parse(json: json)) }
                if json.isString && [.string("Medium")].contains(json) { return .medium(try String.coder.parse(json: json)) }
                if json.isString && [.string("High")].contains(json) { return .high(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .low(let value): try String.coder.json(value)
                case .medium(let value): try String.coder.json(value)
                case .high(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Cookies.SameSite {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("Strict")].contains(json) { return .strict(try String.coder.parse(json: json)) }
                if json.isString && [.string("Lax")].contains(json) { return .lax(try String.coder.parse(json: json)) }
                if json.isString && [.string("None")].contains(json) { return .none(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .strict(let value): try String.coder.json(value)
                case .lax(let value): try String.coder.json(value)
                case .none(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Cookies.SourceScheme {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("Unset")].contains(json) { return .unset(try String.coder.parse(json: json)) }
                if json.isString && [.string("NonSecure")].contains(json) { return .nonSecure(try String.coder.parse(json: json)) }
                if json.isString && [.string("Secure")].contains(json) { return .secure(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .unset(let value): try String.coder.json(value)
                case .nonSecure(let value): try String.coder.json(value)
                case .secure(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Cookies {
    public enum Priority: Hashable, Sendable, JSON.Coded {
        indirect case low(String)
        indirect case medium(String)
        indirect case high(String)
        case other(JSON)
    }
}

extension Cloudflare.Cookies {
    public enum SameSite: Hashable, Sendable, JSON.Coded {
        indirect case strict(String)
        indirect case lax(String)
        indirect case none(String)
        case other(JSON)
    }
}

extension Cloudflare.Cookies {
    public enum SourceScheme: Hashable, Sendable, JSON.Coded {
        indirect case unset(String)
        indirect case nonSecure(String)
        indirect case secure(String)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GotoOptions: Hashable, Sendable, JSON.Coded {
        public var referer: String?
        @Named("referrerPolicy")
        public var referrerPolicy: String?
        public var timeout: Int64?
        @Named("waitUntil")
        public var waitUntil: Cloudflare.GotoOptions.WaitUntil?

        public init(referer: String? = nil, referrerPolicy: String? = nil, timeout: Int64? = nil, waitUntil: Cloudflare.GotoOptions.WaitUntil? = nil) {
            self.referer = referer
            self.referrerPolicy = referrerPolicy
            self.timeout = timeout
            self.waitUntil = waitUntil
        }
    }
}

extension Cloudflare.GotoOptions.WaitUntil.List {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("load")].contains(json) { return .load(try String.coder.parse(json: json)) }
                if json.isString && [.string("domcontentloaded")].contains(json) { return .domcontentloaded(try String.coder.parse(json: json)) }
                if json.isString && [.string("networkidle0")].contains(json) { return .networkidle0(try String.coder.parse(json: json)) }
                if json.isString && [.string("networkidle2")].contains(json) { return .networkidle2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .load(let value): try String.coder.json(value)
                case .domcontentloaded(let value): try String.coder.json(value)
                case .networkidle0(let value): try String.coder.json(value)
                case .networkidle2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.GotoOptions.WaitUntil {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("load")].contains(json) { return .load(try String.coder.parse(json: json)) }
                if json.isString && [.string("domcontentloaded")].contains(json) { return .domcontentloaded(try String.coder.parse(json: json)) }
                if json.isString && [.string("networkidle0")].contains(json) { return .networkidle0(try String.coder.parse(json: json)) }
                if json.isString && [.string("networkidle2")].contains(json) { return .networkidle2(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cloudflare.GotoOptions.WaitUntil.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .load(let value): try String.coder.json(value)
                case .domcontentloaded(let value): try String.coder.json(value)
                case .networkidle0(let value): try String.coder.json(value)
                case .networkidle2(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Cloudflare.GotoOptions.WaitUntil.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.GotoOptions.WaitUntil {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case load(String)
        indirect case domcontentloaded(String)
        indirect case networkidle0(String)
        indirect case networkidle2(String)
        case other(JSON)
    }
}

extension Cloudflare.GotoOptions {
    public enum WaitUntil: Hashable, Sendable, JSON.Coded {
        indirect case load(String)
        indirect case domcontentloaded(String)
        indirect case networkidle0(String)
        indirect case networkidle2(String)
        indirect case list([Cloudflare.GotoOptions.WaitUntil.List])
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Elements3: Hashable, Sendable, JSON.Coded {
        public var selector: String

        public init(selector: String) {
            self.selector = selector
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors5: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Guardrails2: Hashable, Sendable, JSON.Coded {
        @Named("allowedDomainSets")
        public var allowedDomainSets: [String]?
        @Named("allowedDomains")
        public var allowedDomains: [String]?
        @Named("deniedDomainSets")
        public var deniedDomainSets: [String]?
        @Named("deniedDomains")
        public var deniedDomains: [String]?

        public init(allowedDomainSets: [String]? = nil, allowedDomains: [String]? = nil, deniedDomainSets: [String]? = nil, deniedDomains: [String]? = nil) {
            self.allowedDomainSets = allowedDomainSets
            self.allowedDomains = allowedDomains
            self.deniedDomainSets = deniedDomainSets
            self.deniedDomains = deniedDomains
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Guardrails3: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.Guardrails3.Mode

        public init() {
            self.mode = .readonly
        }

        private init(mode: Cloudflare.Guardrails3.Mode) {
            self.mode = mode
        }
    }
}

extension Cloudflare.Guardrails3.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.Guardrails3 {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case readonly
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAi: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var authorization: String?

        public init(model: String, authorization: String? = nil) {
            self.model = model
            self.authorization = authorization
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Elements4: Hashable, Sendable, JSON.Coded {
        public var selector: String

        public init(selector: String) {
            self.selector = selector
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodedMessage: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
        }
    }
}
