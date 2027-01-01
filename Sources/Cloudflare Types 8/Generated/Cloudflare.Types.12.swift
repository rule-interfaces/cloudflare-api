public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_4
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsSetCacheControlRule: Hashable, Sendable, JSON.Coded {
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var version: String
        public var action: String?
        public var actionParameters: Cloudflare.RulesetsSetCacheControlRule.ActionParameters?
        public var categories: [String]?
        public var description: String?
        public var enabled: Bool?
        public var exposedCredentialCheck: Cloudflare.RulesetsRuleExposedCredentialCheck?
        public var expression: String?
        public var id: String?
        public var logging: Cloudflare.RulesetsRuleLogging?
        public var ratelimit: Cloudflare.RulesetsRuleRatelimit?
        public var ref: String?

        public init(
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            version: String,
            action: String? = nil,
            actionParameters: Cloudflare.RulesetsSetCacheControlRule.ActionParameters? = nil,
            categories: [String]? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            exposedCredentialCheck: Cloudflare.RulesetsRuleExposedCredentialCheck? = nil,
            expression: String? = nil,
            id: String? = nil,
            logging: Cloudflare.RulesetsRuleLogging? = nil,
            ratelimit: Cloudflare.RulesetsRuleRatelimit? = nil,
            ref: String? = nil
        ) {
            self.lastUpdated = lastUpdated
            self.version = version
            self.action = action
            self.actionParameters = actionParameters
            self.categories = categories
            self.description = description
            self.enabled = enabled
            self.exposedCredentialCheck = exposedCredentialCheck
            self.expression = expression
            self.id = id
            self.logging = logging
            self.ratelimit = ratelimit
            self.ref = ref
        }
    }
}

extension Cloudflare.RulesetsSetCacheControlRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionParameters: Hashable, Sendable, JSON.Coded {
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

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsSetCacheTagsRule: Hashable, Sendable, JSON.Coded {
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var version: String
        public var action: String?
        public var actionParameters: Cloudflare.RulesetsSetCacheTagsRule.ActionParameters?
        public var categories: [String]?
        public var description: String?
        public var enabled: Bool?
        public var exposedCredentialCheck: Cloudflare.RulesetsRuleExposedCredentialCheck?
        public var expression: String?
        public var id: String?
        public var logging: Cloudflare.RulesetsRuleLogging?
        public var ratelimit: Cloudflare.RulesetsRuleRatelimit?
        public var ref: String?

        public init(
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            version: String,
            action: String? = nil,
            actionParameters: Cloudflare.RulesetsSetCacheTagsRule.ActionParameters? = nil,
            categories: [String]? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            exposedCredentialCheck: Cloudflare.RulesetsRuleExposedCredentialCheck? = nil,
            expression: String? = nil,
            id: String? = nil,
            logging: Cloudflare.RulesetsRuleLogging? = nil,
            ratelimit: Cloudflare.RulesetsRuleRatelimit? = nil,
            ref: String? = nil
        ) {
            self.lastUpdated = lastUpdated
            self.version = version
            self.action = action
            self.actionParameters = actionParameters
            self.categories = categories
            self.description = description
            self.enabled = enabled
            self.exposedCredentialCheck = exposedCredentialCheck
            self.expression = expression
            self.id = id
            self.logging = logging
            self.ratelimit = ratelimit
            self.ref = ref
        }
    }
}

extension Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.AddCacheTagsValues.Operation {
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

extension Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.AddCacheTagsValues {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case set
        case other(String)
    }
}

extension Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.AddCacheTagsExpression.Operation {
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

extension Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.AddCacheTagsExpression {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case set
        case other(String)
    }
}

extension Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.RemoveCacheTagsValues.Operation {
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

extension Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.RemoveCacheTagsValues {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case set
        case other(String)
    }
}

extension Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.RemoveCacheTagsExpression.Operation {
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

extension Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.RemoveCacheTagsExpression {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case set
        case other(String)
    }
}

extension Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.SetCacheTagsValues.Operation {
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

extension Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.SetCacheTagsValues {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case set
        case other(String)
    }
}

extension Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.SetCacheTagsExpression.Operation {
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

extension Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.SetCacheTagsExpression {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case set
        case other(String)
    }
}

