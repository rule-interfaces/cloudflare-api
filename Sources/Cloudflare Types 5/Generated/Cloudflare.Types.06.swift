public import Cloudflare_Namespace
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesPolish: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: Cloudflare.ZonesPolish.Value?

        public init(id: String? = nil, value: Cloudflare.ZonesPolish.Value? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare.ZonesPolish.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "lossless": .lossless
            case "lossy": .lossy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .lossless: "lossless"
        case .lossy: "lossy"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesPolish {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case lossless
        case lossy
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesResolveOverride: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: String?

        public init(id: String? = nil, value: String? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesRespectStrongEtag: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: Cloudflare.ZonesRespectStrongEtag.Value?

        public init(id: String? = nil, value: Cloudflare.ZonesRespectStrongEtag.Value? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare.ZonesRespectStrongEtag.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesRespectStrongEtag {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesResponseBuffering: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: Cloudflare.ZonesResponseBuffering.Value?

        public init(id: String? = nil, value: Cloudflare.ZonesResponseBuffering.Value? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare.ZonesResponseBuffering.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesResponseBuffering {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesRocketLoader: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: Cloudflare.ZonesRocketLoader.Value?

        public init(id: String? = nil, value: Cloudflare.ZonesRocketLoader.Value? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare.ZonesRocketLoader.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesRocketLoader {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesSecurityLevel: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: Cloudflare.ZonesSecurityLevel.Value?

        public init(id: String? = nil, value: Cloudflare.ZonesSecurityLevel.Value? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare.ZonesSecurityLevel.Value {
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

extension Cloudflare.ZonesSecurityLevel {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case essentiallyOff
        case low
        case medium
        case high
        case underAttack
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesSortQueryStringForCache: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: Cloudflare.ZonesSortQueryStringForCache.Value?

        public init(id: String? = nil, value: Cloudflare.ZonesSortQueryStringForCache.Value? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare.ZonesSortQueryStringForCache.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesSortQueryStringForCache {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesSsl: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: Cloudflare.ZonesSsl.Value?

        public init(id: String? = nil, value: Cloudflare.ZonesSsl.Value? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare.ZonesSsl.Value {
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

extension Cloudflare.ZonesSsl {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case flexible
        case full
        case strict
        case originPull
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesTrueClientIpHeader: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: Cloudflare.ZonesTrueClientIpHeader.Value?

        public init(id: String? = nil, value: Cloudflare.ZonesTrueClientIpHeader.Value? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare.ZonesTrueClientIpHeader.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesTrueClientIpHeader {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesWaf: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: Cloudflare.ZonesWaf.Value?

        public init(id: String? = nil, value: Cloudflare.ZonesWaf.Value? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare.ZonesWaf.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesWaf {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesUrlTarget: Hashable, Sendable, JSON.Coded {
        public var constraint: Cloudflare.ZonesUrlTarget.Constraint?
        public var target: String?

        public init(constraint: Cloudflare.ZonesUrlTarget.Constraint? = nil, target: String? = nil) {
            self.constraint = constraint
            self.target = target
        }
    }
}

extension Cloudflare.ZonesUrlTarget.Constraint.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "matches": .matches
            case "contains": .contains
            case "equals": .equals
            case "not_equal": .notEqual
            case "not_contain": .notContain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .matches: "matches"
        case .contains: "contains"
        case .equals: "equals"
        case .notEqual: "not_equal"
        case .notContain: "not_contain"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesUrlTarget.Constraint {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case matches
        case contains
        case equals
        case notEqual
        case notContain
        case other(String)
    }
}

extension Cloudflare.ZonesUrlTarget {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Constraint: Hashable, Sendable, JSON.Coded {
        public var `operator`: Cloudflare.ZonesUrlTarget.Constraint.Operator
        public var value: String

        public init(operator: Cloudflare.ZonesUrlTarget.Constraint.Operator, value: String) {
            self.`operator` = `operator`
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        @Named("escapedWorkerName")
        public var escapedWorkerName: String
        @Named("workerTag")
        public var workerTag: String

        public init(escapedWorkerName: String, workerTag: String) {
            self.escapedWorkerName = escapedWorkerName
            self.workerTag = workerTag
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZarazLoadRule: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var match: String
        public var op: Cloudflare.ZarazLoadRule.Op
        public var value: String

        public init(id: String, match: String, op: Cloudflare.ZarazLoadRule.Op, value: String) {
            self.id = id
            self.match = match
            self.op = op
            self.value = value
        }
    }
}

extension Cloudflare.ZarazLoadRule.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONTAINS": .contains
            case "EQUALS": .equals
            case "STARTS_WITH": .startsWith
            case "ENDS_WITH": .endsWith
            case "MATCH_REGEX": .matchRegex
            case "NOT_MATCH_REGEX": .notMatchRegex
            case "GREATER_THAN": .greaterThan
            case "GREATER_THAN_OR_EQUAL": .greaterThanOrEqual
            case "LESS_THAN": .lessThan
            case "LESS_THAN_OR_EQUAL": .lessThanOrEqual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contains: "CONTAINS"
        case .equals: "EQUALS"
        case .startsWith: "STARTS_WITH"
        case .endsWith: "ENDS_WITH"
        case .matchRegex: "MATCH_REGEX"
        case .notMatchRegex: "NOT_MATCH_REGEX"
        case .greaterThan: "GREATER_THAN"
        case .greaterThanOrEqual: "GREATER_THAN_OR_EQUAL"
        case .lessThan: "LESS_THAN"
        case .lessThanOrEqual: "LESS_THAN_OR_EQUAL"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZarazLoadRule {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contains
        case equals
        case startsWith
        case endsWith
        case matchRegex
        case notMatchRegex
        case greaterThan
        case greaterThanOrEqual
        case lessThan
        case lessThanOrEqual
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZarazClickListenerRule: Hashable, Sendable, JSON.Coded {
        public let action: Cloudflare.ZarazClickListenerRule.Action
        public var id: String
        public var settings: Cloudflare.ZarazClickListenerRule.Settings

        public init(id: String, settings: Cloudflare.ZarazClickListenerRule.Settings) {
            self.id = id
            self.settings = settings
            self.action = .clickListener
        }

        private init(action: Cloudflare.ZarazClickListenerRule.Action, id: String, settings: Cloudflare.ZarazClickListenerRule.Settings) {
            self.action = action
            self.id = id
            self.settings = settings
        }
    }
}

extension Cloudflare.ZarazClickListenerRule.Action {
    public var description: String { rawValue }
}

extension Cloudflare.ZarazClickListenerRule.Settings.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "xpath": .xpath
            case "css": .css
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .xpath: "xpath"
        case .css: "css"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZarazClickListenerRule.Settings {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case xpath
        case css
        case other(String)
    }
}

extension Cloudflare.ZarazClickListenerRule {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clickListener
    }
}

extension Cloudflare.ZarazClickListenerRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var selector: String
        public var type: Cloudflare.ZarazClickListenerRule.Settings.TypeValue
        @Named("waitForTags")
        public var waitForTags: Int64

        public init(selector: String, type: Cloudflare.ZarazClickListenerRule.Settings.TypeValue, waitForTags: Int64) {
            self.selector = selector
            self.type = type
            self.waitForTags = waitForTags
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZarazTimerRule: Hashable, Sendable, JSON.Coded {
        public let action: Cloudflare.ZarazTimerRule.Action
        public var id: String
        public var settings: Cloudflare.ZarazTimerRule.Settings

        public init(id: String, settings: Cloudflare.ZarazTimerRule.Settings) {
            self.id = id
            self.settings = settings
            self.action = .timer
        }

        private init(action: Cloudflare.ZarazTimerRule.Action, id: String, settings: Cloudflare.ZarazTimerRule.Settings) {
            self.action = action
            self.id = id
            self.settings = settings
        }
    }
}

extension Cloudflare.ZarazTimerRule.Action {
    public var description: String { rawValue }
}

extension Cloudflare.ZarazTimerRule {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case timer
    }
}

extension Cloudflare.ZarazTimerRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var interval: Int64
        public var limit: Int64

        public init(interval: Int64, limit: Int64) {
            self.interval = interval
            self.limit = limit
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZarazFormSubmissionRule: Hashable, Sendable, JSON.Coded {
        public let action: Cloudflare.ZarazFormSubmissionRule.Action
        public var id: String
        public var settings: Cloudflare.ZarazFormSubmissionRule.Settings

        public init(id: String, settings: Cloudflare.ZarazFormSubmissionRule.Settings) {
            self.id = id
            self.settings = settings
            self.action = .formSubmission
        }

        private init(action: Cloudflare.ZarazFormSubmissionRule.Action, id: String, settings: Cloudflare.ZarazFormSubmissionRule.Settings) {
            self.action = action
            self.id = id
            self.settings = settings
        }
    }
}

extension Cloudflare.ZarazFormSubmissionRule.Action {
    public var description: String { rawValue }
}

extension Cloudflare.ZarazFormSubmissionRule {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case formSubmission
    }
}

extension Cloudflare.ZarazFormSubmissionRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var selector: String
        public var validate: Bool

        public init(selector: String, validate: Bool) {
            self.selector = selector
            self.validate = validate
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZarazVariableMatchRule: Hashable, Sendable, JSON.Coded {
        public let action: Cloudflare.ZarazVariableMatchRule.Action
        public var id: String
        public var settings: Cloudflare.ZarazVariableMatchRule.Settings

        public init(id: String, settings: Cloudflare.ZarazVariableMatchRule.Settings) {
            self.id = id
            self.settings = settings
            self.action = .variableMatch
        }

        private init(action: Cloudflare.ZarazVariableMatchRule.Action, id: String, settings: Cloudflare.ZarazVariableMatchRule.Settings) {
            self.action = action
            self.id = id
            self.settings = settings
        }
    }
}

extension Cloudflare.ZarazVariableMatchRule.Action {
    public var description: String { rawValue }
}

extension Cloudflare.ZarazVariableMatchRule {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variableMatch
    }
}

extension Cloudflare.ZarazVariableMatchRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var match: String
        public var variable: String

        public init(match: String, variable: String) {
            self.match = match
            self.variable = variable
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZarazScrollDepthRule: Hashable, Sendable, JSON.Coded {
        public let action: Cloudflare.ZarazScrollDepthRule.Action
        public var id: String
        public var settings: Cloudflare.ZarazScrollDepthRule.Settings

        public init(id: String, settings: Cloudflare.ZarazScrollDepthRule.Settings) {
            self.id = id
            self.settings = settings
            self.action = .scrollDepth
        }

        private init(action: Cloudflare.ZarazScrollDepthRule.Action, id: String, settings: Cloudflare.ZarazScrollDepthRule.Settings) {
            self.action = action
            self.id = id
            self.settings = settings
        }
    }
}

extension Cloudflare.ZarazScrollDepthRule.Action {
    public var description: String { rawValue }
}

extension Cloudflare.ZarazScrollDepthRule {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scrollDepth
    }
}

extension Cloudflare.ZarazScrollDepthRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var positions: String

        public init(positions: String) {
            self.positions = positions
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZarazElementVisibilityRule: Hashable, Sendable, JSON.Coded {
        public let action: Cloudflare.ZarazElementVisibilityRule.Action
        public var id: String
        public var settings: Cloudflare.ZarazElementVisibilityRule.Settings

        public init(id: String, settings: Cloudflare.ZarazElementVisibilityRule.Settings) {
            self.id = id
            self.settings = settings
            self.action = .elementVisibility
        }

        private init(action: Cloudflare.ZarazElementVisibilityRule.Action, id: String, settings: Cloudflare.ZarazElementVisibilityRule.Settings) {
            self.action = action
            self.id = id
            self.settings = settings
        }
    }
}

extension Cloudflare.ZarazElementVisibilityRule.Action {
    public var description: String { rawValue }
}

extension Cloudflare.ZarazElementVisibilityRule {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case elementVisibility
    }
}

extension Cloudflare.ZarazElementVisibilityRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var selector: String

        public init(selector: String) {
            self.selector = selector
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZarazStringVariable: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Cloudflare.ZarazStringVariable.TypeValue
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
            self.type = .string
        }

        private init(name: String, type: Cloudflare.ZarazStringVariable.TypeValue, value: String) {
            self.name = name
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare.ZarazStringVariable.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ZarazStringVariable {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZarazSecretVariable: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Cloudflare.ZarazSecretVariable.TypeValue
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
            self.type = .secret
        }

        private init(name: String, type: Cloudflare.ZarazSecretVariable.TypeValue, value: String) {
            self.name = name
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare.ZarazSecretVariable.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ZarazSecretVariable {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secret
    }
}

extension Cloudflare.ZarazSecretVariable: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "name": name as Any,
                "value": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Zones0Rtt: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.Zones0Rtt.Id
        public var value: Cloudflare.Zones0Rtt.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.Zones0Rtt.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = ._0Rtt
        }

        private init(id: Cloudflare.Zones0Rtt.Id, value: Cloudflare.Zones0Rtt.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.Zones0Rtt.Id {
    public var description: String { rawValue }
}

extension Cloudflare.Zones0Rtt.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Zones0Rtt {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _0Rtt = "0rtt"
    }
}

extension Cloudflare.Zones0Rtt {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesAdvancedDdos: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesAdvancedDdos.Id
        public var value: Cloudflare.ZonesAdvancedDdos.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesAdvancedDdos.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .advancedDdos
        }

        private init(id: Cloudflare.ZonesAdvancedDdos.Id, value: Cloudflare.ZonesAdvancedDdos.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesAdvancedDdos.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesAdvancedDdos.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesAdvancedDdos {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case advancedDdos = "advanced_ddos"
    }
}

extension Cloudflare.ZonesAdvancedDdos {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesAlwaysOnline: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesAlwaysOnline.Id
        public var value: Cloudflare.ZonesAlwaysOnline.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesAlwaysOnline.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .alwaysOnline
        }

        private init(id: Cloudflare.ZonesAlwaysOnline.Id, value: Cloudflare.ZonesAlwaysOnline.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesAlwaysOnline.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesAlwaysOnline.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesAlwaysOnline {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case alwaysOnline = "always_online"
    }
}

extension Cloudflare.ZonesAlwaysOnline {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesAlwaysUseHttps2: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesAlwaysUseHttps2.Id
        public var value: Cloudflare.ZonesAlwaysUseHttps2.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesAlwaysUseHttps2.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .alwaysUseHttps
        }

        private init(id: Cloudflare.ZonesAlwaysUseHttps2.Id, value: Cloudflare.ZonesAlwaysUseHttps2.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesAlwaysUseHttps2.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesAlwaysUseHttps2.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesAlwaysUseHttps2 {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case alwaysUseHttps = "always_use_https"
    }
}

extension Cloudflare.ZonesAlwaysUseHttps2 {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesAutomaticHttpsRewrites2: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesAutomaticHttpsRewrites2.Id
        public var value: Cloudflare.ZonesAutomaticHttpsRewrites2.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesAutomaticHttpsRewrites2.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .automaticHttpsRewrites
        }

        private init(id: Cloudflare.ZonesAutomaticHttpsRewrites2.Id, value: Cloudflare.ZonesAutomaticHttpsRewrites2.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesAutomaticHttpsRewrites2.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesAutomaticHttpsRewrites2.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesAutomaticHttpsRewrites2 {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case automaticHttpsRewrites = "automatic_https_rewrites"
    }
}

extension Cloudflare.ZonesAutomaticHttpsRewrites2 {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}
