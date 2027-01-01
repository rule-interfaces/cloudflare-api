public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_5
public import JSON

extension Cloudflare {
    public enum ZonesSettingValue: Hashable, Sendable, JSON.Coded {
        indirect case zones0RttValue(Cloudflare.ZonesSettingValue.Zones0RttValue)
        indirect case zonesAdvancedDdosValue(Cloudflare.ZonesSettingValue.ZonesAdvancedDdosValue)
        indirect case zonesCacheRulesAegisValue(Cloudflare.ZonesCacheRulesAegisValue)
        indirect case zonesAlwaysOnlineValue(Cloudflare.ZonesSettingValue.ZonesAlwaysOnlineValue)
        indirect case zonesAlwaysUseHttpsValue(Cloudflare.ZonesSettingValue.ZonesAlwaysUseHttpsValue)
        indirect case zonesAutomaticHttpsRewritesValue(Cloudflare.ZonesSettingValue.ZonesAutomaticHttpsRewritesValue)
        indirect case zonesBrotliValue(Cloudflare.ZonesSettingValue.ZonesBrotliValue)
        indirect case zonesBrowserCacheTtlValue(Int64)
        indirect case zonesBrowserCheckValue(Cloudflare.ZonesSettingValue.ZonesBrowserCheckValue)
        indirect case zonesCacheLevelValue(Cloudflare.ZonesSettingValue.ZonesCacheLevelValue)
        indirect case zonesChallengeTtlValue(Int64)
        indirect case zonesChinaNetworkEnabledValue(Cloudflare.ZonesSettingValue.ZonesChinaNetworkEnabledValue)
        indirect case zonesContentConverterValue(Cloudflare.ZonesSettingValue.ZonesContentConverterValue)
        indirect case list([String])
        indirect case zonesCnameFlatteningValue(Cloudflare.ZonesSettingValue.ZonesCnameFlatteningValue)
        indirect case zonesDevelopmentModeValue(Cloudflare.ZonesSettingValue.ZonesDevelopmentModeValue)
        indirect case zonesEarlyHintsValue(Cloudflare.ZonesSettingValue.ZonesEarlyHintsValue)
        indirect case zonesEdgeCacheTtlValue(Int64)
        indirect case zonesEmailObfuscationValue(Cloudflare.ZonesSettingValue.ZonesEmailObfuscationValue)
        indirect case zonesH2PrioritizationValue(Cloudflare.ZonesSettingValue.ZonesH2PrioritizationValue)
        indirect case zonesHotlinkProtectionValue(Cloudflare.ZonesSettingValue.ZonesHotlinkProtectionValue)
        indirect case zonesHttp2Value(Cloudflare.ZonesSettingValue.ZonesHttp2Value)
        indirect case zonesHttp3Value(Cloudflare.ZonesSettingValue.ZonesHttp3Value)
        indirect case zonesImageResizingValue(Cloudflare.ZonesSettingValue.ZonesImageResizingValue)
        indirect case zonesIpGeolocationValue(Cloudflare.ZonesSettingValue.ZonesIpGeolocationValue)
        indirect case zonesIpv6Value(Cloudflare.ZonesSettingValue.ZonesIpv6Value)
        indirect case zonesMaxUploadValue(Int64)
        indirect case zonesMinTlsVersionValue(Cloudflare.ZonesSettingValue.ZonesMinTlsVersionValue)
        indirect case zonesMirageValue(Cloudflare.ZonesSettingValue.ZonesMirageValue)
        indirect case zonesNelValue(Cloudflare.ZonesNelValue)
        indirect case zonesOpportunisticEncryptionValue(Cloudflare.ZonesSettingValue.ZonesOpportunisticEncryptionValue)
        indirect case zonesOpportunisticOnionValue(Cloudflare.ZonesSettingValue.ZonesOpportunisticOnionValue)
        indirect case zonesOrangeToOrangeValue(Cloudflare.ZonesSettingValue.ZonesOrangeToOrangeValue)
        indirect case zonesOriginErrorPagePassThruValue(Cloudflare.ZonesSettingValue.ZonesOriginErrorPagePassThruValue)
        indirect case zonesCacheRulesOriginH2MaxStreamsValue(Int64)
        indirect case zonesCacheRulesOriginMaxHttpVersionValue(Cloudflare.ZonesSettingValue.ZonesCacheRulesOriginMaxHttpVersionValue)
        indirect case zonesPolishValue(Cloudflare.ZonesSettingValue.ZonesPolishValue)
        indirect case zonesPrefetchPreloadValue(Cloudflare.ZonesSettingValue.ZonesPrefetchPreloadValue)
        indirect case zonesPreRenderValue(Cloudflare.ZonesSettingValue.ZonesPreRenderValue)
        indirect case zonesPrivacyPassValue(Cloudflare.ZonesSettingValue.ZonesPrivacyPassValue)
        indirect case zonesProxyReadTimeoutValue(Int64)
        indirect case zonesPseudoIpv4Value(Cloudflare.ZonesSettingValue.ZonesPseudoIpv4Value)
        indirect case zonesRedirectsForAiTrainingValue(Cloudflare.ZonesSettingValue.ZonesRedirectsForAiTrainingValue)
        indirect case zonesReplaceInsecureJsValue(Cloudflare.ZonesSettingValue.ZonesReplaceInsecureJsValue)
        indirect case zonesResponseBufferingValue(Cloudflare.ZonesSettingValue.ZonesResponseBufferingValue)
        indirect case zonesRocketLoaderValue(Cloudflare.ZonesSettingValue.ZonesRocketLoaderValue)
        indirect case zonesAutomaticPlatformOptimization(Cloudflare.ZonesAutomaticPlatformOptimization)
        indirect case zonesSearchForAgentsValue(Cloudflare.ZonesSettingValue.ZonesSearchForAgentsValue)
        indirect case zonesSecurityHeaderValue(Cloudflare.ZonesSecurityHeaderValue)
        indirect case zonesSecurityLevelValue(Cloudflare.ZonesSettingValue.ZonesSecurityLevelValue)
        indirect case zonesServerSideExcludeValue(Cloudflare.ZonesSettingValue.ZonesServerSideExcludeValue)
        indirect case zonesSha1SupportValue(Cloudflare.ZonesSettingValue.ZonesSha1SupportValue)
        indirect case zonesSortQueryStringForCacheValue(Cloudflare.ZonesSettingValue.ZonesSortQueryStringForCacheValue)
        indirect case zonesSslValue(Cloudflare.ZonesSettingValue.ZonesSslValue)
        indirect case zonesTls12OnlyValue(Cloudflare.ZonesSettingValue.ZonesTls12OnlyValue)
        indirect case zonesTls13Value(Cloudflare.ZonesSettingValue.ZonesTls13Value)
        indirect case zonesTlsClientAuthValue(Cloudflare.ZonesSettingValue.ZonesTlsClientAuthValue)
        indirect case zonesTrueClientIpHeaderValue(Cloudflare.ZonesSettingValue.ZonesTrueClientIpHeaderValue)
        indirect case zonesWafValue(Cloudflare.ZonesSettingValue.ZonesWafValue)
        indirect case zonesWebmcpEnabledValue(Cloudflare.ZonesSettingValue.ZonesWebmcpEnabledValue)
        indirect case zonesWebmcpMcpUrlValue(String)
        indirect case zonesWebmcpPacksValue(String)
        indirect case zonesWebpValue(Cloudflare.ZonesSettingValue.ZonesWebpValue)
        indirect case zonesAvifValue(Cloudflare.ZonesSettingValue.ZonesAvifValue)
        indirect case zonesWebsocketsValue(Cloudflare.ZonesSettingValue.ZonesWebsocketsValue)
        case other(JSON)
    }
}

