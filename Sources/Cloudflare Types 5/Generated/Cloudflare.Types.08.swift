public import Cloudflare_Namespace
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesMinTlsVersion: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesMinTlsVersion.Id
        public var value: Cloudflare.ZonesMinTlsVersion.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesMinTlsVersion.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .minTlsVersion
        }

        private init(id: Cloudflare.ZonesMinTlsVersion.Id, value: Cloudflare.ZonesMinTlsVersion.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesMinTlsVersion.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesMinTlsVersion.Value {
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

extension Cloudflare.ZonesMinTlsVersion {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case minTlsVersion = "min_tls_version"
    }
}

extension Cloudflare.ZonesMinTlsVersion {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _10
        case _11
        case _12
        case _13
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesMirage2: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesMirage2.Id
        public var value: Cloudflare.ZonesMirage2.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesMirage2.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .mirage
        }

        private init(id: Cloudflare.ZonesMirage2.Id, value: Cloudflare.ZonesMirage2.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesMirage2.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesMirage2.Value {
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

extension Cloudflare.ZonesMirage2 {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mirage
    }
}

extension Cloudflare.ZonesMirage2 {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesOpportunisticEncryption2: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesOpportunisticEncryption2.Id
        public var value: Cloudflare.ZonesOpportunisticEncryption2.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesOpportunisticEncryption2.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .opportunisticEncryption
        }

        private init(
            id: Cloudflare.ZonesOpportunisticEncryption2.Id,
            value: Cloudflare.ZonesOpportunisticEncryption2.Value,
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

extension Cloudflare.ZonesOpportunisticEncryption2.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesOpportunisticEncryption2.Value {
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

extension Cloudflare.ZonesOpportunisticEncryption2 {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case opportunisticEncryption = "opportunistic_encryption"
    }
}

extension Cloudflare.ZonesOpportunisticEncryption2 {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesOpportunisticOnion: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesOpportunisticOnion.Id
        public var value: Cloudflare.ZonesOpportunisticOnion.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesOpportunisticOnion.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .opportunisticOnion
        }

        private init(id: Cloudflare.ZonesOpportunisticOnion.Id, value: Cloudflare.ZonesOpportunisticOnion.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesOpportunisticOnion.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesOpportunisticOnion.Value {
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

extension Cloudflare.ZonesOpportunisticOnion {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case opportunisticOnion = "opportunistic_onion"
    }
}

extension Cloudflare.ZonesOpportunisticOnion {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesOrangeToOrange: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesOrangeToOrange.Id
        public var value: Cloudflare.ZonesOrangeToOrange.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesOrangeToOrange.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .orangeToOrange
        }

        private init(id: Cloudflare.ZonesOrangeToOrange.Id, value: Cloudflare.ZonesOrangeToOrange.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesOrangeToOrange.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesOrangeToOrange.Value {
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

extension Cloudflare.ZonesOrangeToOrange {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orangeToOrange = "orange_to_orange"
    }
}

extension Cloudflare.ZonesOrangeToOrange {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesOriginErrorPagePassThru2: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesOriginErrorPagePassThru2.Id
        public var value: Cloudflare.ZonesOriginErrorPagePassThru2.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesOriginErrorPagePassThru2.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .originErrorPagePassThru
        }

        private init(
            id: Cloudflare.ZonesOriginErrorPagePassThru2.Id,
            value: Cloudflare.ZonesOriginErrorPagePassThru2.Value,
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

extension Cloudflare.ZonesOriginErrorPagePassThru2.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesOriginErrorPagePassThru2.Value {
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

extension Cloudflare.ZonesOriginErrorPagePassThru2 {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case originErrorPagePassThru = "origin_error_page_pass_thru"
    }
}

extension Cloudflare.ZonesOriginErrorPagePassThru2 {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesCacheRulesOriginH2MaxStreams: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesCacheRulesOriginH2MaxStreams.Id
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: Int64?

        public init(modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, value: Int64? = nil) {
            self.modifiedOn = modifiedOn
            self.value = value
            self.id = .originH2MaxStreams
        }

        private init(id: Cloudflare.ZonesCacheRulesOriginH2MaxStreams.Id, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?, value: Int64?) {
            self.id = id
            self.modifiedOn = modifiedOn
            self.value = value
        }
    }
}

extension Cloudflare.ZonesCacheRulesOriginH2MaxStreams.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesCacheRulesOriginH2MaxStreams {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case originH2MaxStreams = "origin_h2_max_streams"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesCacheRulesOriginMaxHttpVersion: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesCacheRulesOriginMaxHttpVersion.Id
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: Cloudflare.ZonesCacheRulesOriginMaxHttpVersion.Value?

        public init(modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, value: Cloudflare.ZonesCacheRulesOriginMaxHttpVersion.Value? = nil) {
            self.modifiedOn = modifiedOn
            self.value = value
            self.id = .originMaxHttpVersion
        }

        private init(id: Cloudflare.ZonesCacheRulesOriginMaxHttpVersion.Id, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?, value: Cloudflare.ZonesCacheRulesOriginMaxHttpVersion.Value?) {
            self.id = id
            self.modifiedOn = modifiedOn
            self.value = value
        }
    }
}

extension Cloudflare.ZonesCacheRulesOriginMaxHttpVersion.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesCacheRulesOriginMaxHttpVersion.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "2": ._2
            case "1": ._1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._2: "2"
        case ._1: "1"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesCacheRulesOriginMaxHttpVersion {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case originMaxHttpVersion = "origin_max_http_version"
    }
}

extension Cloudflare.ZonesCacheRulesOriginMaxHttpVersion {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _2
        case _1
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesPolish2: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesPolish2.Id
        public var value: Cloudflare.ZonesPolish2.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesPolish2.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .polish
        }

        private init(id: Cloudflare.ZonesPolish2.Id, value: Cloudflare.ZonesPolish2.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesPolish2.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesPolish2.Value {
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

extension Cloudflare.ZonesPolish2 {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case polish
    }
}

extension Cloudflare.ZonesPolish2 {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case lossless
        case lossy
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesPrefetchPreload: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesPrefetchPreload.Id
        public var value: Cloudflare.ZonesPrefetchPreload.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesPrefetchPreload.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .prefetchPreload
        }

        private init(id: Cloudflare.ZonesPrefetchPreload.Id, value: Cloudflare.ZonesPrefetchPreload.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesPrefetchPreload.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesPrefetchPreload.Value {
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

extension Cloudflare.ZonesPrefetchPreload {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case prefetchPreload = "prefetch_preload"
    }
}

extension Cloudflare.ZonesPrefetchPreload {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesPreRender: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesPreRender.Id
        public var value: Cloudflare.ZonesPreRender.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesPreRender.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .preRender
        }

        private init(id: Cloudflare.ZonesPreRender.Id, value: Cloudflare.ZonesPreRender.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesPreRender.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesPreRender.Value {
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

extension Cloudflare.ZonesPreRender {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case preRender = "pre_render"
    }
}

extension Cloudflare.ZonesPreRender {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesPrivacyPass: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesPrivacyPass.Id
        public var value: Cloudflare.ZonesPrivacyPass.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesPrivacyPass.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .privacyPass
        }

        private init(id: Cloudflare.ZonesPrivacyPass.Id, value: Cloudflare.ZonesPrivacyPass.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesPrivacyPass.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesPrivacyPass.Value {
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

extension Cloudflare.ZonesPrivacyPass {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case privacyPass = "privacy_pass"
    }
}

extension Cloudflare.ZonesPrivacyPass {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesProxyReadTimeout: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesProxyReadTimeout.Id
        public var value: Int64
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Int64, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .proxyReadTimeout
        }

        private init(id: Cloudflare.ZonesProxyReadTimeout.Id, value: Int64, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesProxyReadTimeout.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesProxyReadTimeout {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case proxyReadTimeout = "proxy_read_timeout"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesPseudoIpv4: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesPseudoIpv4.Id
        public var value: Cloudflare.ZonesPseudoIpv4.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesPseudoIpv4.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .pseudoIpv4
        }

        private init(id: Cloudflare.ZonesPseudoIpv4.Id, value: Cloudflare.ZonesPseudoIpv4.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesPseudoIpv4.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesPseudoIpv4.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "add_header": .addHeader
            case "overwrite_header": .overwriteHeader
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .addHeader: "add_header"
        case .overwriteHeader: "overwrite_header"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesPseudoIpv4 {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pseudoIpv4 = "pseudo_ipv4"
    }
}

extension Cloudflare.ZonesPseudoIpv4 {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case addHeader
        case overwriteHeader
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesRedirectsForAiTraining: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesRedirectsForAiTraining.Id
        public var value: Cloudflare.ZonesRedirectsForAiTraining.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesRedirectsForAiTraining.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .redirectsForAiTraining
        }

        private init(id: Cloudflare.ZonesRedirectsForAiTraining.Id, value: Cloudflare.ZonesRedirectsForAiTraining.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesRedirectsForAiTraining.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesRedirectsForAiTraining.Value {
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

extension Cloudflare.ZonesRedirectsForAiTraining {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redirectsForAiTraining = "redirects_for_ai_training"
    }
}

extension Cloudflare.ZonesRedirectsForAiTraining {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesReplaceInsecureJs: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesReplaceInsecureJs.Id
        public var value: Cloudflare.ZonesReplaceInsecureJs.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesReplaceInsecureJs.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .replaceInsecureJs
        }

        private init(id: Cloudflare.ZonesReplaceInsecureJs.Id, value: Cloudflare.ZonesReplaceInsecureJs.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesReplaceInsecureJs.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesReplaceInsecureJs.Value {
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

extension Cloudflare.ZonesReplaceInsecureJs {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replaceInsecureJs = "replace_insecure_js"
    }
}

extension Cloudflare.ZonesReplaceInsecureJs {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesResponseBuffering2: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesResponseBuffering2.Id
        public var value: Cloudflare.ZonesResponseBuffering2.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesResponseBuffering2.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .responseBuffering
        }

        private init(id: Cloudflare.ZonesResponseBuffering2.Id, value: Cloudflare.ZonesResponseBuffering2.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesResponseBuffering2.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesResponseBuffering2.Value {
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

extension Cloudflare.ZonesResponseBuffering2 {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseBuffering = "response_buffering"
    }
}

extension Cloudflare.ZonesResponseBuffering2 {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesRocketLoader2: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesRocketLoader2.Id
        public var value: Cloudflare.ZonesRocketLoader2.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesRocketLoader2.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .rocketLoader
        }

        private init(id: Cloudflare.ZonesRocketLoader2.Id, value: Cloudflare.ZonesRocketLoader2.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesRocketLoader2.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesRocketLoader2.Value {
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

extension Cloudflare.ZonesRocketLoader2 {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rocketLoader = "rocket_loader"
    }
}

extension Cloudflare.ZonesRocketLoader2 {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesSearchForAgents: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesSearchForAgents.Id
        public var value: Cloudflare.ZonesSearchForAgents.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesSearchForAgents.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .searchForAgents
        }

        private init(id: Cloudflare.ZonesSearchForAgents.Id, value: Cloudflare.ZonesSearchForAgents.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesSearchForAgents.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesSearchForAgents.Value {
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

extension Cloudflare.ZonesSearchForAgents {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case searchForAgents = "search_for_agents"
    }
}

extension Cloudflare.ZonesSearchForAgents {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}