extension Cloudflare.RulesetsSetCacheTagsRule.ActionParameters {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["operation", "values"]) {
                    do throws(JSON.Error) {
                        return .addCacheTagsValues(try Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.AddCacheTagsValues.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["operation", "expression"]) {
                    do throws(JSON.Error) {
                        return .addCacheTagsExpression(try Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.AddCacheTagsExpression.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["operation", "values"]) {
                    do throws(JSON.Error) {
                        return .removeCacheTagsValues(try Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.RemoveCacheTagsValues.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["operation", "expression"]) {
                    do throws(JSON.Error) {
                        return .removeCacheTagsExpression(try Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.RemoveCacheTagsExpression.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["operation", "values"]) {
                    return .setCacheTagsValues(try Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.SetCacheTagsValues.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["operation", "expression"]) {
                    return .setCacheTagsExpression(try Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.SetCacheTagsExpression.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .addCacheTagsValues(let value): try Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.AddCacheTagsValues.coder.json(value)
                case .addCacheTagsExpression(let value): try Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.AddCacheTagsExpression.coder.json(value)
                case .removeCacheTagsValues(let value): try Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.RemoveCacheTagsValues.coder.json(value)
                case .removeCacheTagsExpression(let value): try Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.RemoveCacheTagsExpression.coder.json(value)
                case .setCacheTagsValues(let value): try Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.SetCacheTagsValues.coder.json(value)
                case .setCacheTagsExpression(let value): try Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.SetCacheTagsExpression.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.RulesetsSetCacheTagsRule.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddCacheTagsValues: Hashable, Sendable, JSON.Coded {
        public var operation: Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.AddCacheTagsValues.Operation
        public var values: [String]

        public init(operation: Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.AddCacheTagsValues.Operation, values: [String]) {
            self.operation = operation
            self.values = values
        }
    }
}

extension Cloudflare.RulesetsSetCacheTagsRule.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddCacheTagsExpression: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var operation: Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.AddCacheTagsExpression.Operation

        public init(expression: String, operation: Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.AddCacheTagsExpression.Operation) {
            self.expression = expression
            self.operation = operation
        }
    }
}

extension Cloudflare.RulesetsSetCacheTagsRule.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveCacheTagsValues: Hashable, Sendable, JSON.Coded {
        public var operation: Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.RemoveCacheTagsValues.Operation
        public var values: [String]

        public init(operation: Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.RemoveCacheTagsValues.Operation, values: [String]) {
            self.operation = operation
            self.values = values
        }
    }
}

extension Cloudflare.RulesetsSetCacheTagsRule.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveCacheTagsExpression: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var operation: Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.RemoveCacheTagsExpression.Operation

        public init(expression: String, operation: Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.RemoveCacheTagsExpression.Operation) {
            self.expression = expression
            self.operation = operation
        }
    }
}

extension Cloudflare.RulesetsSetCacheTagsRule.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetCacheTagsValues: Hashable, Sendable, JSON.Coded {
        public var operation: Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.SetCacheTagsValues.Operation
        public var values: [String]

        public init(operation: Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.SetCacheTagsValues.Operation, values: [String]) {
            self.operation = operation
            self.values = values
        }
    }
}

extension Cloudflare.RulesetsSetCacheTagsRule.ActionParameters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetCacheTagsExpression: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var operation: Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.SetCacheTagsExpression.Operation

        public init(expression: String, operation: Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.SetCacheTagsExpression.Operation) {
            self.expression = expression
            self.operation = operation
        }
    }
}

extension Cloudflare.RulesetsSetCacheTagsRule {
    public enum ActionParameters: Hashable, Sendable, JSON.Coded {
        indirect case addCacheTagsValues(Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.AddCacheTagsValues)
        indirect case addCacheTagsExpression(Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.AddCacheTagsExpression)
        indirect case removeCacheTagsValues(Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.RemoveCacheTagsValues)
        indirect case removeCacheTagsExpression(Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.RemoveCacheTagsExpression)
        indirect case setCacheTagsValues(Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.SetCacheTagsValues)
        indirect case setCacheTagsExpression(Cloudflare.RulesetsSetCacheTagsRule.ActionParameters.SetCacheTagsExpression)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsSetConfigRule: Hashable, Sendable, JSON.Coded {
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var version: String
        public var action: String?
        public var actionParameters: Cloudflare.RulesetsSetConfigRule.ActionParameters?
        public var categories: [String]?
        public var description: String?
        public var enabled: Bool?
        public var exposedCredentialCheck: Cloudflare.RulesetsRuleExposedCredentialCheck?
        public var expression: String?
        public var id: String?
        public var logging: Cloudflare.RulesetsRuleLogging?
        public var ratelimit: Cloudflare.RulesetsRuleRatelimit?
        public var ref: String?

        public init(
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            version: String,
            action: String? = nil,
            actionParameters: Cloudflare.RulesetsSetConfigRule.ActionParameters? = nil,
            categories: [String]? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            exposedCredentialCheck: Cloudflare.RulesetsRuleExposedCredentialCheck? = nil,
            expression: String? = nil,
            id: String? = nil,
            logging: Cloudflare.RulesetsRuleLogging? = nil,
            ratelimit: Cloudflare.RulesetsRuleRatelimit? = nil,
            ref: String? = nil
        ) {
            self.lastUpdated = lastUpdated
            self.version = version
            self.action = action
            self.actionParameters = actionParameters
            self.categories = categories
            self.description = description
            self.enabled = enabled
            self.exposedCredentialCheck = exposedCredentialCheck
            self.expression = expression
            self.id = id
            self.logging = logging
            self.ratelimit = ratelimit
            self.ref = ref
        }
    }
}

extension Cloudflare.RulesetsSetConfigRule.ActionParameters.Polish {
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

extension Cloudflare.RulesetsSetConfigRule.ActionParameters.RequestBodyBuffering {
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

extension Cloudflare.RulesetsSetConfigRule.ActionParameters.ResponseBodyBuffering {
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

extension Cloudflare.RulesetsSetConfigRule.ActionParameters.SecurityLevel {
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

extension Cloudflare.RulesetsSetConfigRule.ActionParameters.Ssl {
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

extension Cloudflare.RulesetsSetConfigRule.ActionParameters {
    public enum Polish: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case lossless
        case lossy
        case webp
        case other(String)
    }
}

extension Cloudflare.RulesetsSetConfigRule.ActionParameters {
    public enum RequestBodyBuffering: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case standard
        case full
        case other(String)
    }
}

extension Cloudflare.RulesetsSetConfigRule.ActionParameters {
    public enum ResponseBodyBuffering: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case standard
        case other(String)
    }
}

extension Cloudflare.RulesetsSetConfigRule.ActionParameters {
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

extension Cloudflare.RulesetsSetConfigRule.ActionParameters {
    public enum Ssl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case flexible
        case full
        case strict
        case originPull
        case other(String)
    }
}

extension Cloudflare.RulesetsSetConfigRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionParameters: Hashable, Sendable, JSON.Coded {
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
        public var polish: Cloudflare.RulesetsSetConfigRule.ActionParameters.Polish?
        public var redirectsForAiTraining: Bool?
        public var requestBodyBuffering: Cloudflare.RulesetsSetConfigRule.ActionParameters.RequestBodyBuffering?
        public var responseBodyBuffering: Cloudflare.RulesetsSetConfigRule.ActionParameters.ResponseBodyBuffering?
        public var rocketLoader: Bool?
        public var securityLevel: Cloudflare.RulesetsSetConfigRule.ActionParameters.SecurityLevel?
        public var serverSideExcludes: Bool?
        public var ssl: Cloudflare.RulesetsSetConfigRule.ActionParameters.Ssl?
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
            polish: Cloudflare.RulesetsSetConfigRule.ActionParameters.Polish? = nil,
            redirectsForAiTraining: Bool? = nil,
            requestBodyBuffering: Cloudflare.RulesetsSetConfigRule.ActionParameters.RequestBodyBuffering? = nil,
            responseBodyBuffering: Cloudflare.RulesetsSetConfigRule.ActionParameters.ResponseBodyBuffering? = nil,
            rocketLoader: Bool? = nil,
            securityLevel: Cloudflare.RulesetsSetConfigRule.ActionParameters.SecurityLevel? = nil,
            serverSideExcludes: Bool? = nil,
            ssl: Cloudflare.RulesetsSetConfigRule.ActionParameters.Ssl? = nil,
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

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsSkipRule: Hashable, Sendable, JSON.Coded {
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var version: String
        public var action: String?
        public var actionParameters: Cloudflare.RulesetsSkipRule.ActionParameters?
        public var categories: [String]?
        public var description: String?
        public var enabled: Bool?
        public var exposedCredentialCheck: Cloudflare.RulesetsRuleExposedCredentialCheck?
        public var expression: String?
        public var id: String?
        public var logging: Cloudflare.RulesetsRuleLogging?
        public var ratelimit: Cloudflare.RulesetsRuleRatelimit?
        public var ref: String?

        public init(
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            version: String,
            action: String? = nil,
            actionParameters: Cloudflare.RulesetsSkipRule.ActionParameters? = nil,
            categories: [String]? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            exposedCredentialCheck: Cloudflare.RulesetsRuleExposedCredentialCheck? = nil,
            expression: String? = nil,
            id: String? = nil,
            logging: Cloudflare.RulesetsRuleLogging? = nil,
            ratelimit: Cloudflare.RulesetsRuleRatelimit? = nil,
            ref: String? = nil
        ) {
            self.lastUpdated = lastUpdated
            self.version = version
            self.action = action
            self.actionParameters = actionParameters
            self.categories = categories
            self.description = description
            self.enabled = enabled
            self.exposedCredentialCheck = exposedCredentialCheck
            self.expression = expression
            self.id = id
            self.logging = logging
            self.ratelimit = ratelimit
            self.ref = ref
        }
    }
}

extension Cloudflare.RulesetsSkipRule.ActionParameters.Phases {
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

extension Cloudflare.RulesetsSkipRule.ActionParameters.Products {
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

extension Cloudflare.RulesetsSkipRule.ActionParameters {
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

extension Cloudflare.RulesetsSkipRule.ActionParameters {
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

extension Cloudflare.RulesetsSkipRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionParameters: Hashable, Sendable, JSON.Coded {
        public var phase: String?
        public var phases: [Cloudflare.RulesetsSkipRule.ActionParameters.Phases]?
        public var products: [Cloudflare.RulesetsSkipRule.ActionParameters.Products]?
        public var rules: [String: [String]]?
        public var ruleset: String?
        public var rulesets: [String]?

        public init(
            phase: String? = nil,
            phases: [Cloudflare.RulesetsSkipRule.ActionParameters.Phases]? = nil,
            products: [Cloudflare.RulesetsSkipRule.ActionParameters.Products]? = nil,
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
