public import Cloudflare_Namespace
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesBrotli: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesBrotli.Id
        public var value: Cloudflare.ZonesBrotli.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesBrotli.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .brotli
        }

        private init(id: Cloudflare.ZonesBrotli.Id, value: Cloudflare.ZonesBrotli.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesBrotli.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesBrotli.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "on": .on
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .on: "on"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesBrotli {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case brotli
    }
}

extension Cloudflare.ZonesBrotli {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesBrowserCacheTtl2: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesBrowserCacheTtl2.Id
        public var value: Int64
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Int64, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .browserCacheTtl
        }

        private init(id: Cloudflare.ZonesBrowserCacheTtl2.Id, value: Int64, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesBrowserCacheTtl2.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesBrowserCacheTtl2 {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case browserCacheTtl = "browser_cache_ttl"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesBrowserCheck2: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesBrowserCheck2.Id
        public var value: Cloudflare.ZonesBrowserCheck2.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesBrowserCheck2.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .browserCheck
        }

        private init(id: Cloudflare.ZonesBrowserCheck2.Id, value: Cloudflare.ZonesBrowserCheck2.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesBrowserCheck2.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesBrowserCheck2.Value {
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

extension Cloudflare.ZonesBrowserCheck2 {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case browserCheck = "browser_check"
    }
}

extension Cloudflare.ZonesBrowserCheck2 {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesCacheLevel2: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesCacheLevel2.Id
        public var value: Cloudflare.ZonesCacheLevel2.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesCacheLevel2.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .cacheLevel
        }

        private init(id: Cloudflare.ZonesCacheLevel2.Id, value: Cloudflare.ZonesCacheLevel2.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesCacheLevel2.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesCacheLevel2.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aggressive": .aggressive
            case "basic": .basic
            case "simplified": .simplified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aggressive: "aggressive"
        case .basic: "basic"
        case .simplified: "simplified"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesCacheLevel2 {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cacheLevel = "cache_level"
    }
}

extension Cloudflare.ZonesCacheLevel2 {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aggressive
        case basic
        case simplified
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesChallengeTtl: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesChallengeTtl.Id
        public var value: Int64
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Int64, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .challengeTtl
        }

        private init(id: Cloudflare.ZonesChallengeTtl.Id, value: Int64, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesChallengeTtl.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesChallengeTtl {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case challengeTtl = "challenge_ttl"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesChinaNetworkEnabled: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesChinaNetworkEnabled.Id
        public var value: Cloudflare.ZonesChinaNetworkEnabled.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesChinaNetworkEnabled.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .chinaNetworkEnabled
        }

        private init(id: Cloudflare.ZonesChinaNetworkEnabled.Id, value: Cloudflare.ZonesChinaNetworkEnabled.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesChinaNetworkEnabled.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesChinaNetworkEnabled.Value {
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

extension Cloudflare.ZonesChinaNetworkEnabled {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chinaNetworkEnabled = "china_network_enabled"
    }
}

extension Cloudflare.ZonesChinaNetworkEnabled {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesContentConverter: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesContentConverter.Id
        public var value: Cloudflare.ZonesContentConverter.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesContentConverter.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .contentConverter
        }

        private init(id: Cloudflare.ZonesContentConverter.Id, value: Cloudflare.ZonesContentConverter.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesContentConverter.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesContentConverter.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "on": .on
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .on: "on"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesContentConverter {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case contentConverter = "content_converter"
    }
}

extension Cloudflare.ZonesContentConverter {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesCiphers: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesCiphers.Id
        public var value: [String]
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: [String], editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .ciphers
        }

        private init(id: Cloudflare.ZonesCiphers.Id, value: [String], editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesCiphers.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesCiphers {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ciphers
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesCnameFlattening: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesCnameFlattening.Id
        public var value: Cloudflare.ZonesCnameFlattening.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesCnameFlattening.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .cnameFlattening
        }

        private init(id: Cloudflare.ZonesCnameFlattening.Id, value: Cloudflare.ZonesCnameFlattening.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesCnameFlattening.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesCnameFlattening.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "flatten_at_root": .flattenAtRoot
            case "flatten_all": .flattenAll
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flattenAtRoot: "flatten_at_root"
        case .flattenAll: "flatten_all"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesCnameFlattening {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cnameFlattening = "cname_flattening"
    }
}

extension Cloudflare.ZonesCnameFlattening {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flattenAtRoot
        case flattenAll
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesDevelopmentMode: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesDevelopmentMode.Id
        public var value: Cloudflare.ZonesDevelopmentMode.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var timeRemaining: Int64?

        public init(value: Cloudflare.ZonesDevelopmentMode.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, timeRemaining: Int64? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.timeRemaining = timeRemaining
            self.id = .developmentMode
        }

        private init(
            id: Cloudflare.ZonesDevelopmentMode.Id,
            value: Cloudflare.ZonesDevelopmentMode.Value,
            editable: Bool?,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            timeRemaining: Int64?
        ) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.timeRemaining = timeRemaining
        }
    }
}

extension Cloudflare.ZonesDevelopmentMode.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesDevelopmentMode.Value {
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

extension Cloudflare.ZonesDevelopmentMode {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case developmentMode = "development_mode"
    }
}

extension Cloudflare.ZonesDevelopmentMode {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesEarlyHints: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesEarlyHints.Id
        public var value: Cloudflare.ZonesEarlyHints.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesEarlyHints.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .earlyHints
        }

        private init(id: Cloudflare.ZonesEarlyHints.Id, value: Cloudflare.ZonesEarlyHints.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesEarlyHints.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesEarlyHints.Value {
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

extension Cloudflare.ZonesEarlyHints {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case earlyHints = "early_hints"
    }
}

extension Cloudflare.ZonesEarlyHints {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesEdgeCacheTtl2: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesEdgeCacheTtl2.Id
        public var value: Int64
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Int64, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .edgeCacheTtl
        }

        private init(id: Cloudflare.ZonesEdgeCacheTtl2.Id, value: Int64, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesEdgeCacheTtl2.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesEdgeCacheTtl2 {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case edgeCacheTtl = "edge_cache_ttl"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesEmailObfuscation2: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesEmailObfuscation2.Id
        public var value: Cloudflare.ZonesEmailObfuscation2.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesEmailObfuscation2.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .emailObfuscation
        }

        private init(id: Cloudflare.ZonesEmailObfuscation2.Id, value: Cloudflare.ZonesEmailObfuscation2.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesEmailObfuscation2.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesEmailObfuscation2.Value {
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

extension Cloudflare.ZonesEmailObfuscation2 {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailObfuscation = "email_obfuscation"
    }
}

extension Cloudflare.ZonesEmailObfuscation2 {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesH2Prioritization: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesH2Prioritization.Id
        public var value: Cloudflare.ZonesH2Prioritization.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesH2Prioritization.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .h2Prioritization
        }

        private init(id: Cloudflare.ZonesH2Prioritization.Id, value: Cloudflare.ZonesH2Prioritization.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesH2Prioritization.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesH2Prioritization.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesH2Prioritization {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case h2Prioritization = "h2_prioritization"
    }
}

extension Cloudflare.ZonesH2Prioritization {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case custom
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesHotlinkProtection: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesHotlinkProtection.Id
        public var value: Cloudflare.ZonesHotlinkProtection.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesHotlinkProtection.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .hotlinkProtection
        }

        private init(id: Cloudflare.ZonesHotlinkProtection.Id, value: Cloudflare.ZonesHotlinkProtection.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesHotlinkProtection.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesHotlinkProtection.Value {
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

extension Cloudflare.ZonesHotlinkProtection {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hotlinkProtection = "hotlink_protection"
    }
}

extension Cloudflare.ZonesHotlinkProtection {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesHttp2: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesHttp2.Id
        public var value: Cloudflare.ZonesHttp2.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesHttp2.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .http2
        }

        private init(id: Cloudflare.ZonesHttp2.Id, value: Cloudflare.ZonesHttp2.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesHttp2.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesHttp2.Value {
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

extension Cloudflare.ZonesHttp2 {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case http2
    }
}

extension Cloudflare.ZonesHttp2 {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesHttp3: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesHttp3.Id
        public var value: Cloudflare.ZonesHttp3.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesHttp3.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .http3
        }

        private init(id: Cloudflare.ZonesHttp3.Id, value: Cloudflare.ZonesHttp3.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesHttp3.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesHttp3.Value {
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

extension Cloudflare.ZonesHttp3 {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case http3
    }
}

extension Cloudflare.ZonesHttp3 {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesIpGeolocation2: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesIpGeolocation2.Id
        public var value: Cloudflare.ZonesIpGeolocation2.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesIpGeolocation2.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .ipGeolocation
        }

        private init(id: Cloudflare.ZonesIpGeolocation2.Id, value: Cloudflare.ZonesIpGeolocation2.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesIpGeolocation2.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesIpGeolocation2.Value {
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

extension Cloudflare.ZonesIpGeolocation2 {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipGeolocation = "ip_geolocation"
    }
}

extension Cloudflare.ZonesIpGeolocation2 {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesIpv6: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesIpv6.Id
        public var value: Cloudflare.ZonesIpv6.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesIpv6.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .ipv6
        }

        private init(id: Cloudflare.ZonesIpv6.Id, value: Cloudflare.ZonesIpv6.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesIpv6.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesIpv6.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "on": .on
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .on: "on"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesIpv6 {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipv6
    }
}

extension Cloudflare.ZonesIpv6 {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesMaxUpload: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesMaxUpload.Id
        public var value: Int64
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Int64, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .maxUpload
        }

        private init(id: Cloudflare.ZonesMaxUpload.Id, value: Int64, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesMaxUpload.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesMaxUpload {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case maxUpload = "max_upload"
    }
}
