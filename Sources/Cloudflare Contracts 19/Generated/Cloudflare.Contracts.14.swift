public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Changelog: Changelog.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                appId: String,
                flagKey: String,
                _ query: CloudflareContracts19.Accounts.Flagship.Apps.Flags.Changelog.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.Flagship.Apps.Flags.Changelog.Reply.List
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Changelog: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Changelog.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "flagship/apps"
        \.appId
        "flags"
        \.flagKey
        "changelog"
        HTTP.Query.form(CloudflareContracts19.Accounts.Flagship.Apps.Flags.Changelog.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts19.Accounts.Flagship.Apps.Flags.Changelog.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts19.Accounts.Flagship.Apps.Flags.Changelog.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Changelog {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Changelog.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Changelog {
    public enum Reply {}
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Changelog.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Errors5]
        public var result: [Cloudflare.FlagshipChangelogEntry]
        public var resultInfo: Cloudflare.FlagshipResultInfo
        public var success: Bool

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Errors5], result: [Cloudflare.FlagshipChangelogEntry], resultInfo: Cloudflare.FlagshipResultInfo, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Flags: Flags.Interface, Sendable {
        public protocol Interface {
            var changelog: CloudflareContracts19.Accounts.Flagship.Apps.Flags.Changelog { get }
            func list(
                accountId: String,
                appId: String,
                _ query: CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.Flagship.Apps.Flags.Reply.List
            func create(
                accountId: String,
                appId: String,
                _ request: CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.FlagshipCreateFlagReply
            func get(accountId: String, appId: String, flagKey: String) async throws(Cloudflare.Failure) -> Cloudflare.FlagshipCreateFlagReply
            func replace(
                accountId: String,
                appId: String,
                flagKey: String,
                _ request: CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.FlagshipCreateFlagReply
            func update(
                accountId: String,
                appId: String,
                flagKey: String,
                _ request: CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.FlagshipCreateFlagReply
            func delete(accountId: String, appId: String, flagKey: String) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.Flagship.Apps.Flags.Reply.Delete
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "flagship/apps"
        \.appId
        "flags"
        HTTP.Query.form(CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts19.Accounts.Flagship.Apps.Flags.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts19.Accounts.Flagship.Apps.Flags.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "flagship/apps"
        \.appId
        "flags"
        HTTP.Body.json(CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FlagshipCreateFlagReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FlagshipCreateFlagReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "flagship/apps"
        \.appId
        "flags"
        \.flagKey
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FlagshipCreateFlagReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FlagshipCreateFlagReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "flagship/apps"
        \.appId
        "flags"
        \.flagKey
        HTTP.Body.json(CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FlagshipCreateFlagReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FlagshipCreateFlagReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "flagship/apps"
        \.appId
        "flags"
        \.flagKey
        HTTP.Body.json(CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FlagshipCreateFlagReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FlagshipCreateFlagReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "flagship/apps"
        \.appId
        "flags"
        \.flagKey
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts19.Accounts.Flagship.Apps.Flags.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts19.Accounts.Flagship.Apps.Flags.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var defaultVariation: String
        public var enabled: Bool
        public var key: String
        public var rules: [Cloudflare.FlagshipRule]
        public var variations: [String: Cloudflare.FlagshipJsonValue]
        public var description: String?
        public var metadata: [String: CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Create.Metadata]?
        public var `public`: Bool?
        public var type: CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Create.TypeValue?

        public init(
            defaultVariation: String,
            enabled: Bool,
            key: String,
            rules: [Cloudflare.FlagshipRule],
            variations: [String: Cloudflare.FlagshipJsonValue],
            description: String? = nil,
            metadata: [String: CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Create.Metadata]? = nil,
            public: Bool? = nil,
            type: CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Create.TypeValue? = nil
        ) {
            self.defaultVariation = defaultVariation
            self.enabled = enabled
            self.key = key
            self.rules = rules
            self.variations = variations
            self.description = description
            self.metadata = metadata
            self.`public` = `public`
            self.type = type
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var defaultVariation: String
        public var enabled: Bool
        public var key: String
        public var rules: [Cloudflare.FlagshipRule]
        public var variations: [String: Cloudflare.FlagshipJsonValue]
        public var description: String?
        public var metadata: [String: CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Replace.Metadata]?
        public var `public`: Bool?
        public var type: CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Replace.TypeValue?

        public init(
            defaultVariation: String,
            enabled: Bool,
            key: String,
            rules: [Cloudflare.FlagshipRule],
            variations: [String: Cloudflare.FlagshipJsonValue],
            description: String? = nil,
            metadata: [String: CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Replace.Metadata]? = nil,
            public: Bool? = nil,
            type: CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Replace.TypeValue? = nil
        ) {
            self.defaultVariation = defaultVariation
            self.enabled = enabled
            self.key = key
            self.rules = rules
            self.variations = variations
            self.description = description
            self.metadata = metadata
            self.`public` = `public`
            self.type = type
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var defaultVariation: String?
        public var description: String?
        public var enabled: Bool?
        public var metadata: [String: CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Update.Metadata]?
        public var `public`: Bool?

        public init(
            defaultVariation: String? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            metadata: [String: CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Update.Metadata]? = nil,
            public: Bool? = nil
        ) {
            self.defaultVariation = defaultVariation
            self.description = description
            self.enabled = enabled
            self.metadata = metadata
            self.`public` = `public`
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags {
    public enum Reply {}
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Errors5]
        public var result: [Cloudflare.FlagshipFlag]
        public var resultInfo: Cloudflare.FlagshipResultInfo
        public var success: Bool

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Errors5], result: [Cloudflare.FlagshipFlag], resultInfo: Cloudflare.FlagshipResultInfo, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Errors5]
        public var result: Cloudflare.FlagshipDeleteFlagResult
        public var success: Bool

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Errors5], result: Cloudflare.FlagshipDeleteFlagResult, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Create.Metadata {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "boolean": .boolean
            case "string": .string
            case "number": .number
            case "json": .json
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .boolean: "boolean"
        case .string: "string"
        case .number: "number"
        case .json: "json"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Create {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case string
        case number
        case json
        case other(String)
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Replace.Metadata {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Replace.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "boolean": .boolean
            case "string": .string
            case "number": .number
            case "json": .json
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .boolean: "boolean"
        case .string: "string"
        case .number: "number"
        case .json: "json"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Replace {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Replace {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case string
        case number
        case json
        case other(String)
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Update.Metadata {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Update {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}
