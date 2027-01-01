public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesSecurityLevel2: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesSecurityLevel2.Id
        public var value: Cloudflare.ZonesSecurityLevel2.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesSecurityLevel2.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .securityLevel
        }

        private init(id: Cloudflare.ZonesSecurityLevel2.Id, value: Cloudflare.ZonesSecurityLevel2.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesSecurityLevel2.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesSecurityLevel2.Value {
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

extension Cloudflare.ZonesSecurityLevel2 {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case securityLevel = "security_level"
    }
}

extension Cloudflare.ZonesSecurityLevel2 {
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
    public struct ZonesServerSideExclude: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesServerSideExclude.Id
        public var value: Cloudflare.ZonesServerSideExclude.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesServerSideExclude.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .serverSideExclude
        }

        private init(id: Cloudflare.ZonesServerSideExclude.Id, value: Cloudflare.ZonesServerSideExclude.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesServerSideExclude.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesServerSideExclude.Value {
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

extension Cloudflare.ZonesServerSideExclude {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serverSideExclude = "server_side_exclude"
    }
}

extension Cloudflare.ZonesServerSideExclude {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesSha1Support: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesSha1Support.Id
        public var value: Cloudflare.ZonesSha1Support.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesSha1Support.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .sha1Support
        }

        private init(id: Cloudflare.ZonesSha1Support.Id, value: Cloudflare.ZonesSha1Support.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesSha1Support.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesSha1Support.Value {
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

extension Cloudflare.ZonesSha1Support {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sha1Support = "sha1_support"
    }
}

extension Cloudflare.ZonesSha1Support {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesSortQueryStringForCache2: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesSortQueryStringForCache2.Id
        public var value: Cloudflare.ZonesSortQueryStringForCache2.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesSortQueryStringForCache2.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .sortQueryStringForCache
        }

        private init(
            id: Cloudflare.ZonesSortQueryStringForCache2.Id,
            value: Cloudflare.ZonesSortQueryStringForCache2.Value,
            editable: Bool?,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesSortQueryStringForCache2.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesSortQueryStringForCache2.Value {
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

extension Cloudflare.ZonesSortQueryStringForCache2 {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sortQueryStringForCache = "sort_query_string_for_cache"
    }
}

extension Cloudflare.ZonesSortQueryStringForCache2 {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesSsl2: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesSsl2.Id
        public var value: Cloudflare.ZonesSsl2.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesSsl2.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .ssl
        }

        private init(id: Cloudflare.ZonesSsl2.Id, value: Cloudflare.ZonesSsl2.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesSsl2.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesSsl2.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "flexible": .flexible
            case "full": .full
            case "strict": .strict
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
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesSsl2 {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssl
    }
}

extension Cloudflare.ZonesSsl2 {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case flexible
        case full
        case strict
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesSslRecommender: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var id: String?

        public init(enabled: Bool? = nil, id: String? = nil) {
            self.enabled = enabled
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesTls12Only: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesTls12Only.Id
        public var value: Cloudflare.ZonesTls12Only.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesTls12Only.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .tls12Only
        }

        private init(id: Cloudflare.ZonesTls12Only.Id, value: Cloudflare.ZonesTls12Only.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesTls12Only.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesTls12Only.Value {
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

extension Cloudflare.ZonesTls12Only {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tls12Only = "tls_1_2_only"
    }
}

extension Cloudflare.ZonesTls12Only {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesTls13: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesTls13.Id
        public var value: Cloudflare.ZonesTls13.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesTls13.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .tls13
        }

        private init(id: Cloudflare.ZonesTls13.Id, value: Cloudflare.ZonesTls13.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesTls13.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesTls13.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            case "zrt": .zrt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .zrt: "zrt"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesTls13 {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tls13 = "tls_1_3"
    }
}

extension Cloudflare.ZonesTls13 {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case zrt
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesTlsClientAuth: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesTlsClientAuth.Id
        public var value: Cloudflare.ZonesTlsClientAuth.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesTlsClientAuth.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .tlsClientAuth
        }

        private init(id: Cloudflare.ZonesTlsClientAuth.Id, value: Cloudflare.ZonesTlsClientAuth.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesTlsClientAuth.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesTlsClientAuth.Value {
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

extension Cloudflare.ZonesTlsClientAuth {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tlsClientAuth = "tls_client_auth"
    }
}

extension Cloudflare.ZonesTlsClientAuth {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesTrueClientIpHeader2: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesTrueClientIpHeader2.Id
        public var value: Cloudflare.ZonesTrueClientIpHeader2.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesTrueClientIpHeader2.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .trueClientIpHeader
        }

        private init(id: Cloudflare.ZonesTrueClientIpHeader2.Id, value: Cloudflare.ZonesTrueClientIpHeader2.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesTrueClientIpHeader2.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesTrueClientIpHeader2.Value {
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

extension Cloudflare.ZonesTrueClientIpHeader2 {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case trueClientIpHeader = "true_client_ip_header"
    }
}

extension Cloudflare.ZonesTrueClientIpHeader2 {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesWaf2: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesWaf2.Id
        public var value: Cloudflare.ZonesWaf2.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesWaf2.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .waf
        }

        private init(id: Cloudflare.ZonesWaf2.Id, value: Cloudflare.ZonesWaf2.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesWaf2.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesWaf2.Value {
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

extension Cloudflare.ZonesWaf2 {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case waf
    }
}

extension Cloudflare.ZonesWaf2 {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesWebmcpEnabled: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesWebmcpEnabled.Id
        public var value: Cloudflare.ZonesWebmcpEnabled.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesWebmcpEnabled.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .webmcpEnabled
        }

        private init(id: Cloudflare.ZonesWebmcpEnabled.Id, value: Cloudflare.ZonesWebmcpEnabled.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesWebmcpEnabled.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesWebmcpEnabled.Value {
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

extension Cloudflare.ZonesWebmcpEnabled {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webmcpEnabled = "webmcp_enabled"
    }
}

extension Cloudflare.ZonesWebmcpEnabled {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesWebmcpMcpUrl: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesWebmcpMcpUrl.Id
        public var value: String
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: String, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .webmcpMcpUrl
        }

        private init(id: Cloudflare.ZonesWebmcpMcpUrl.Id, value: String, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesWebmcpMcpUrl.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesWebmcpMcpUrl {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webmcpMcpUrl = "webmcp_mcp_url"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesWebmcpPacks: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesWebmcpPacks.Id
        public var value: String
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: String, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .webmcpPacks
        }

        private init(id: Cloudflare.ZonesWebmcpPacks.Id, value: String, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesWebmcpPacks.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesWebmcpPacks {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webmcpPacks = "webmcp_packs"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesWebp: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesWebp.Id
        public var value: Cloudflare.ZonesWebp.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesWebp.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .webp
        }

        private init(id: Cloudflare.ZonesWebp.Id, value: Cloudflare.ZonesWebp.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesWebp.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesWebp.Value {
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

extension Cloudflare.ZonesWebp {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webp
    }
}

extension Cloudflare.ZonesWebp {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesAvif: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesAvif.Id
        public var value: Cloudflare.ZonesAvif.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesAvif.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .avif
        }

        private init(id: Cloudflare.ZonesAvif.Id, value: Cloudflare.ZonesAvif.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesAvif.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesAvif.Value {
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

extension Cloudflare.ZonesAvif {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case avif
    }
}

extension Cloudflare.ZonesAvif {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesWebsockets: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesWebsockets.Id
        public var value: Cloudflare.ZonesWebsockets.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesWebsockets.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .websockets
        }

        private init(id: Cloudflare.ZonesWebsockets.Id, value: Cloudflare.ZonesWebsockets.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesWebsockets.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesWebsockets.Value {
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

extension Cloudflare.ZonesWebsockets {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case websockets
    }
}

extension Cloudflare.ZonesWebsockets {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UrlNormalizationUrlNormalization: Hashable, Sendable, JSON.Coded {
        public var scope: Cloudflare.UrlNormalizationUrlNormalization.Scope
        public var type: Cloudflare.UrlNormalizationUrlNormalization.TypeValue

        public init(scope: Cloudflare.UrlNormalizationUrlNormalization.Scope, type: Cloudflare.UrlNormalizationUrlNormalization.TypeValue) {
            self.scope = scope
            self.type = type
        }
    }
}

extension Cloudflare.UrlNormalizationUrlNormalization.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "incoming": .incoming
            case "both": .both
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .incoming: "incoming"
        case .both: "both"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Cloudflare.UrlNormalizationUrlNormalization.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cloudflare": .cloudflare
            case "rfc3986": .rfc3986
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cloudflare: "cloudflare"
        case .rfc3986: "rfc3986"
        case .other(let value): value
        }
    }
}

extension Cloudflare.UrlNormalizationUrlNormalization {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case incoming
        case both
        case none
        case other(String)
    }
}

extension Cloudflare.UrlNormalizationUrlNormalization {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cloudflare
        case rfc3986
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitingroomCreateRule: Hashable, Sendable, JSON.Coded {
        public let action: Cloudflare.WaitingroomCreateRule.Action
        public var expression: String
        public var description: String?
        public var enabled: Bool?

        public init(expression: String, description: String? = nil, enabled: Bool? = nil) {
            self.expression = expression
            self.description = description
            self.enabled = enabled
            self.action = .bypassWaitingRoom
        }

        private init(action: Cloudflare.WaitingroomCreateRule.Action, expression: String, description: String?, enabled: Bool?) {
            self.action = action
            self.expression = expression
            self.description = description
            self.enabled = enabled
        }
    }
}

extension Cloudflare.WaitingroomCreateRule.Action {
    public var description: String { rawValue }
}

extension Cloudflare.WaitingroomCreateRule {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bypassWaitingRoom = "bypass_waiting_room"
    }
}

extension Cloudflare {
    public enum WaitingroomRulePosition: Hashable, Sendable, JSON.Coded {
        indirect case index(Cloudflare.WaitingroomRulePosition.Index)
        indirect case before(Cloudflare.WaitingroomRulePosition.Before)
        indirect case after(Cloudflare.WaitingroomRulePosition.After)
        case other(JSON)
    }
}

extension Cloudflare.WaitingroomRulePosition {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .index(try Cloudflare.WaitingroomRulePosition.Index.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .before(try Cloudflare.WaitingroomRulePosition.Before.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .after(try Cloudflare.WaitingroomRulePosition.After.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .index(let value): try Cloudflare.WaitingroomRulePosition.Index.coder.json(value)
                case .before(let value): try Cloudflare.WaitingroomRulePosition.Before.coder.json(value)
                case .after(let value): try Cloudflare.WaitingroomRulePosition.After.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.WaitingroomRulePosition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Index: Hashable, Sendable, JSON.Coded {
        public var index: Int64?

        public init(index: Int64? = nil) {
            self.index = index
        }
    }
}

extension Cloudflare.WaitingroomRulePosition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Before: Hashable, Sendable, JSON.Coded {
        public var before: String?

        public init(before: String? = nil) {
            self.before = before
        }
    }
}

extension Cloudflare.WaitingroomRulePosition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct After: Hashable, Sendable, JSON.Coded {
        public var after: String?

        public init(after: String? = nil) {
            self.after = after
        }
    }
}
