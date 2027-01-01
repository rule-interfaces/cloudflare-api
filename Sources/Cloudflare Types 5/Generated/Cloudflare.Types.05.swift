public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WafManagedRulesTraditionalDenyRule: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var group: Cloudflare.WafManagedRulesTraditionalDenyRule.Group
        public var id: String
        public var packageId: String
        public var priority: String
        public var allowedModes: [Cloudflare.WafManagedRulesTraditionalDenyRule.AllowedModes]
        public var defaultMode: Cloudflare.WafManagedRulesTraditionalDenyRule.DefaultMode
        public var mode: Cloudflare.WafManagedRulesTraditionalDenyRule.Mode

        public init(
            description: String,
            group: Cloudflare.WafManagedRulesTraditionalDenyRule.Group,
            id: String,
            packageId: String,
            priority: String,
            allowedModes: [Cloudflare.WafManagedRulesTraditionalDenyRule.AllowedModes],
            defaultMode: Cloudflare.WafManagedRulesTraditionalDenyRule.DefaultMode,
            mode: Cloudflare.WafManagedRulesTraditionalDenyRule.Mode
        ) {
            self.description = description
            self.group = group
            self.id = id
            self.packageId = packageId
            self.priority = priority
            self.allowedModes = allowedModes
            self.defaultMode = defaultMode
            self.mode = mode
        }
    }
}

extension Cloudflare.WafManagedRulesTraditionalDenyRule.AllowedModes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "disable": .disable
            case "simulate": .simulate
            case "block": .block
            case "challenge": .challenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .disable: "disable"
        case .simulate: "simulate"
        case .block: "block"
        case .challenge: "challenge"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WafManagedRulesTraditionalDenyRule.DefaultMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disable": .disable
            case "simulate": .simulate
            case "block": .block
            case "challenge": .challenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disable: "disable"
        case .simulate: "simulate"
        case .block: "block"
        case .challenge: "challenge"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WafManagedRulesTraditionalDenyRule.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "disable": .disable
            case "simulate": .simulate
            case "block": .block
            case "challenge": .challenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .disable: "disable"
        case .simulate: "simulate"
        case .block: "block"
        case .challenge: "challenge"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WafManagedRulesTraditionalDenyRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Group: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare.WafManagedRulesTraditionalDenyRule {
    public enum AllowedModes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case disable
        case simulate
        case block
        case challenge
        case other(String)
    }
}

extension Cloudflare.WafManagedRulesTraditionalDenyRule {
    public enum DefaultMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disable
        case simulate
        case block
        case challenge
        case other(String)
    }
}

extension Cloudflare.WafManagedRulesTraditionalDenyRule {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case disable
        case simulate
        case block
        case challenge
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WafManagedRulesTraditionalAllowRule: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var group: Cloudflare.WafManagedRulesTraditionalAllowRule.Group
        public var id: String
        public var packageId: String
        public var priority: String
        public var allowedModes: [Cloudflare.WafManagedRulesTraditionalAllowRule.AllowedModes]
        public var mode: Cloudflare.WafManagedRulesTraditionalAllowRule.Mode

        public init(
            description: String,
            group: Cloudflare.WafManagedRulesTraditionalAllowRule.Group,
            id: String,
            packageId: String,
            priority: String,
            allowedModes: [Cloudflare.WafManagedRulesTraditionalAllowRule.AllowedModes],
            mode: Cloudflare.WafManagedRulesTraditionalAllowRule.Mode
        ) {
            self.description = description
            self.group = group
            self.id = id
            self.packageId = packageId
            self.priority = priority
            self.allowedModes = allowedModes
            self.mode = mode
        }
    }
}

