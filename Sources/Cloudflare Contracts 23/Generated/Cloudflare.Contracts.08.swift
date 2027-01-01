public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts23.Accounts.Mnm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            var bulk: CloudflareContracts23.Accounts.Mnm.Rules.Bulk { get }
            var advertisement: CloudflareContracts23.Accounts.Mnm.Rules.Advertisement { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmRulesCollectionResponse
            func create(accountId: String, _ request: CloudflareContracts23.Accounts.Mnm.Rules.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmRulesSingleResponse
            func replace(accountId: String, _ request: CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmRulesSingleResponse
            func get(accountId: String, ruleId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmRulesSingleResponse
            func update(
                accountId: String,
                ruleId: String,
                _ request: CloudflareContracts23.Accounts.Mnm.Rules.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmRulesSingleResponse
            func delete(accountId: String, ruleId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmRulesSingleResponse
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Mnm.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "mnm/rules"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicVisibilityMnmMnmRulesCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicVisibilityMnmMnmRulesCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "mnm/rules"
        HTTP.Body.json(CloudflareContracts23.Accounts.Mnm.Rules.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicVisibilityMnmMnmRulesSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicVisibilityMnmMnmRulesSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "mnm/rules"
        HTTP.Body.json(CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicVisibilityMnmMnmRulesSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicVisibilityMnmMnmRulesSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "mnm/rules"
        \.ruleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicVisibilityMnmMnmRulesSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicVisibilityMnmMnmRulesSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "mnm/rules"
        \.ruleId
        HTTP.Body.json(CloudflareContracts23.Accounts.Mnm.Rules.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicVisibilityMnmMnmRulesSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicVisibilityMnmMnmRulesSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "mnm/rules"
        \.ruleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicVisibilityMnmMnmRulesSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicVisibilityMnmMnmRulesSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules {
    public enum Request {}
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var prefixes: [String]
        public var type: CloudflareContracts23.Accounts.Mnm.Rules.Request.Create.TypeValue
        public var automaticAdvertisement: Bool?
        public var bandwidthThreshold: Double?
        public var duration: CloudflareContracts23.Accounts.Mnm.Rules.Request.Create.Duration?
        public var packetThreshold: Double?
        public var prefixMatch: CloudflareContracts23.Accounts.Mnm.Rules.Request.Create.PrefixMatch?
        public var zscoreSensitivity: CloudflareContracts23.Accounts.Mnm.Rules.Request.Create.ZscoreSensitivity?
        public var zscoreTarget: CloudflareContracts23.Accounts.Mnm.Rules.Request.Create.ZscoreTarget?

        public init(
            name: String,
            prefixes: [String],
            type: CloudflareContracts23.Accounts.Mnm.Rules.Request.Create.TypeValue,
            automaticAdvertisement: Bool? = nil,
            bandwidthThreshold: Double? = nil,
            duration: CloudflareContracts23.Accounts.Mnm.Rules.Request.Create.Duration? = nil,
            packetThreshold: Double? = nil,
            prefixMatch: CloudflareContracts23.Accounts.Mnm.Rules.Request.Create.PrefixMatch? = nil,
            zscoreSensitivity: CloudflareContracts23.Accounts.Mnm.Rules.Request.Create.ZscoreSensitivity? = nil,
            zscoreTarget: CloudflareContracts23.Accounts.Mnm.Rules.Request.Create.ZscoreTarget? = nil
        ) {
            self.name = name
            self.prefixes = prefixes
            self.type = type
            self.automaticAdvertisement = automaticAdvertisement
            self.bandwidthThreshold = bandwidthThreshold
            self.duration = duration
            self.packetThreshold = packetThreshold
            self.prefixMatch = prefixMatch
            self.zscoreSensitivity = zscoreSensitivity
            self.zscoreTarget = zscoreTarget
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var prefixes: [String]
        public var type: CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace.TypeValue
        public var automaticAdvertisement: Bool?
        public var bandwidthThreshold: Double?
        public var duration: CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace.Duration?
        public var packetThreshold: Double?
        public var prefixMatch: CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace.PrefixMatch?
        public var zscoreSensitivity: CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace.ZscoreSensitivity?
        public var zscoreTarget: CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace.ZscoreTarget?

        public init(
            name: String,
            prefixes: [String],
            type: CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace.TypeValue,
            automaticAdvertisement: Bool? = nil,
            bandwidthThreshold: Double? = nil,
            duration: CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace.Duration? = nil,
            packetThreshold: Double? = nil,
            prefixMatch: CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace.PrefixMatch? = nil,
            zscoreSensitivity: CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace.ZscoreSensitivity? = nil,
            zscoreTarget: CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace.ZscoreTarget? = nil
        ) {
            self.name = name
            self.prefixes = prefixes
            self.type = type
            self.automaticAdvertisement = automaticAdvertisement
            self.bandwidthThreshold = bandwidthThreshold
            self.duration = duration
            self.packetThreshold = packetThreshold
            self.prefixMatch = prefixMatch
            self.zscoreSensitivity = zscoreSensitivity
            self.zscoreTarget = zscoreTarget
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var prefixes: [String]
        public var type: CloudflareContracts23.Accounts.Mnm.Rules.Request.Update.TypeValue
        public var automaticAdvertisement: Bool?
        public var bandwidthThreshold: Double?
        public var duration: CloudflareContracts23.Accounts.Mnm.Rules.Request.Update.Duration?
        public var packetThreshold: Double?
        public var prefixMatch: CloudflareContracts23.Accounts.Mnm.Rules.Request.Update.PrefixMatch?
        public var zscoreSensitivity: CloudflareContracts23.Accounts.Mnm.Rules.Request.Update.ZscoreSensitivity?
        public var zscoreTarget: CloudflareContracts23.Accounts.Mnm.Rules.Request.Update.ZscoreTarget?

        public init(
            name: String,
            prefixes: [String],
            type: CloudflareContracts23.Accounts.Mnm.Rules.Request.Update.TypeValue,
            automaticAdvertisement: Bool? = nil,
            bandwidthThreshold: Double? = nil,
            duration: CloudflareContracts23.Accounts.Mnm.Rules.Request.Update.Duration? = nil,
            packetThreshold: Double? = nil,
            prefixMatch: CloudflareContracts23.Accounts.Mnm.Rules.Request.Update.PrefixMatch? = nil,
            zscoreSensitivity: CloudflareContracts23.Accounts.Mnm.Rules.Request.Update.ZscoreSensitivity? = nil,
            zscoreTarget: CloudflareContracts23.Accounts.Mnm.Rules.Request.Update.ZscoreTarget? = nil
        ) {
            self.name = name
            self.prefixes = prefixes
            self.type = type
            self.automaticAdvertisement = automaticAdvertisement
            self.bandwidthThreshold = bandwidthThreshold
            self.duration = duration
            self.packetThreshold = packetThreshold
            self.prefixMatch = prefixMatch
            self.zscoreSensitivity = zscoreSensitivity
            self.zscoreTarget = zscoreTarget
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Create.Duration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1m": ._1M
            case "5m": ._5M
            case "10m": ._10M
            case "15m": ._15M
            case "20m": ._20M
            case "30m": ._30M
            case "45m": ._45M
            case "60m": ._60M
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1M: "1m"
        case ._5M: "5m"
        case ._10M: "10m"
        case ._15M: "15m"
        case ._20M: "20m"
        case ._30M: "30m"
        case ._45M: "45m"
        case ._60M: "60m"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Create.PrefixMatch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exact": .exact
            case "subnet": .subnet
            case "supernet": .supernet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exact: "exact"
        case .subnet: "subnet"
        case .supernet: "supernet"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "threshold": .threshold
            case "zscore": .zscore
            case "advanced_ddos": .advancedDdos
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .threshold: "threshold"
        case .zscore: "zscore"
        case .advancedDdos: "advanced_ddos"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Create.ZscoreSensitivity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Create.ZscoreTarget {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bits": .bits
            case "packets": .packets
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bits: "bits"
        case .packets: "packets"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Create {
    public enum Duration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1M
        case _5M
        case _10M
        case _15M
        case _20M
        case _30M
        case _45M
        case _60M
        case other(String)
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Create {
    public enum PrefixMatch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case subnet
        case supernet
        case other(String)
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case threshold
        case zscore
        case advancedDdos
        case other(String)
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Create {
    public enum ZscoreSensitivity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Create {
    public enum ZscoreTarget: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bits
        case packets
        case other(String)
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace.Duration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1m": ._1M
            case "5m": ._5M
            case "10m": ._10M
            case "15m": ._15M
            case "20m": ._20M
            case "30m": ._30M
            case "45m": ._45M
            case "60m": ._60M
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1M: "1m"
        case ._5M: "5m"
        case ._10M: "10m"
        case ._15M: "15m"
        case ._20M: "20m"
        case ._30M: "30m"
        case ._45M: "45m"
        case ._60M: "60m"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace.PrefixMatch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exact": .exact
            case "subnet": .subnet
            case "supernet": .supernet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exact: "exact"
        case .subnet: "subnet"
        case .supernet: "supernet"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "threshold": .threshold
            case "zscore": .zscore
            case "advanced_ddos": .advancedDdos
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .threshold: "threshold"
        case .zscore: "zscore"
        case .advancedDdos: "advanced_ddos"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace.ZscoreSensitivity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace.ZscoreTarget {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bits": .bits
            case "packets": .packets
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bits: "bits"
        case .packets: "packets"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace {
    public enum Duration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1M
        case _5M
        case _10M
        case _15M
        case _20M
        case _30M
        case _45M
        case _60M
        case other(String)
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace {
    public enum PrefixMatch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case subnet
        case supernet
        case other(String)
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case threshold
        case zscore
        case advancedDdos
        case other(String)
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace {
    public enum ZscoreSensitivity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace {
    public enum ZscoreTarget: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bits
        case packets
        case other(String)
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Update.Duration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1m": ._1M
            case "5m": ._5M
            case "10m": ._10M
            case "15m": ._15M
            case "20m": ._20M
            case "30m": ._30M
            case "45m": ._45M
            case "60m": ._60M
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1M: "1m"
        case ._5M: "5m"
        case ._10M: "10m"
        case ._15M: "15m"
        case ._20M: "20m"
        case ._30M: "30m"
        case ._45M: "45m"
        case ._60M: "60m"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Update.PrefixMatch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exact": .exact
            case "subnet": .subnet
            case "supernet": .supernet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exact: "exact"
        case .subnet: "subnet"
        case .supernet: "supernet"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Update.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "threshold": .threshold
            case "zscore": .zscore
            case "advanced_ddos": .advancedDdos
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .threshold: "threshold"
        case .zscore: "zscore"
        case .advancedDdos: "advanced_ddos"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Update.ZscoreSensitivity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Update.ZscoreTarget {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bits": .bits
            case "packets": .packets
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bits: "bits"
        case .packets: "packets"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Update {
    public enum Duration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1M
        case _5M
        case _10M
        case _15M
        case _20M
        case _30M
        case _45M
        case _60M
        case other(String)
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Update {
    public enum PrefixMatch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case subnet
        case supernet
        case other(String)
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case threshold
        case zscore
        case advancedDdos
        case other(String)
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Update {
    public enum ZscoreSensitivity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Request.Update {
    public enum ZscoreTarget: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bits
        case packets
        case other(String)
    }
}