extension Cloudflare.ZonesSettingValue.Zones0RttValue {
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

extension Cloudflare.ZonesSettingValue.ZonesAdvancedDdosValue {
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

extension Cloudflare.ZonesSettingValue.ZonesAlwaysOnlineValue {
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

extension Cloudflare.ZonesSettingValue.ZonesAlwaysUseHttpsValue {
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

extension Cloudflare.ZonesSettingValue.ZonesAutomaticHttpsRewritesValue {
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

extension Cloudflare.ZonesSettingValue.ZonesBrotliValue {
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

extension Cloudflare.ZonesSettingValue.ZonesBrowserCheckValue {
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

extension Cloudflare.ZonesSettingValue.ZonesCacheLevelValue {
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

extension Cloudflare.ZonesSettingValue.ZonesChinaNetworkEnabledValue {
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

extension Cloudflare.ZonesSettingValue.ZonesContentConverterValue {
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

extension Cloudflare.ZonesSettingValue.ZonesCnameFlatteningValue {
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

extension Cloudflare.ZonesSettingValue.ZonesDevelopmentModeValue {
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

extension Cloudflare.ZonesSettingValue.ZonesEarlyHintsValue {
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

extension Cloudflare.ZonesSettingValue.ZonesEmailObfuscationValue {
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

extension Cloudflare.ZonesSettingValue.ZonesH2PrioritizationValue {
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

extension Cloudflare.ZonesSettingValue.ZonesHotlinkProtectionValue {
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

extension Cloudflare.ZonesSettingValue.ZonesHttp2Value {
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

extension Cloudflare.ZonesSettingValue.ZonesHttp3Value {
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

extension Cloudflare.ZonesSettingValue.ZonesImageResizingValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            case "open": .open
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .open: "open"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesSettingValue.ZonesIpGeolocationValue {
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

extension Cloudflare.ZonesSettingValue.ZonesIpv6Value {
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

extension Cloudflare.ZonesSettingValue.ZonesMinTlsVersionValue {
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

extension Cloudflare.ZonesSettingValue.ZonesMirageValue {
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

extension Cloudflare.ZonesSettingValue.ZonesOpportunisticEncryptionValue {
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

extension Cloudflare.ZonesSettingValue.ZonesOpportunisticOnionValue {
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

extension Cloudflare.ZonesSettingValue.ZonesOrangeToOrangeValue {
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

extension Cloudflare.ZonesSettingValue.ZonesOriginErrorPagePassThruValue {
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

extension Cloudflare.ZonesSettingValue.ZonesCacheRulesOriginMaxHttpVersionValue {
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

extension Cloudflare.ZonesSettingValue.ZonesPolishValue {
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

extension Cloudflare.ZonesSettingValue.ZonesPrefetchPreloadValue {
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

extension Cloudflare.ZonesSettingValue.ZonesPreRenderValue {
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

extension Cloudflare.ZonesSettingValue.ZonesPrivacyPassValue {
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

extension Cloudflare.ZonesSettingValue.ZonesPseudoIpv4Value {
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

extension Cloudflare.ZonesSettingValue.ZonesRedirectsForAiTrainingValue {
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

extension Cloudflare.ZonesSettingValue.ZonesReplaceInsecureJsValue {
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

extension Cloudflare.ZonesSettingValue.ZonesResponseBufferingValue {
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

extension Cloudflare.ZonesSettingValue.ZonesRocketLoaderValue {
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

extension Cloudflare.ZonesSettingValue.ZonesSearchForAgentsValue {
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

extension Cloudflare.ZonesSettingValue.ZonesSecurityLevelValue {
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

extension Cloudflare.ZonesSettingValue.ZonesServerSideExcludeValue {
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

extension Cloudflare.ZonesSettingValue.ZonesSha1SupportValue {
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

extension Cloudflare.ZonesSettingValue.ZonesSortQueryStringForCacheValue {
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

extension Cloudflare.ZonesSettingValue.ZonesSslValue {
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

extension Cloudflare.ZonesSettingValue.ZonesTls12OnlyValue {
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

extension Cloudflare.ZonesSettingValue.ZonesTls13Value {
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

extension Cloudflare.ZonesSettingValue.ZonesTlsClientAuthValue {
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

extension Cloudflare.ZonesSettingValue.ZonesTrueClientIpHeaderValue {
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

extension Cloudflare.ZonesSettingValue.ZonesWafValue {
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

extension Cloudflare.ZonesSettingValue.ZonesWebmcpEnabledValue {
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

extension Cloudflare.ZonesSettingValue.ZonesWebpValue {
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

extension Cloudflare.ZonesSettingValue.ZonesAvifValue {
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

extension Cloudflare.ZonesSettingValue.ZonesWebsocketsValue {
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

extension Cloudflare.ZonesSettingValue {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["enabled", "cf", "wordpress", "wp_plugin", "hostnames", "cache_by_device_type"]) {
                    return .zonesAutomaticPlatformOptimization(try Cloudflare.ZonesAutomaticPlatformOptimization.coder.parse(json: json))
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zones0RttValue(try Cloudflare.ZonesSettingValue.Zones0RttValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesAdvancedDdosValue(try Cloudflare.ZonesSettingValue.ZonesAdvancedDdosValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesAlwaysOnlineValue(try Cloudflare.ZonesSettingValue.ZonesAlwaysOnlineValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesAlwaysUseHttpsValue(try Cloudflare.ZonesSettingValue.ZonesAlwaysUseHttpsValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesAutomaticHttpsRewritesValue(try Cloudflare.ZonesSettingValue.ZonesAutomaticHttpsRewritesValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("off"), .string("on")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesBrotliValue(try Cloudflare.ZonesSettingValue.ZonesBrotliValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesBrowserCheckValue(try Cloudflare.ZonesSettingValue.ZonesBrowserCheckValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("aggressive"), .string("basic"), .string("simplified")].contains(json) {
                    return .zonesCacheLevelValue(try Cloudflare.ZonesSettingValue.ZonesCacheLevelValue.coder.parse(json: json))
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesChinaNetworkEnabledValue(try Cloudflare.ZonesSettingValue.ZonesChinaNetworkEnabledValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("off"), .string("on")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesContentConverterValue(try Cloudflare.ZonesSettingValue.ZonesContentConverterValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("flatten_at_root"), .string("flatten_all")].contains(json) {
                    return .zonesCnameFlatteningValue(try Cloudflare.ZonesSettingValue.ZonesCnameFlatteningValue.coder.parse(json: json))
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesDevelopmentModeValue(try Cloudflare.ZonesSettingValue.ZonesDevelopmentModeValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesEarlyHintsValue(try Cloudflare.ZonesSettingValue.ZonesEarlyHintsValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesEmailObfuscationValue(try Cloudflare.ZonesSettingValue.ZonesEmailObfuscationValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("on"), .string("off"), .string("custom")].contains(json) {
                    return .zonesH2PrioritizationValue(try Cloudflare.ZonesSettingValue.ZonesH2PrioritizationValue.coder.parse(json: json))
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesHotlinkProtectionValue(try Cloudflare.ZonesSettingValue.ZonesHotlinkProtectionValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesHttp2Value(try Cloudflare.ZonesSettingValue.ZonesHttp2Value.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesHttp3Value(try Cloudflare.ZonesSettingValue.ZonesHttp3Value.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("on"), .string("off"), .string("open")].contains(json) {
                    return .zonesImageResizingValue(try Cloudflare.ZonesSettingValue.ZonesImageResizingValue.coder.parse(json: json))
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesIpGeolocationValue(try Cloudflare.ZonesSettingValue.ZonesIpGeolocationValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("off"), .string("on")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesIpv6Value(try Cloudflare.ZonesSettingValue.ZonesIpv6Value.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("1.0"), .string("1.1"), .string("1.2"), .string("1.3")].contains(json) {
                    return .zonesMinTlsVersionValue(try Cloudflare.ZonesSettingValue.ZonesMinTlsVersionValue.coder.parse(json: json))
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesMirageValue(try Cloudflare.ZonesSettingValue.ZonesMirageValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesOpportunisticEncryptionValue(try Cloudflare.ZonesSettingValue.ZonesOpportunisticEncryptionValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesOpportunisticOnionValue(try Cloudflare.ZonesSettingValue.ZonesOpportunisticOnionValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesOrangeToOrangeValue(try Cloudflare.ZonesSettingValue.ZonesOrangeToOrangeValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesOriginErrorPagePassThruValue(try Cloudflare.ZonesSettingValue.ZonesOriginErrorPagePassThruValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("2"), .string("1")].contains(json) {
                    return .zonesCacheRulesOriginMaxHttpVersionValue(try Cloudflare.ZonesSettingValue.ZonesCacheRulesOriginMaxHttpVersionValue.coder.parse(json: json))
                }
                if json.isString && [.string("off"), .string("lossless"), .string("lossy")].contains(json) {
                    return .zonesPolishValue(try Cloudflare.ZonesSettingValue.ZonesPolishValue.coder.parse(json: json))
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesPrefetchPreloadValue(try Cloudflare.ZonesSettingValue.ZonesPrefetchPreloadValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("off"), .string("on")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesPreRenderValue(try Cloudflare.ZonesSettingValue.ZonesPreRenderValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesPrivacyPassValue(try Cloudflare.ZonesSettingValue.ZonesPrivacyPassValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("off"), .string("add_header"), .string("overwrite_header")].contains(json) {
                    return .zonesPseudoIpv4Value(try Cloudflare.ZonesSettingValue.ZonesPseudoIpv4Value.coder.parse(json: json))
                }
                if json.isString && [.string("off"), .string("on")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesRedirectsForAiTrainingValue(try Cloudflare.ZonesSettingValue.ZonesRedirectsForAiTrainingValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesReplaceInsecureJsValue(try Cloudflare.ZonesSettingValue.ZonesReplaceInsecureJsValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesResponseBufferingValue(try Cloudflare.ZonesSettingValue.ZonesResponseBufferingValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesRocketLoaderValue(try Cloudflare.ZonesSettingValue.ZonesRocketLoaderValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("off"), .string("on")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesSearchForAgentsValue(try Cloudflare.ZonesSettingValue.ZonesSearchForAgentsValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("off"), .string("essentially_off"), .string("low"), .string("medium"), .string("high"), .string("under_attack")].contains(json) {
                    return .zonesSecurityLevelValue(try Cloudflare.ZonesSettingValue.ZonesSecurityLevelValue.coder.parse(json: json))
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesServerSideExcludeValue(try Cloudflare.ZonesSettingValue.ZonesServerSideExcludeValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("off"), .string("on")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesSha1SupportValue(try Cloudflare.ZonesSettingValue.ZonesSha1SupportValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesSortQueryStringForCacheValue(try Cloudflare.ZonesSettingValue.ZonesSortQueryStringForCacheValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("off"), .string("flexible"), .string("full"), .string("strict")].contains(json) {
                    return .zonesSslValue(try Cloudflare.ZonesSettingValue.ZonesSslValue.coder.parse(json: json))
                }
                if json.isString && [.string("off"), .string("on")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesTls12OnlyValue(try Cloudflare.ZonesSettingValue.ZonesTls12OnlyValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("on"), .string("off"), .string("zrt")].contains(json) {
                    return .zonesTls13Value(try Cloudflare.ZonesSettingValue.ZonesTls13Value.coder.parse(json: json))
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesTlsClientAuthValue(try Cloudflare.ZonesSettingValue.ZonesTlsClientAuthValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("on"), .string("off")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesTrueClientIpHeaderValue(try Cloudflare.ZonesSettingValue.ZonesTrueClientIpHeaderValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("on"), .string("off")].contains(json) { return .zonesWafValue(try Cloudflare.ZonesSettingValue.ZonesWafValue.coder.parse(json: json)) }
                if json.isString && [.string("off"), .string("on")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesWebmcpEnabledValue(try Cloudflare.ZonesSettingValue.ZonesWebmcpEnabledValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("off"), .string("on")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesWebpValue(try Cloudflare.ZonesSettingValue.ZonesWebpValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("off"), .string("on")].contains(json) {
                    do throws(JSON.Error) {
                        return .zonesAvifValue(try Cloudflare.ZonesSettingValue.ZonesAvifValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isString && [.string("off"), .string("on")].contains(json) { return .zonesWebsocketsValue(try Cloudflare.ZonesSettingValue.ZonesWebsocketsValue.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesCacheRulesAegisValue(try Cloudflare.ZonesCacheRulesAegisValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .zonesBrowserCacheTtlValue(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .zonesChallengeTtlValue(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .zonesEdgeCacheTtlValue(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .zonesMaxUploadValue(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesNelValue(try Cloudflare.ZonesNelValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .zonesCacheRulesOriginH2MaxStreamsValue(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .zonesProxyReadTimeoutValue(try Int64.coder.parse(json: json)) }
                if json.isObject { return .zonesSecurityHeaderValue(try Cloudflare.ZonesSecurityHeaderValue.coder.parse(json: json)) }
                if json.isString {
                    do throws(JSON.Error) {
                        return .zonesWebmcpMcpUrlValue(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .zonesWebmcpPacksValue(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .zones0RttValue(let value): try Cloudflare.ZonesSettingValue.Zones0RttValue.coder.json(value)
                case .zonesAdvancedDdosValue(let value): try Cloudflare.ZonesSettingValue.ZonesAdvancedDdosValue.coder.json(value)
                case .zonesCacheRulesAegisValue(let value): try Cloudflare.ZonesCacheRulesAegisValue.coder.json(value)
                case .zonesAlwaysOnlineValue(let value): try Cloudflare.ZonesSettingValue.ZonesAlwaysOnlineValue.coder.json(value)
                case .zonesAlwaysUseHttpsValue(let value): try Cloudflare.ZonesSettingValue.ZonesAlwaysUseHttpsValue.coder.json(value)
                case .zonesAutomaticHttpsRewritesValue(let value): try Cloudflare.ZonesSettingValue.ZonesAutomaticHttpsRewritesValue.coder.json(value)
                case .zonesBrotliValue(let value): try Cloudflare.ZonesSettingValue.ZonesBrotliValue.coder.json(value)
                case .zonesBrowserCacheTtlValue(let value): try Int64.coder.json(value)
                case .zonesBrowserCheckValue(let value): try Cloudflare.ZonesSettingValue.ZonesBrowserCheckValue.coder.json(value)
                case .zonesCacheLevelValue(let value): try Cloudflare.ZonesSettingValue.ZonesCacheLevelValue.coder.json(value)
                case .zonesChallengeTtlValue(let value): try Int64.coder.json(value)
                case .zonesChinaNetworkEnabledValue(let value): try Cloudflare.ZonesSettingValue.ZonesChinaNetworkEnabledValue.coder.json(value)
                case .zonesContentConverterValue(let value): try Cloudflare.ZonesSettingValue.ZonesContentConverterValue.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .zonesCnameFlatteningValue(let value): try Cloudflare.ZonesSettingValue.ZonesCnameFlatteningValue.coder.json(value)
                case .zonesDevelopmentModeValue(let value): try Cloudflare.ZonesSettingValue.ZonesDevelopmentModeValue.coder.json(value)
                case .zonesEarlyHintsValue(let value): try Cloudflare.ZonesSettingValue.ZonesEarlyHintsValue.coder.json(value)
                case .zonesEdgeCacheTtlValue(let value): try Int64.coder.json(value)
                case .zonesEmailObfuscationValue(let value): try Cloudflare.ZonesSettingValue.ZonesEmailObfuscationValue.coder.json(value)
                case .zonesH2PrioritizationValue(let value): try Cloudflare.ZonesSettingValue.ZonesH2PrioritizationValue.coder.json(value)
                case .zonesHotlinkProtectionValue(let value): try Cloudflare.ZonesSettingValue.ZonesHotlinkProtectionValue.coder.json(value)
                case .zonesHttp2Value(let value): try Cloudflare.ZonesSettingValue.ZonesHttp2Value.coder.json(value)
                case .zonesHttp3Value(let value): try Cloudflare.ZonesSettingValue.ZonesHttp3Value.coder.json(value)
                case .zonesImageResizingValue(let value): try Cloudflare.ZonesSettingValue.ZonesImageResizingValue.coder.json(value)
                case .zonesIpGeolocationValue(let value): try Cloudflare.ZonesSettingValue.ZonesIpGeolocationValue.coder.json(value)
                case .zonesIpv6Value(let value): try Cloudflare.ZonesSettingValue.ZonesIpv6Value.coder.json(value)
                case .zonesMaxUploadValue(let value): try Int64.coder.json(value)
                case .zonesMinTlsVersionValue(let value): try Cloudflare.ZonesSettingValue.ZonesMinTlsVersionValue.coder.json(value)
                case .zonesMirageValue(let value): try Cloudflare.ZonesSettingValue.ZonesMirageValue.coder.json(value)
                case .zonesNelValue(let value): try Cloudflare.ZonesNelValue.coder.json(value)
                case .zonesOpportunisticEncryptionValue(let value): try Cloudflare.ZonesSettingValue.ZonesOpportunisticEncryptionValue.coder.json(value)
                case .zonesOpportunisticOnionValue(let value): try Cloudflare.ZonesSettingValue.ZonesOpportunisticOnionValue.coder.json(value)
                case .zonesOrangeToOrangeValue(let value): try Cloudflare.ZonesSettingValue.ZonesOrangeToOrangeValue.coder.json(value)
                case .zonesOriginErrorPagePassThruValue(let value): try Cloudflare.ZonesSettingValue.ZonesOriginErrorPagePassThruValue.coder.json(value)
                case .zonesCacheRulesOriginH2MaxStreamsValue(let value): try Int64.coder.json(value)
                case .zonesCacheRulesOriginMaxHttpVersionValue(let value): try Cloudflare.ZonesSettingValue.ZonesCacheRulesOriginMaxHttpVersionValue.coder.json(value)
                case .zonesPolishValue(let value): try Cloudflare.ZonesSettingValue.ZonesPolishValue.coder.json(value)
                case .zonesPrefetchPreloadValue(let value): try Cloudflare.ZonesSettingValue.ZonesPrefetchPreloadValue.coder.json(value)
                case .zonesPreRenderValue(let value): try Cloudflare.ZonesSettingValue.ZonesPreRenderValue.coder.json(value)
                case .zonesPrivacyPassValue(let value): try Cloudflare.ZonesSettingValue.ZonesPrivacyPassValue.coder.json(value)
                case .zonesProxyReadTimeoutValue(let value): try Int64.coder.json(value)
                case .zonesPseudoIpv4Value(let value): try Cloudflare.ZonesSettingValue.ZonesPseudoIpv4Value.coder.json(value)
                case .zonesRedirectsForAiTrainingValue(let value): try Cloudflare.ZonesSettingValue.ZonesRedirectsForAiTrainingValue.coder.json(value)
                case .zonesReplaceInsecureJsValue(let value): try Cloudflare.ZonesSettingValue.ZonesReplaceInsecureJsValue.coder.json(value)
                case .zonesResponseBufferingValue(let value): try Cloudflare.ZonesSettingValue.ZonesResponseBufferingValue.coder.json(value)
                case .zonesRocketLoaderValue(let value): try Cloudflare.ZonesSettingValue.ZonesRocketLoaderValue.coder.json(value)
                case .zonesAutomaticPlatformOptimization(let value): try Cloudflare.ZonesAutomaticPlatformOptimization.coder.json(value)
                case .zonesSearchForAgentsValue(let value): try Cloudflare.ZonesSettingValue.ZonesSearchForAgentsValue.coder.json(value)
                case .zonesSecurityHeaderValue(let value): try Cloudflare.ZonesSecurityHeaderValue.coder.json(value)
                case .zonesSecurityLevelValue(let value): try Cloudflare.ZonesSettingValue.ZonesSecurityLevelValue.coder.json(value)
                case .zonesServerSideExcludeValue(let value): try Cloudflare.ZonesSettingValue.ZonesServerSideExcludeValue.coder.json(value)
                case .zonesSha1SupportValue(let value): try Cloudflare.ZonesSettingValue.ZonesSha1SupportValue.coder.json(value)
                case .zonesSortQueryStringForCacheValue(let value): try Cloudflare.ZonesSettingValue.ZonesSortQueryStringForCacheValue.coder.json(value)
                case .zonesSslValue(let value): try Cloudflare.ZonesSettingValue.ZonesSslValue.coder.json(value)
                case .zonesTls12OnlyValue(let value): try Cloudflare.ZonesSettingValue.ZonesTls12OnlyValue.coder.json(value)
                case .zonesTls13Value(let value): try Cloudflare.ZonesSettingValue.ZonesTls13Value.coder.json(value)
                case .zonesTlsClientAuthValue(let value): try Cloudflare.ZonesSettingValue.ZonesTlsClientAuthValue.coder.json(value)
                case .zonesTrueClientIpHeaderValue(let value): try Cloudflare.ZonesSettingValue.ZonesTrueClientIpHeaderValue.coder.json(value)
                case .zonesWafValue(let value): try Cloudflare.ZonesSettingValue.ZonesWafValue.coder.json(value)
                case .zonesWebmcpEnabledValue(let value): try Cloudflare.ZonesSettingValue.ZonesWebmcpEnabledValue.coder.json(value)
                case .zonesWebmcpMcpUrlValue(let value): try String.coder.json(value)
                case .zonesWebmcpPacksValue(let value): try String.coder.json(value)
                case .zonesWebpValue(let value): try Cloudflare.ZonesSettingValue.ZonesWebpValue.coder.json(value)
                case .zonesAvifValue(let value): try Cloudflare.ZonesSettingValue.ZonesAvifValue.coder.json(value)
                case .zonesWebsocketsValue(let value): try Cloudflare.ZonesSettingValue.ZonesWebsocketsValue.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum Zones0RttValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesAdvancedDdosValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesAlwaysOnlineValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesAlwaysUseHttpsValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesAutomaticHttpsRewritesValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesBrotliValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesBrowserCheckValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesCacheLevelValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aggressive
        case basic
        case simplified
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesChinaNetworkEnabledValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesContentConverterValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesCnameFlatteningValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flattenAtRoot
        case flattenAll
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesDevelopmentModeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesEarlyHintsValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesEmailObfuscationValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesH2PrioritizationValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case custom
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesHotlinkProtectionValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesHttp2Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesHttp3Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesImageResizingValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case open
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesIpGeolocationValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesIpv6Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesMinTlsVersionValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _10
        case _11
        case _12
        case _13
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesMirageValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesOpportunisticEncryptionValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesOpportunisticOnionValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesOrangeToOrangeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesOriginErrorPagePassThruValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesCacheRulesOriginMaxHttpVersionValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _2
        case _1
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesPolishValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case lossless
        case lossy
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesPrefetchPreloadValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesPreRenderValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesPrivacyPassValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesPseudoIpv4Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case addHeader
        case overwriteHeader
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesRedirectsForAiTrainingValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesReplaceInsecureJsValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesResponseBufferingValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesRocketLoaderValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesSearchForAgentsValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesSecurityLevelValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case essentiallyOff
        case low
        case medium
        case high
        case underAttack
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesServerSideExcludeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesSha1SupportValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesSortQueryStringForCacheValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesSslValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case flexible
        case full
        case strict
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesTls12OnlyValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesTls13Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case zrt
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesTlsClientAuthValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesTrueClientIpHeaderValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesWafValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesWebmcpEnabledValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesWebpValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesAvifValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension Cloudflare.ZonesSettingValue {
    public enum ZonesWebsocketsValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}
