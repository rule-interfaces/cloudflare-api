public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts41.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SmartShield: SmartShield.Interface, Sendable {
        public protocol Interface {
            var cacheReserveClear: CloudflareContracts41.Zones.SmartShield.CacheReserveClear { get }
            var healthchecks: CloudflareContracts41.Zones.SmartShield.Healthchecks { get }
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.SmartShield.Reply.Get
            func update(zoneId: String, _ request: CloudflareContracts41.Zones.SmartShield.Request.Update) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.SmartShield.Reply.Update
        }
    }
}

extension CloudflareContracts41.Zones.SmartShield: HTTP.Interface {}

extension CloudflareContracts41.Zones.SmartShield.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "smart_shield"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.SmartShield.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.SmartShield.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.SmartShield.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "smart_shield"
        HTTP.Body.json(CloudflareContracts41.Zones.SmartShield.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.SmartShield.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.SmartShield.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.SmartShield {
    public enum Request {}
}

extension CloudflareContracts41.Zones.SmartShield.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var cacheReserve: Cloudflare.CacheReserve2?
        public var regionalTieredCache: Cloudflare.CacheReserve2?
        public var smartRouting: Cloudflare.CacheReserve2?
        public var smartTieredCache: Cloudflare.CacheReserve2?

        public init(
            cacheReserve: Cloudflare.CacheReserve2? = nil,
            regionalTieredCache: Cloudflare.CacheReserve2? = nil,
            smartRouting: Cloudflare.CacheReserve2? = nil,
            smartTieredCache: Cloudflare.CacheReserve2? = nil
        ) {
            self.cacheReserve = cacheReserve
            self.regionalTieredCache = regionalTieredCache
            self.smartRouting = smartRouting
            self.smartTieredCache = smartTieredCache
        }
    }
}

extension CloudflareContracts41.Zones.SmartShield {
    public enum Reply {}
}

extension CloudflareContracts41.Zones.SmartShield.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.SmartshieldSmartShieldSettingsGetResponse
        public let success: CloudflareContracts41.Zones.SmartShield.Reply.Get.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.SmartshieldSmartShieldSettingsGetResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.SmartshieldSmartShieldSettingsGetResponse,
            success: CloudflareContracts41.Zones.SmartShield.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts41.Zones.SmartShield.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.SmartshieldSmartShieldSettingsPatchResponse
        public let success: CloudflareContracts41.Zones.SmartShield.Reply.Update.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.SmartshieldSmartShieldSettingsPatchResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.SmartshieldSmartShieldSettingsPatchResponse,
            success: CloudflareContracts41.Zones.SmartShield.Reply.Update.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts41.Zones.SmartShield.Reply.Get.Success {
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

extension CloudflareContracts41.Zones.SmartShield.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts41.Zones.SmartShield.Reply.Update.Success {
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

extension CloudflareContracts41.Zones.SmartShield.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts41.Zones.Snippets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SnippetRules: SnippetRules.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.List
            func replace(
                zoneId: String,
                _ request: CloudflareContracts41.Zones.Snippets.SnippetRules.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.Replace
            func delete(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.Delete
        }
    }
}

extension CloudflareContracts41.Zones.Snippets.SnippetRules: HTTP.Interface {}

extension CloudflareContracts41.Zones.Snippets.SnippetRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "snippets/snippet_rules"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Snippets.SnippetRules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "snippets/snippet_rules"
        HTTP.Body.json(CloudflareContracts41.Zones.Snippets.SnippetRules.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Snippets.SnippetRules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "snippets/snippet_rules"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Snippets.SnippetRules {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Snippets.SnippetRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var rules: [CloudflareContracts41.Zones.Snippets.SnippetRules.Request.Replace.Rules]

        public init(rules: [CloudflareContracts41.Zones.Snippets.SnippetRules.Request.Replace.Rules]) {
            self.rules = rules
        }
    }
}

extension CloudflareContracts41.Zones.Snippets.SnippetRules {
    public enum Reply {}
}

extension CloudflareContracts41.Zones.Snippets.SnippetRules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.SnippetsMessage]
        public let success: CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.List.Success
        public var result: [CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.List.Result]

        public init(errors: [JSON], messages: [Cloudflare.SnippetsMessage], result: [CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.List.Result]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [JSON],
            messages: [Cloudflare.SnippetsMessage],
            success: CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.List.Success,
            result: [CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.List.Result]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Snippets.SnippetRules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.SnippetsMessage]
        public let success: CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.Replace.Success
        public var result: [CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.Replace.Result]

        public init(errors: [JSON], messages: [Cloudflare.SnippetsMessage], result: [CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.Replace.Result]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [JSON],
            messages: [Cloudflare.SnippetsMessage],
            success: CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.Replace.Success,
            result: [CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.Replace.Result]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Snippets.SnippetRules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.SnippetsMessage]
        public let success: CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.Delete.Success
        public var result: [CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.Delete.Result]

        public init(errors: [JSON], messages: [Cloudflare.SnippetsMessage], result: [CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.Delete.Result]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [JSON],
            messages: [Cloudflare.SnippetsMessage],
            success: CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.Delete.Success,
            result: [CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.Delete.Result]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.List.Success {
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

extension CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var id: String
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var snippetName: String
        public var description: String?
        public var enabled: Bool?

        public init(expression: String, id: String, lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, snippetName: String, description: String? = nil, enabled: Bool? = nil) {
            self.expression = expression
            self.id = id
            self.lastUpdated = lastUpdated
            self.snippetName = snippetName
            self.description = description
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts41.Zones.Snippets.SnippetRules.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var id: String
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var snippetName: String
        public var description: String?
        public var enabled: Bool?

        public init(expression: String, id: String, lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, snippetName: String, description: String? = nil, enabled: Bool? = nil) {
            self.expression = expression
            self.id = id
            self.lastUpdated = lastUpdated
            self.snippetName = snippetName
            self.description = description
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.Replace.Success {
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

extension CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var id: String
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var snippetName: String
        public var description: String?
        public var enabled: Bool?

        public init(expression: String, id: String, lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, snippetName: String, description: String? = nil, enabled: Bool? = nil) {
            self.expression = expression
            self.id = id
            self.lastUpdated = lastUpdated
            self.snippetName = snippetName
            self.description = description
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.Delete.Success {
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

extension CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts41.Zones.Snippets.SnippetRules.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var id: String
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var snippetName: String
        public var description: String?
        public var enabled: Bool?

        public init(expression: String, id: String, lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, snippetName: String, description: String? = nil, enabled: Bool? = nil) {
            self.expression = expression
            self.id = id
            self.lastUpdated = lastUpdated
            self.snippetName = snippetName
            self.description = description
            self.enabled = enabled
        }
    }
}
