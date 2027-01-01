public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    public enum RulesetsSetCacheControlDirective: Hashable, Sendable, JSON.Coded {
        indirect case setDirective(Cloudflare.RulesetsSetCacheControlDirective.SetDirective)
        indirect case removeDirective(Cloudflare.RulesetsSetCacheControlDirective.RemoveDirective)
        case other(JSON)
    }
}

extension Cloudflare.RulesetsSetCacheControlDirective.SetDirective.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "set": .set
            case "remove": .remove
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .set: "set"
        case .remove: "remove"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsSetCacheControlDirective.SetDirective {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case set
        case remove
        case other(String)
    }
}

extension Cloudflare.RulesetsSetCacheControlDirective.RemoveDirective.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "set": .set
            case "remove": .remove
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .set: "set"
        case .remove: "remove"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsSetCacheControlDirective.RemoveDirective {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case set
        case remove
        case other(String)
    }
}

extension Cloudflare.RulesetsSetCacheControlDirective {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["operation"]) {
                    do throws(JSON.Error) {
                        return .setDirective(try Cloudflare.RulesetsSetCacheControlDirective.SetDirective.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["operation"]) { return .removeDirective(try Cloudflare.RulesetsSetCacheControlDirective.RemoveDirective.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .setDirective(let value): try Cloudflare.RulesetsSetCacheControlDirective.SetDirective.coder.json(value)
                case .removeDirective(let value): try Cloudflare.RulesetsSetCacheControlDirective.RemoveDirective.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.RulesetsSetCacheControlDirective {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetDirective: Hashable, Sendable, JSON.Coded {
        public var operation: Cloudflare.RulesetsSetCacheControlDirective.SetDirective.Operation
        public var cloudflareOnly: Bool?

        public init(operation: Cloudflare.RulesetsSetCacheControlDirective.SetDirective.Operation, cloudflareOnly: Bool? = nil) {
            self.operation = operation
            self.cloudflareOnly = cloudflareOnly
        }
    }
}

extension Cloudflare.RulesetsSetCacheControlDirective {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveDirective: Hashable, Sendable, JSON.Coded {
        public var operation: Cloudflare.RulesetsSetCacheControlDirective.RemoveDirective.Operation
        public var cloudflareOnly: Bool?

        public init(operation: Cloudflare.RulesetsSetCacheControlDirective.RemoveDirective.Operation, cloudflareOnly: Bool? = nil) {
            self.operation = operation
            self.cloudflareOnly = cloudflareOnly
        }
    }
}

extension Cloudflare {
    public enum RulesetsSetCacheControlDirectiveWithValue: Hashable, Sendable, JSON.Coded {
        indirect case setDirective(Cloudflare.RulesetsSetCacheControlDirectiveWithValue.SetDirective)
        indirect case removeDirective(Cloudflare.RulesetsSetCacheControlDirectiveWithValue.RemoveDirective)
        case other(JSON)
    }
}

extension Cloudflare.RulesetsSetCacheControlDirectiveWithValue.SetDirective.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "set": .set
            case "remove": .remove
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .set: "set"
        case .remove: "remove"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsSetCacheControlDirectiveWithValue.SetDirective {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case set
        case remove
        case other(String)
    }
}

extension Cloudflare.RulesetsSetCacheControlDirectiveWithValue.RemoveDirective.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "set": .set
            case "remove": .remove
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .set: "set"
        case .remove: "remove"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsSetCacheControlDirectiveWithValue.RemoveDirective {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case set
        case remove
        case other(String)
    }
}

extension Cloudflare.RulesetsSetCacheControlDirectiveWithValue {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["operation", "value"]) {
                    return .setDirective(try Cloudflare.RulesetsSetCacheControlDirectiveWithValue.SetDirective.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["operation"]) { return .removeDirective(try Cloudflare.RulesetsSetCacheControlDirectiveWithValue.RemoveDirective.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .setDirective(let value): try Cloudflare.RulesetsSetCacheControlDirectiveWithValue.SetDirective.coder.json(value)
                case .removeDirective(let value): try Cloudflare.RulesetsSetCacheControlDirectiveWithValue.RemoveDirective.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.RulesetsSetCacheControlDirectiveWithValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetDirective: Hashable, Sendable, JSON.Coded {
        public var operation: Cloudflare.RulesetsSetCacheControlDirectiveWithValue.SetDirective.Operation
        public var value: Int64
        public var cloudflareOnly: Bool?

        public init(operation: Cloudflare.RulesetsSetCacheControlDirectiveWithValue.SetDirective.Operation, value: Int64, cloudflareOnly: Bool? = nil) {
            self.operation = operation
            self.value = value
            self.cloudflareOnly = cloudflareOnly
        }
    }
}

extension Cloudflare.RulesetsSetCacheControlDirectiveWithValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveDirective: Hashable, Sendable, JSON.Coded {
        public var operation: Cloudflare.RulesetsSetCacheControlDirectiveWithValue.RemoveDirective.Operation
        public var cloudflareOnly: Bool?

        public init(operation: Cloudflare.RulesetsSetCacheControlDirectiveWithValue.RemoveDirective.Operation, cloudflareOnly: Bool? = nil) {
            self.operation = operation
            self.cloudflareOnly = cloudflareOnly
        }
    }
}

extension Cloudflare {
    public enum RulesetsSetCacheControlDirectiveWithQualifiers: Hashable, Sendable, JSON.Coded {
        indirect case setDirective(Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers.SetDirective)
        indirect case removeDirective(Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers.RemoveDirective)
        case other(JSON)
    }
}

extension Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers.SetDirective.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "set": .set
            case "remove": .remove
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .set: "set"
        case .remove: "remove"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers.SetDirective {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case set
        case remove
        case other(String)
    }
}

extension Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers.RemoveDirective.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "set": .set
            case "remove": .remove
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .set: "set"
        case .remove: "remove"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers.RemoveDirective {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case set
        case remove
        case other(String)
    }
}

extension Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["operation"]) {
                    do throws(JSON.Error) {
                        return .setDirective(try Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers.SetDirective.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["operation"]) {
                    return .removeDirective(try Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers.RemoveDirective.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .setDirective(let value): try Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers.SetDirective.coder.json(value)
                case .removeDirective(let value): try Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers.RemoveDirective.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetDirective: Hashable, Sendable, JSON.Coded {
        public var operation: Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers.SetDirective.Operation
        public var cloudflareOnly: Bool?
        public var qualifiers: [String]?

        public init(operation: Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers.SetDirective.Operation, cloudflareOnly: Bool? = nil, qualifiers: [String]? = nil) {
            self.operation = operation
            self.cloudflareOnly = cloudflareOnly
            self.qualifiers = qualifiers
        }
    }
}

extension Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveDirective: Hashable, Sendable, JSON.Coded {
        public var operation: Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers.RemoveDirective.Operation
        public var cloudflareOnly: Bool?

        public init(operation: Cloudflare.RulesetsSetCacheControlDirectiveWithQualifiers.RemoveDirective.Operation, cloudflareOnly: Bool? = nil) {
            self.operation = operation
            self.cloudflareOnly = cloudflareOnly
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsSetCacheSettingsBrowserTTL: Hashable, Sendable, JSON.Coded {
        public var mode: Cloudflare.RulesetsSetCacheSettingsBrowserTTL.Mode
        public var `default`: Int64?

        public init(mode: Cloudflare.RulesetsSetCacheSettingsBrowserTTL.Mode, default: Int64? = nil) {
            self.mode = mode
            self.`default` = `default`
        }
    }
}

extension Cloudflare.RulesetsSetCacheSettingsBrowserTTL.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "respect_origin": .respectOrigin
            case "bypass_by_default": .bypassByDefault
            case "override_origin": .overrideOrigin
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .respectOrigin: "respect_origin"
        case .bypassByDefault: "bypass_by_default"
        case .overrideOrigin: "override_origin"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsSetCacheSettingsBrowserTTL {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case respectOrigin
        case bypassByDefault
        case overrideOrigin
        case bypass
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsSetCacheSettingsCacheReserve: Hashable, Sendable, JSON.Coded {
        public var eligible: Bool
        public var minimumFileSize: Int64?

        public init(eligible: Bool, minimumFileSize: Int64? = nil) {
            self.eligible = eligible
            self.minimumFileSize = minimumFileSize
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsSetCacheSettingsEdgeTTL: Hashable, Sendable, JSON.Coded {
        public var mode: Cloudflare.RulesetsSetCacheSettingsEdgeTTL.Mode
        public var `default`: Int64?
        public var statusCodeTtl: [Cloudflare.RulesetsSetCacheSettingsEdgeTTL.StatusCodeTtl]?

        public init(mode: Cloudflare.RulesetsSetCacheSettingsEdgeTTL.Mode, default: Int64? = nil, statusCodeTtl: [Cloudflare.RulesetsSetCacheSettingsEdgeTTL.StatusCodeTtl]? = nil) {
            self.mode = mode
            self.`default` = `default`
            self.statusCodeTtl = statusCodeTtl
        }
    }
}

extension Cloudflare.RulesetsSetCacheSettingsEdgeTTL.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "respect_origin": .respectOrigin
            case "bypass_by_default": .bypassByDefault
            case "override_origin": .overrideOrigin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .respectOrigin: "respect_origin"
        case .bypassByDefault: "bypass_by_default"
        case .overrideOrigin: "override_origin"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsSetCacheSettingsEdgeTTL.StatusCodeTtl {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusCodeRange: Hashable, Sendable, JSON.Coded {
        public var from: Int64?
        public var to: Int64?

        public init(from: Int64? = nil, to: Int64? = nil) {
            self.from = from
            self.to = to
        }
    }
}

extension Cloudflare.RulesetsSetCacheSettingsEdgeTTL {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case respectOrigin
        case bypassByDefault
        case overrideOrigin
        case other(String)
    }
}

extension Cloudflare.RulesetsSetCacheSettingsEdgeTTL {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusCodeTtl: Hashable, Sendable, JSON.Coded {
        public var value: Int64
        public var statusCode: Int64?
        public var statusCodeRange: Cloudflare.RulesetsSetCacheSettingsEdgeTTL.StatusCodeTtl.StatusCodeRange?

        public init(value: Int64, statusCode: Int64? = nil, statusCodeRange: Cloudflare.RulesetsSetCacheSettingsEdgeTTL.StatusCodeTtl.StatusCodeRange? = nil) {
            self.value = value
            self.statusCode = statusCode
            self.statusCodeRange = statusCodeRange
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsSetCacheSettingsOriginRangeRequests: Hashable, Sendable, JSON.Coded {
        public var mode: Cloudflare.RulesetsSetCacheSettingsOriginRangeRequests.Mode

        public init(mode: Cloudflare.RulesetsSetCacheSettingsOriginRangeRequests.Mode) {
            self.mode = mode
        }
    }
}

extension Cloudflare.RulesetsSetCacheSettingsOriginRangeRequests.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            case "default": .`default`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .`default`: "default"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RulesetsSetCacheSettingsOriginRangeRequests {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case `default`
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsSetCacheSettingsServeStale: Hashable, Sendable, JSON.Coded {
        public var disableStaleWhileUpdating: Bool?

        public init(disableStaleWhileUpdating: Bool? = nil) {
            self.disableStaleWhileUpdating = disableStaleWhileUpdating
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsSetCacheSettingsSharedDictionary: Hashable, Sendable, JSON.Coded {
        public var matchPattern: String

        public init(matchPattern: String) {
            self.matchPattern = matchPattern
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsSetConfigAutominify: Hashable, Sendable, JSON.Coded {
        public var css: Bool?
        public var html: Bool?
        public var js: Bool?

        public init(css: Bool? = nil, html: Bool? = nil, js: Bool? = nil) {
            self.css = css
            self.html = html
            self.js = js
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsRuleExposedCredentialCheck: Hashable, Sendable, JSON.Coded {
        public var passwordExpression: String
        public var usernameExpression: String

        public init(passwordExpression: String, usernameExpression: String) {
            self.passwordExpression = passwordExpression
            self.usernameExpression = usernameExpression
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsRuleLogging: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsRuleRatelimit: Hashable, Sendable, JSON.Coded {
        public var characteristics: [String]
        public var period: Int64
        public var countingExpression: String?
        public var mitigationTimeout: Int64?
        public var requestsPerPeriod: Int64?
        public var requestsToOrigin: Bool?
        public var scorePerPeriod: Int64?
        public var scoreResponseHeaderName: String?

        public init(
            characteristics: [String],
            period: Int64,
            countingExpression: String? = nil,
            mitigationTimeout: Int64? = nil,
            requestsPerPeriod: Int64? = nil,
            requestsToOrigin: Bool? = nil,
            scorePerPeriod: Int64? = nil,
            scoreResponseHeaderName: String? = nil
        ) {
            self.characteristics = characteristics
            self.period = period
            self.countingExpression = countingExpression
            self.mitigationTimeout = mitigationTimeout
            self.requestsPerPeriod = requestsPerPeriod
            self.requestsToOrigin = requestsToOrigin
            self.scorePerPeriod = scorePerPeriod
            self.scoreResponseHeaderName = scoreResponseHeaderName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretsStoreCreateSecretObject: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String
        public var comment: String?
        public var scopes: [Cloudflare.SecretsStoreCreateSecretObject.Scopes]?

        public init(name: String, value: String, comment: String? = nil, scopes: [Cloudflare.SecretsStoreCreateSecretObject.Scopes]? = nil) {
            self.name = name
            self.value = value
            self.comment = comment
            self.scopes = scopes
        }
    }
}

extension Cloudflare.SecretsStoreCreateSecretObject.Scopes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workers": .workers
            case "ai_gateway": .aiGateway
            case "dex": .dex
            case "access": .access
            case "containers": .containers
            case "websearch": .websearch
            case "agents": .agents
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workers: "workers"
        case .aiGateway: "ai_gateway"
        case .dex: "dex"
        case .access: "access"
        case .containers: "containers"
        case .websearch: "websearch"
        case .agents: "agents"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SecretsStoreCreateSecretObject {
    public enum Scopes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workers
        case aiGateway
        case dex
        case access
        case containers
        case websearch
        case agents
        case other(String)
    }
}

extension Cloudflare.SecretsStoreCreateSecretObject: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "name": name as Any,
                "value": "hidden",
                "comment": comment as Any,
                "scopes": scopes as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    public enum SecurityCenterNewScanRequest: Hashable, Sendable, JSON.Coded {
        indirect case issueType(Cloudflare.SecurityCenterNewScanRequest.IssueType)
        indirect case issueClass(Cloudflare.SecurityCenterNewScanRequest.IssueClass)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension Cloudflare.SecurityCenterNewScanRequest.IssueType.IssueTypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "compliance_violation": .complianceViolation
            case "email_security": .emailSecurity
            case "exposed_infrastructure": .exposedInfrastructure
            case "insecure_configuration": .insecureConfiguration
            case "weak_authentication": .weakAuthentication
            case "configuration_suggestion": .configurationSuggestion
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complianceViolation: "compliance_violation"
        case .emailSecurity: "email_security"
        case .exposedInfrastructure: "exposed_infrastructure"
        case .insecureConfiguration: "insecure_configuration"
        case .weakAuthentication: "weak_authentication"
        case .configurationSuggestion: "configuration_suggestion"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SecurityCenterNewScanRequest.IssueType {
    public enum IssueTypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complianceViolation
        case emailSecurity
        case exposedInfrastructure
        case insecureConfiguration
        case weakAuthentication
        case configurationSuggestion
        case other(String)
    }
}

extension Cloudflare.SecurityCenterNewScanRequest {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["issue_type"]) { return .issueType(try Cloudflare.SecurityCenterNewScanRequest.IssueType.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["issue_class"]) { return .issueClass(try Cloudflare.SecurityCenterNewScanRequest.IssueClass.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .issueType(let value): try Cloudflare.SecurityCenterNewScanRequest.IssueType.coder.json(value)
                case .issueClass(let value): try Cloudflare.SecurityCenterNewScanRequest.IssueClass.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.SecurityCenterNewScanRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueType: Hashable, Sendable, JSON.Coded {
        public var issueType: Cloudflare.SecurityCenterNewScanRequest.IssueType.IssueTypeValue

        public init(issueType: Cloudflare.SecurityCenterNewScanRequest.IssueType.IssueTypeValue) {
            self.issueType = issueType
        }
    }
}

extension Cloudflare.SecurityCenterNewScanRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueClass: Hashable, Sendable, JSON.Coded {
        public var issueClass: String

        public init(issueClass: String) {
            self.issueClass = issueClass
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityCenterNewScanResponse: Hashable, Sendable, JSON.Coded {
        public var scanId: String?

        public init(scanId: String? = nil) {
            self.scanId = scanId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityCenterAccountStateResponse: Hashable, Sendable, JSON.Coded {
        public var recentDormantReactivation: Bool
        public var scansEnabled: Bool

        public init(recentDormantReactivation: Bool, scansEnabled: Bool) {
            self.recentDormantReactivation = recentDormantReactivation
            self.scansEnabled = scansEnabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeedWorkerTransformationsResult: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: String
        public var allowedOrigins: [String]?

        public init(enabled: Bool, id: String, allowedOrigins: [String]? = nil) {
            self.enabled = enabled
            self.id = id
            self.allowedOrigins = allowedOrigins
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeedZoneConfigItem: Hashable, Sendable, JSON.Coded {
        public var cfZoneTag: String?
        public var editable: Bool?
        public var id: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: String?

        public init(cfZoneTag: String? = nil, editable: Bool? = nil, id: String? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, value: String? = nil) {
            self.cfZoneTag = cfZoneTag
            self.editable = editable
            self.id = id
            self.modifiedOn = modifiedOn
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeedUtBillingResponse: Hashable, Sendable, JSON.Coded {
        public var editable: Bool?
        public var id: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: String?

        public init(editable: Bool? = nil, id: String? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, value: String? = nil) {
            self.editable = editable
            self.id = id
            self.modifiedOn = modifiedOn
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSharingCreateShareExcludedRecipientRequest: Hashable, Sendable, JSON.Coded {
        public var accountId: String

        public init(accountId: String) {
            self.accountId = accountId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSharingShareRecipientMutationRequest: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var recipientAccountId: String?

        public init(accountId: String? = nil, recipientAccountId: String? = nil) {
            self.accountId = accountId
            self.recipientAccountId = recipientAccountId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSharingCreateShareRecipientRequest: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var organizationId: String?
        public var recipientAccountId: String?

        public init(accountId: String? = nil, organizationId: String? = nil, recipientAccountId: String? = nil) {
            self.accountId = accountId
            self.organizationId = organizationId
            self.recipientAccountId = recipientAccountId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSharingCreateShareResourceRequest: Hashable, Sendable, JSON.Coded {
        public var meta: JSON
        public var resourceAccountId: String
        public var resourceId: String
        public var resourceType: Cloudflare.ResourceSharingCreateShareResourceRequest.ResourceType

        public init(meta: JSON, resourceAccountId: String, resourceId: String, resourceType: Cloudflare.ResourceSharingCreateShareResourceRequest.ResourceType) {
            self.meta = meta
            self.resourceAccountId = resourceAccountId
            self.resourceId = resourceId
            self.resourceType = resourceType
        }
    }
}

extension Cloudflare.ResourceSharingCreateShareResourceRequest.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom-ruleset": .customRuleset
            case "gateway-policy": .gatewayPolicy
            case "gateway-destination-ip": .gatewayDestinationIp
            case "gateway-block-page-settings": .gatewayBlockPageSettings
            case "gateway-extended-email-matching": .gatewayExtendedEmailMatching
            case "idp-federation-grant": .idpFederationGrant
            case "trust-grant": .trustGrant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customRuleset: "custom-ruleset"
        case .gatewayPolicy: "gateway-policy"
        case .gatewayDestinationIp: "gateway-destination-ip"
        case .gatewayBlockPageSettings: "gateway-block-page-settings"
        case .gatewayExtendedEmailMatching: "gateway-extended-email-matching"
        case .idpFederationGrant: "idp-federation-grant"
        case .trustGrant: "trust-grant"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ResourceSharingCreateShareResourceRequest {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customRuleset
        case gatewayPolicy
        case gatewayDestinationIp
        case gatewayBlockPageSettings
        case gatewayExtendedEmailMatching
        case idpFederationGrant
        case trustGrant
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result43: Hashable, Sendable, JSON.Coded {
        public var subscriptionId: String?

        public init(subscriptionId: String? = nil) {
            self.subscriptionId = subscriptionId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo12: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var perPage: Int64
        public var totalCount: Int64
        public var cursor: String?
        public var page: Int64?
        public var totalPages: Int64?

        public init(count: Int64, perPage: Int64, totalCount: Int64, cursor: String? = nil, page: Int64? = nil, totalPages: Int64? = nil) {
            self.count = count
            self.perPage = perPage
            self.totalCount = totalCount
            self.cursor = cursor
            self.page = page
            self.totalPages = totalPages
        }
    }
}