extension Cloudflare.WafManagedRulesTraditionalAllowRule.AllowedModes {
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

extension Cloudflare.WafManagedRulesTraditionalAllowRule.Mode {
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

extension Cloudflare.WafManagedRulesTraditionalAllowRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Group: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare.WafManagedRulesTraditionalAllowRule {
    public enum AllowedModes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.WafManagedRulesTraditionalAllowRule {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    public enum TlsCertificatesAndHostnamesValue: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case choice(Cloudflare.TlsCertificatesAndHostnamesValue.Choice)
        indirect case choice2(Cloudflare.TlsCertificatesAndHostnamesValue.Choice2)
        case other(JSON)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesValue.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1.0": ._10
            case "1.1": ._11
            case "1.2": ._12
            case "1.3": ._13
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._10: "1.0"
        case ._11: "1.1"
        case ._12: "1.2"
        case ._13: "1.3"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesValue.Choice2 {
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

extension Cloudflare.TlsCertificatesAndHostnamesValue {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("1.0"), .string("1.1"), .string("1.2"), .string("1.3")].contains(json) {
                    return .choice(try Cloudflare.TlsCertificatesAndHostnamesValue.Choice.coder.parse(json: json))
                }
                if json.isString && [.string("on"), .string("off")].contains(json) { return .choice2(try Cloudflare.TlsCertificatesAndHostnamesValue.Choice2.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .choice(let value): try Cloudflare.TlsCertificatesAndHostnamesValue.Choice.coder.json(value)
                case .choice2(let value): try Cloudflare.TlsCertificatesAndHostnamesValue.Choice2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesValue {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _10
        case _11
        case _12
        case _13
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesValue {
    public enum Choice2: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transformations: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String

        public init(key: String, value: String) {
            self.key = key
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesKeylessTunnel: Hashable, Sendable, JSON.Coded {
        public var privateIp: String
        public var vnetId: String

        public init(privateIp: String, vnetId: String) {
            self.privateIp = privateIp
            self.vnetId = vnetId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesHostnameCertidInput: Hashable, Sendable, JSON.Coded {
        public var certId: String?
        public var enabled: Bool?
        public var hostname: String?

        public init(certId: String? = nil, enabled: Bool? = nil, hostname: String? = nil) {
            self.certId = certId
            self.enabled = enabled
            self.hostname = hostname
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesAlwaysUseHttps: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesAutomaticHttpsRewrites: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: Cloudflare.ZonesAutomaticHttpsRewrites.Value?

        public init(id: String? = nil, value: Cloudflare.ZonesAutomaticHttpsRewrites.Value? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare.ZonesAutomaticHttpsRewrites.Value {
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

extension Cloudflare.ZonesAutomaticHttpsRewrites {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesBrowserCacheTtl: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: Int64?

        public init(id: String? = nil, value: Int64? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesBrowserCheck: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: Cloudflare.ZonesBrowserCheck.Value?

        public init(id: String? = nil, value: Cloudflare.ZonesBrowserCheck.Value? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare.ZonesBrowserCheck.Value {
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

extension Cloudflare.ZonesBrowserCheck {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesBypassCacheOnCookie: Hashable, Sendable, JSON.Coded {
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
    public struct ZonesCacheByDeviceType: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: Cloudflare.ZonesCacheByDeviceType.Value?

        public init(id: String? = nil, value: Cloudflare.ZonesCacheByDeviceType.Value? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare.ZonesCacheByDeviceType.Value {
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

extension Cloudflare.ZonesCacheByDeviceType {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesCacheDeceptionArmor: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: Cloudflare.ZonesCacheDeceptionArmor.Value?

        public init(id: String? = nil, value: Cloudflare.ZonesCacheDeceptionArmor.Value? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare.ZonesCacheDeceptionArmor.Value {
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

extension Cloudflare.ZonesCacheDeceptionArmor {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesCacheKeyFields: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: Cloudflare.ZonesCacheKeyFields.Value?

        public init(id: String? = nil, value: Cloudflare.ZonesCacheKeyFields.Value? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare.ZonesCacheKeyFields.Value.QueryString.Exclude {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("*")].contains(json) { return .empty(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .empty(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.ZonesCacheKeyFields.Value.QueryString.Include {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("*")].contains(json) { return .empty(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .empty(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.ZonesCacheKeyFields.Value.QueryString {
    public enum Exclude: Hashable, Sendable, JSON.Coded {
        indirect case empty(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension Cloudflare.ZonesCacheKeyFields.Value.QueryString {
    public enum Include: Hashable, Sendable, JSON.Coded {
        indirect case empty(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension Cloudflare.ZonesCacheKeyFields.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cookie: Hashable, Sendable, JSON.Coded {
        public var checkPresence: [String]?
        public var include: [String]?

        public init(checkPresence: [String]? = nil, include: [String]? = nil) {
            self.checkPresence = checkPresence
            self.include = include
        }
    }
}

extension Cloudflare.ZonesCacheKeyFields.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Header: Hashable, Sendable, JSON.Coded {
        public var checkPresence: [String]?
        public var exclude: [String]?
        public var include: [String]?

        public init(checkPresence: [String]? = nil, exclude: [String]? = nil, include: [String]? = nil) {
            self.checkPresence = checkPresence
            self.exclude = exclude
            self.include = include
        }
    }
}

extension Cloudflare.ZonesCacheKeyFields.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public var resolved: Bool?

        public init(resolved: Bool? = nil) {
            self.resolved = resolved
        }
    }
}

extension Cloudflare.ZonesCacheKeyFields.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryString: Hashable, Sendable, JSON.Coded {
        public var exclude: Cloudflare.ZonesCacheKeyFields.Value.QueryString.Exclude?
        public var include: Cloudflare.ZonesCacheKeyFields.Value.QueryString.Include?

        public init(exclude: Cloudflare.ZonesCacheKeyFields.Value.QueryString.Exclude? = nil, include: Cloudflare.ZonesCacheKeyFields.Value.QueryString.Include? = nil) {
            self.exclude = exclude
            self.include = include
        }
    }
}

extension Cloudflare.ZonesCacheKeyFields.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var deviceType: Bool?
        public var geo: Bool?
        public var lang: Bool?

        public init(deviceType: Bool? = nil, geo: Bool? = nil, lang: Bool? = nil) {
            self.deviceType = deviceType
            self.geo = geo
            self.lang = lang
        }
    }
}

extension Cloudflare.ZonesCacheKeyFields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var cookie: Cloudflare.ZonesCacheKeyFields.Value.Cookie?
        public var header: Cloudflare.ZonesCacheKeyFields.Value.Header?
        public var host: Cloudflare.ZonesCacheKeyFields.Value.Host?
        public var queryString: Cloudflare.ZonesCacheKeyFields.Value.QueryString?
        public var user: Cloudflare.ZonesCacheKeyFields.Value.User?

        public init(
            cookie: Cloudflare.ZonesCacheKeyFields.Value.Cookie? = nil,
            header: Cloudflare.ZonesCacheKeyFields.Value.Header? = nil,
            host: Cloudflare.ZonesCacheKeyFields.Value.Host? = nil,
            queryString: Cloudflare.ZonesCacheKeyFields.Value.QueryString? = nil,
            user: Cloudflare.ZonesCacheKeyFields.Value.User? = nil
        ) {
            self.cookie = cookie
            self.header = header
            self.host = host
            self.queryString = queryString
            self.user = user
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesCacheLevel: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: Cloudflare.ZonesCacheLevel.Value?

        public init(id: String? = nil, value: Cloudflare.ZonesCacheLevel.Value? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare.ZonesCacheLevel.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bypass": .bypass
            case "basic": .basic
            case "simplified": .simplified
            case "aggressive": .aggressive
            case "cache_everything": .cacheEverything
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bypass: "bypass"
        case .basic: "basic"
        case .simplified: "simplified"
        case .aggressive: "aggressive"
        case .cacheEverything: "cache_everything"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesCacheLevel {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bypass
        case basic
        case simplified
        case aggressive
        case cacheEverything
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesCacheOnCookie: Hashable, Sendable, JSON.Coded {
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
    public struct ZonesCacheTtlByStatus: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: [String: Cloudflare.ZonesCacheTtlByStatus.Value]?

        public init(id: String? = nil, value: [String: Cloudflare.ZonesCacheTtlByStatus.Value]? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare.ZonesCacheTtlByStatus.Value.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "no-cache": .noCache
            case "no-store": .noStore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noCache: "no-cache"
        case .noStore: "no-store"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesCacheTtlByStatus.Value {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("no-cache"), .string("no-store")].contains(json) { return .choice(try Cloudflare.ZonesCacheTtlByStatus.Value.Choice.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Cloudflare.ZonesCacheTtlByStatus.Value.Choice.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.ZonesCacheTtlByStatus.Value {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noCache
        case noStore
        case other(String)
    }
}

extension Cloudflare.ZonesCacheTtlByStatus {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case choice(Cloudflare.ZonesCacheTtlByStatus.Value.Choice)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesDisableApps: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesDisablePerformance: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesDisableSecurity: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesDisableZaraz: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesEdgeCacheTtl: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: Int64?

        public init(id: String? = nil, value: Int64? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesEmailObfuscation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: Cloudflare.ZonesEmailObfuscation.Value?

        public init(id: String? = nil, value: Cloudflare.ZonesEmailObfuscation.Value? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare.ZonesEmailObfuscation.Value {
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

extension Cloudflare.ZonesEmailObfuscation {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesExplicitCacheControl: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: Cloudflare.ZonesExplicitCacheControl.Value?

        public init(id: String? = nil, value: Cloudflare.ZonesExplicitCacheControl.Value? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare.ZonesExplicitCacheControl.Value {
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

extension Cloudflare.ZonesExplicitCacheControl {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesForwardingUrl: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: Cloudflare.ZonesForwardingUrl.Value?

        public init(id: String? = nil, value: Cloudflare.ZonesForwardingUrl.Value? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare.ZonesForwardingUrl {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var statusCode: Int64?
        public var url: String?

        public init(statusCode: Int64? = nil, url: String? = nil) {
            self.statusCode = statusCode
            self.url = url
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesHostHeaderOverride: Hashable, Sendable, JSON.Coded {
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
    public struct ZonesIpGeolocation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: Cloudflare.ZonesIpGeolocation.Value?

        public init(id: String? = nil, value: Cloudflare.ZonesIpGeolocation.Value? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare.ZonesIpGeolocation.Value {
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

extension Cloudflare.ZonesIpGeolocation {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesMirage: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: Cloudflare.ZonesMirage.Value?

        public init(id: String? = nil, value: Cloudflare.ZonesMirage.Value? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare.ZonesMirage.Value {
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

extension Cloudflare.ZonesMirage {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesOpportunisticEncryption: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: Cloudflare.ZonesOpportunisticEncryption.Value?

        public init(id: String? = nil, value: Cloudflare.ZonesOpportunisticEncryption.Value? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare.ZonesOpportunisticEncryption.Value {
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

extension Cloudflare.ZonesOpportunisticEncryption {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesOriginErrorPagePassThru: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: Cloudflare.ZonesOriginErrorPagePassThru.Value?

        public init(id: String? = nil, value: Cloudflare.ZonesOriginErrorPagePassThru.Value? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension Cloudflare.ZonesOriginErrorPagePassThru.Value {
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

extension Cloudflare.ZonesOriginErrorPagePassThru {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}
