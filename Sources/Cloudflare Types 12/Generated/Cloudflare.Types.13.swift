public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Cloudflare_Types_9
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    public enum ZonesSetting: Hashable, Sendable, JSON.Coded {
        indirect case zones0Rtt(Cloudflare.Zones0Rtt)
        indirect case zonesAdvancedDdos(Cloudflare.ZonesAdvancedDdos)
        indirect case zonesCacheRulesAegis(Cloudflare.ZonesCacheRulesAegis)
        indirect case zonesAlwaysOnline(Cloudflare.ZonesAlwaysOnline)
        indirect case zonesAlwaysUseHttps2(Cloudflare.ZonesAlwaysUseHttps2)
        indirect case zonesAutomaticHttpsRewrites2(Cloudflare.ZonesAutomaticHttpsRewrites2)
        indirect case zonesBrotli(Cloudflare.ZonesBrotli)
        indirect case zonesBrowserCacheTtl2(Cloudflare.ZonesBrowserCacheTtl2)
        indirect case zonesBrowserCheck2(Cloudflare.ZonesBrowserCheck2)
        indirect case zonesCacheLevel2(Cloudflare.ZonesCacheLevel2)
        indirect case zonesChallengeTtl(Cloudflare.ZonesChallengeTtl)
        indirect case zonesChinaNetworkEnabled(Cloudflare.ZonesChinaNetworkEnabled)
        indirect case zonesContentConverter(Cloudflare.ZonesContentConverter)
        indirect case zonesCiphers(Cloudflare.ZonesCiphers)
        indirect case zonesCnameFlattening(Cloudflare.ZonesCnameFlattening)
        indirect case zonesDevelopmentMode(Cloudflare.ZonesDevelopmentMode)
        indirect case zonesEarlyHints(Cloudflare.ZonesEarlyHints)
        indirect case zonesEdgeCacheTtl2(Cloudflare.ZonesEdgeCacheTtl2)
        indirect case zonesEmailObfuscation2(Cloudflare.ZonesEmailObfuscation2)
        indirect case zonesH2Prioritization(Cloudflare.ZonesH2Prioritization)
        indirect case zonesHotlinkProtection(Cloudflare.ZonesHotlinkProtection)
        indirect case zonesHttp2(Cloudflare.ZonesHttp2)
        indirect case zonesHttp3(Cloudflare.ZonesHttp3)
        indirect case zonesImageResizing(Cloudflare.ZonesImageResizing)
        indirect case zonesIpGeolocation2(Cloudflare.ZonesIpGeolocation2)
        indirect case zonesIpv6(Cloudflare.ZonesIpv6)
        indirect case zonesMaxUpload(Cloudflare.ZonesMaxUpload)
        indirect case zonesMinTlsVersion(Cloudflare.ZonesMinTlsVersion)
        indirect case zonesMirage2(Cloudflare.ZonesMirage2)
        indirect case zonesNel(Cloudflare.ZonesNel)
        indirect case zonesOpportunisticEncryption2(Cloudflare.ZonesOpportunisticEncryption2)
        indirect case zonesOpportunisticOnion(Cloudflare.ZonesOpportunisticOnion)
        indirect case zonesOrangeToOrange(Cloudflare.ZonesOrangeToOrange)
        indirect case zonesOriginErrorPagePassThru2(Cloudflare.ZonesOriginErrorPagePassThru2)
        indirect case zonesCacheRulesOriginH2MaxStreams(Cloudflare.ZonesCacheRulesOriginH2MaxStreams)
        indirect case zonesCacheRulesOriginMaxHttpVersion(Cloudflare.ZonesCacheRulesOriginMaxHttpVersion)
        indirect case zonesPolish2(Cloudflare.ZonesPolish2)
        indirect case zonesPrefetchPreload(Cloudflare.ZonesPrefetchPreload)
        indirect case zonesPreRender(Cloudflare.ZonesPreRender)
        indirect case zonesPrivacyPass(Cloudflare.ZonesPrivacyPass)
        indirect case zonesProxyReadTimeout(Cloudflare.ZonesProxyReadTimeout)
        indirect case zonesPseudoIpv4(Cloudflare.ZonesPseudoIpv4)
        indirect case zonesRedirectsForAiTraining(Cloudflare.ZonesRedirectsForAiTraining)
        indirect case zonesReplaceInsecureJs(Cloudflare.ZonesReplaceInsecureJs)
        indirect case zonesResponseBuffering2(Cloudflare.ZonesResponseBuffering2)
        indirect case zonesRocketLoader2(Cloudflare.ZonesRocketLoader2)
        indirect case zonesSchemasAutomaticPlatformOptimization(Cloudflare.ZonesSchemasAutomaticPlatformOptimization)
        indirect case zonesSearchForAgents(Cloudflare.ZonesSearchForAgents)
        indirect case zonesSecurityHeader(Cloudflare.ZonesSecurityHeader)
        indirect case zonesSecurityLevel2(Cloudflare.ZonesSecurityLevel2)
        indirect case zonesServerSideExclude(Cloudflare.ZonesServerSideExclude)
        indirect case zonesSha1Support(Cloudflare.ZonesSha1Support)
        indirect case zonesSortQueryStringForCache2(Cloudflare.ZonesSortQueryStringForCache2)
        indirect case zonesSsl2(Cloudflare.ZonesSsl2)
        indirect case zonesSslRecommender(Cloudflare.ZonesSslRecommender)
        indirect case zonesTls12Only(Cloudflare.ZonesTls12Only)
        indirect case zonesTls13(Cloudflare.ZonesTls13)
        indirect case zonesTlsClientAuth(Cloudflare.ZonesTlsClientAuth)
        indirect case zonesTransformations(Cloudflare.ZonesTransformations)
        indirect case zonesTransformationsAllowedOrigins(Cloudflare.ZonesTransformationsAllowedOrigins)
        indirect case zonesTrueClientIpHeader2(Cloudflare.ZonesTrueClientIpHeader2)
        indirect case zonesWaf2(Cloudflare.ZonesWaf2)
        indirect case zonesWebmcpEnabled(Cloudflare.ZonesWebmcpEnabled)
        indirect case zonesWebmcpMcpUrl(Cloudflare.ZonesWebmcpMcpUrl)
        indirect case zonesWebmcpPacks(Cloudflare.ZonesWebmcpPacks)
        indirect case zonesWebp(Cloudflare.ZonesWebp)
        indirect case zonesAvif(Cloudflare.ZonesAvif)
        indirect case zonesWebsockets(Cloudflare.ZonesWebsockets)
        case other(JSON)
    }
}

extension Cloudflare.ZonesSetting {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["id"] == .string("0rtt") { return .zones0Rtt(try Cloudflare.Zones0Rtt.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("advanced_ddos") { return .zonesAdvancedDdos(try Cloudflare.ZonesAdvancedDdos.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("always_online") { return .zonesAlwaysOnline(try Cloudflare.ZonesAlwaysOnline.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("always_use_https") { return .zonesAlwaysUseHttps2(try Cloudflare.ZonesAlwaysUseHttps2.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("automatic_https_rewrites") { return .zonesAutomaticHttpsRewrites2(try Cloudflare.ZonesAutomaticHttpsRewrites2.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("brotli") { return .zonesBrotli(try Cloudflare.ZonesBrotli.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("browser_cache_ttl") { return .zonesBrowserCacheTtl2(try Cloudflare.ZonesBrowserCacheTtl2.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("browser_check") { return .zonesBrowserCheck2(try Cloudflare.ZonesBrowserCheck2.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("cache_level") { return .zonesCacheLevel2(try Cloudflare.ZonesCacheLevel2.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("challenge_ttl") { return .zonesChallengeTtl(try Cloudflare.ZonesChallengeTtl.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("china_network_enabled") { return .zonesChinaNetworkEnabled(try Cloudflare.ZonesChinaNetworkEnabled.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("content_converter") { return .zonesContentConverter(try Cloudflare.ZonesContentConverter.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("ciphers") { return .zonesCiphers(try Cloudflare.ZonesCiphers.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("cname_flattening") { return .zonesCnameFlattening(try Cloudflare.ZonesCnameFlattening.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("development_mode") { return .zonesDevelopmentMode(try Cloudflare.ZonesDevelopmentMode.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("early_hints") { return .zonesEarlyHints(try Cloudflare.ZonesEarlyHints.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("edge_cache_ttl") { return .zonesEdgeCacheTtl2(try Cloudflare.ZonesEdgeCacheTtl2.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("email_obfuscation") { return .zonesEmailObfuscation2(try Cloudflare.ZonesEmailObfuscation2.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("h2_prioritization") { return .zonesH2Prioritization(try Cloudflare.ZonesH2Prioritization.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("hotlink_protection") { return .zonesHotlinkProtection(try Cloudflare.ZonesHotlinkProtection.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("http2") { return .zonesHttp2(try Cloudflare.ZonesHttp2.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("http3") { return .zonesHttp3(try Cloudflare.ZonesHttp3.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("image_resizing") { return .zonesImageResizing(try Cloudflare.ZonesImageResizing.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("ip_geolocation") { return .zonesIpGeolocation2(try Cloudflare.ZonesIpGeolocation2.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("ipv6") { return .zonesIpv6(try Cloudflare.ZonesIpv6.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("max_upload") { return .zonesMaxUpload(try Cloudflare.ZonesMaxUpload.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("min_tls_version") { return .zonesMinTlsVersion(try Cloudflare.ZonesMinTlsVersion.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("mirage") { return .zonesMirage2(try Cloudflare.ZonesMirage2.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("nel") { return .zonesNel(try Cloudflare.ZonesNel.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("opportunistic_encryption") { return .zonesOpportunisticEncryption2(try Cloudflare.ZonesOpportunisticEncryption2.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("opportunistic_onion") { return .zonesOpportunisticOnion(try Cloudflare.ZonesOpportunisticOnion.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("orange_to_orange") { return .zonesOrangeToOrange(try Cloudflare.ZonesOrangeToOrange.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("origin_error_page_pass_thru") {
                    return .zonesOriginErrorPagePassThru2(try Cloudflare.ZonesOriginErrorPagePassThru2.coder.parse(json: json))
                }
                if json.isObject && json["id"] == .string("polish") { return .zonesPolish2(try Cloudflare.ZonesPolish2.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("prefetch_preload") { return .zonesPrefetchPreload(try Cloudflare.ZonesPrefetchPreload.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("pre_render") { return .zonesPreRender(try Cloudflare.ZonesPreRender.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("privacy_pass") { return .zonesPrivacyPass(try Cloudflare.ZonesPrivacyPass.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("proxy_read_timeout") { return .zonesProxyReadTimeout(try Cloudflare.ZonesProxyReadTimeout.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("pseudo_ipv4") { return .zonesPseudoIpv4(try Cloudflare.ZonesPseudoIpv4.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("redirects_for_ai_training") { return .zonesRedirectsForAiTraining(try Cloudflare.ZonesRedirectsForAiTraining.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("replace_insecure_js") { return .zonesReplaceInsecureJs(try Cloudflare.ZonesReplaceInsecureJs.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("response_buffering") { return .zonesResponseBuffering2(try Cloudflare.ZonesResponseBuffering2.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("rocket_loader") { return .zonesRocketLoader2(try Cloudflare.ZonesRocketLoader2.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("automatic_platform_optimization") {
                    return .zonesSchemasAutomaticPlatformOptimization(try Cloudflare.ZonesSchemasAutomaticPlatformOptimization.coder.parse(json: json))
                }
                if json.isObject && json["id"] == .string("search_for_agents") { return .zonesSearchForAgents(try Cloudflare.ZonesSearchForAgents.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("security_header") { return .zonesSecurityHeader(try Cloudflare.ZonesSecurityHeader.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("security_level") { return .zonesSecurityLevel2(try Cloudflare.ZonesSecurityLevel2.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("server_side_exclude") { return .zonesServerSideExclude(try Cloudflare.ZonesServerSideExclude.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("sha1_support") { return .zonesSha1Support(try Cloudflare.ZonesSha1Support.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("sort_query_string_for_cache") {
                    return .zonesSortQueryStringForCache2(try Cloudflare.ZonesSortQueryStringForCache2.coder.parse(json: json))
                }
                if json.isObject && json["id"] == .string("ssl") { return .zonesSsl2(try Cloudflare.ZonesSsl2.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("tls_1_2_only") { return .zonesTls12Only(try Cloudflare.ZonesTls12Only.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("tls_1_3") { return .zonesTls13(try Cloudflare.ZonesTls13.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("tls_client_auth") { return .zonesTlsClientAuth(try Cloudflare.ZonesTlsClientAuth.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("transformations") { return .zonesTransformations(try Cloudflare.ZonesTransformations.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("transformations_allowed_origins") {
                    return .zonesTransformationsAllowedOrigins(try Cloudflare.ZonesTransformationsAllowedOrigins.coder.parse(json: json))
                }
                if json.isObject && json["id"] == .string("true_client_ip_header") { return .zonesTrueClientIpHeader2(try Cloudflare.ZonesTrueClientIpHeader2.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("waf") { return .zonesWaf2(try Cloudflare.ZonesWaf2.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("webmcp_enabled") { return .zonesWebmcpEnabled(try Cloudflare.ZonesWebmcpEnabled.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("webmcp_mcp_url") { return .zonesWebmcpMcpUrl(try Cloudflare.ZonesWebmcpMcpUrl.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("webmcp_packs") { return .zonesWebmcpPacks(try Cloudflare.ZonesWebmcpPacks.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("webp") { return .zonesWebp(try Cloudflare.ZonesWebp.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("avif") { return .zonesAvif(try Cloudflare.ZonesAvif.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("websockets") { return .zonesWebsockets(try Cloudflare.ZonesWebsockets.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("aegis") { return .zonesCacheRulesAegis(try Cloudflare.ZonesCacheRulesAegis.coder.parse(json: json)) }
                if json.isObject && json["id"] == .string("origin_h2_max_streams") {
                    return .zonesCacheRulesOriginH2MaxStreams(try Cloudflare.ZonesCacheRulesOriginH2MaxStreams.coder.parse(json: json))
                }
                if json.isObject && json["id"] == .string("origin_max_http_version") {
                    return .zonesCacheRulesOriginMaxHttpVersion(try Cloudflare.ZonesCacheRulesOriginMaxHttpVersion.coder.parse(json: json))
                }
                if json.isObject { return .zonesSslRecommender(try Cloudflare.ZonesSslRecommender.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .zones0Rtt(let value): try Cloudflare.Zones0Rtt.coder.json(value)
                case .zonesAdvancedDdos(let value): try Cloudflare.ZonesAdvancedDdos.coder.json(value)
                case .zonesCacheRulesAegis(let value): try Cloudflare.ZonesCacheRulesAegis.coder.json(value)
                case .zonesAlwaysOnline(let value): try Cloudflare.ZonesAlwaysOnline.coder.json(value)
                case .zonesAlwaysUseHttps2(let value): try Cloudflare.ZonesAlwaysUseHttps2.coder.json(value)
                case .zonesAutomaticHttpsRewrites2(let value): try Cloudflare.ZonesAutomaticHttpsRewrites2.coder.json(value)
                case .zonesBrotli(let value): try Cloudflare.ZonesBrotli.coder.json(value)
                case .zonesBrowserCacheTtl2(let value): try Cloudflare.ZonesBrowserCacheTtl2.coder.json(value)
                case .zonesBrowserCheck2(let value): try Cloudflare.ZonesBrowserCheck2.coder.json(value)
                case .zonesCacheLevel2(let value): try Cloudflare.ZonesCacheLevel2.coder.json(value)
                case .zonesChallengeTtl(let value): try Cloudflare.ZonesChallengeTtl.coder.json(value)
                case .zonesChinaNetworkEnabled(let value): try Cloudflare.ZonesChinaNetworkEnabled.coder.json(value)
                case .zonesContentConverter(let value): try Cloudflare.ZonesContentConverter.coder.json(value)
                case .zonesCiphers(let value): try Cloudflare.ZonesCiphers.coder.json(value)
                case .zonesCnameFlattening(let value): try Cloudflare.ZonesCnameFlattening.coder.json(value)
                case .zonesDevelopmentMode(let value): try Cloudflare.ZonesDevelopmentMode.coder.json(value)
                case .zonesEarlyHints(let value): try Cloudflare.ZonesEarlyHints.coder.json(value)
                case .zonesEdgeCacheTtl2(let value): try Cloudflare.ZonesEdgeCacheTtl2.coder.json(value)
                case .zonesEmailObfuscation2(let value): try Cloudflare.ZonesEmailObfuscation2.coder.json(value)
                case .zonesH2Prioritization(let value): try Cloudflare.ZonesH2Prioritization.coder.json(value)
                case .zonesHotlinkProtection(let value): try Cloudflare.ZonesHotlinkProtection.coder.json(value)
                case .zonesHttp2(let value): try Cloudflare.ZonesHttp2.coder.json(value)
                case .zonesHttp3(let value): try Cloudflare.ZonesHttp3.coder.json(value)
                case .zonesImageResizing(let value): try Cloudflare.ZonesImageResizing.coder.json(value)
                case .zonesIpGeolocation2(let value): try Cloudflare.ZonesIpGeolocation2.coder.json(value)
                case .zonesIpv6(let value): try Cloudflare.ZonesIpv6.coder.json(value)
                case .zonesMaxUpload(let value): try Cloudflare.ZonesMaxUpload.coder.json(value)
                case .zonesMinTlsVersion(let value): try Cloudflare.ZonesMinTlsVersion.coder.json(value)
                case .zonesMirage2(let value): try Cloudflare.ZonesMirage2.coder.json(value)
                case .zonesNel(let value): try Cloudflare.ZonesNel.coder.json(value)
                case .zonesOpportunisticEncryption2(let value): try Cloudflare.ZonesOpportunisticEncryption2.coder.json(value)
                case .zonesOpportunisticOnion(let value): try Cloudflare.ZonesOpportunisticOnion.coder.json(value)
                case .zonesOrangeToOrange(let value): try Cloudflare.ZonesOrangeToOrange.coder.json(value)
                case .zonesOriginErrorPagePassThru2(let value): try Cloudflare.ZonesOriginErrorPagePassThru2.coder.json(value)
                case .zonesCacheRulesOriginH2MaxStreams(let value): try Cloudflare.ZonesCacheRulesOriginH2MaxStreams.coder.json(value)
                case .zonesCacheRulesOriginMaxHttpVersion(let value): try Cloudflare.ZonesCacheRulesOriginMaxHttpVersion.coder.json(value)
                case .zonesPolish2(let value): try Cloudflare.ZonesPolish2.coder.json(value)
                case .zonesPrefetchPreload(let value): try Cloudflare.ZonesPrefetchPreload.coder.json(value)
                case .zonesPreRender(let value): try Cloudflare.ZonesPreRender.coder.json(value)
                case .zonesPrivacyPass(let value): try Cloudflare.ZonesPrivacyPass.coder.json(value)
                case .zonesProxyReadTimeout(let value): try Cloudflare.ZonesProxyReadTimeout.coder.json(value)
                case .zonesPseudoIpv4(let value): try Cloudflare.ZonesPseudoIpv4.coder.json(value)
                case .zonesRedirectsForAiTraining(let value): try Cloudflare.ZonesRedirectsForAiTraining.coder.json(value)
                case .zonesReplaceInsecureJs(let value): try Cloudflare.ZonesReplaceInsecureJs.coder.json(value)
                case .zonesResponseBuffering2(let value): try Cloudflare.ZonesResponseBuffering2.coder.json(value)
                case .zonesRocketLoader2(let value): try Cloudflare.ZonesRocketLoader2.coder.json(value)
                case .zonesSchemasAutomaticPlatformOptimization(let value): try Cloudflare.ZonesSchemasAutomaticPlatformOptimization.coder.json(value)
                case .zonesSearchForAgents(let value): try Cloudflare.ZonesSearchForAgents.coder.json(value)
                case .zonesSecurityHeader(let value): try Cloudflare.ZonesSecurityHeader.coder.json(value)
                case .zonesSecurityLevel2(let value): try Cloudflare.ZonesSecurityLevel2.coder.json(value)
                case .zonesServerSideExclude(let value): try Cloudflare.ZonesServerSideExclude.coder.json(value)
                case .zonesSha1Support(let value): try Cloudflare.ZonesSha1Support.coder.json(value)
                case .zonesSortQueryStringForCache2(let value): try Cloudflare.ZonesSortQueryStringForCache2.coder.json(value)
                case .zonesSsl2(let value): try Cloudflare.ZonesSsl2.coder.json(value)
                case .zonesSslRecommender(let value): try Cloudflare.ZonesSslRecommender.coder.json(value)
                case .zonesTls12Only(let value): try Cloudflare.ZonesTls12Only.coder.json(value)
                case .zonesTls13(let value): try Cloudflare.ZonesTls13.coder.json(value)
                case .zonesTlsClientAuth(let value): try Cloudflare.ZonesTlsClientAuth.coder.json(value)
                case .zonesTransformations(let value): try Cloudflare.ZonesTransformations.coder.json(value)
                case .zonesTransformationsAllowedOrigins(let value): try Cloudflare.ZonesTransformationsAllowedOrigins.coder.json(value)
                case .zonesTrueClientIpHeader2(let value): try Cloudflare.ZonesTrueClientIpHeader2.coder.json(value)
                case .zonesWaf2(let value): try Cloudflare.ZonesWaf2.coder.json(value)
                case .zonesWebmcpEnabled(let value): try Cloudflare.ZonesWebmcpEnabled.coder.json(value)
                case .zonesWebmcpMcpUrl(let value): try Cloudflare.ZonesWebmcpMcpUrl.coder.json(value)
                case .zonesWebmcpPacks(let value): try Cloudflare.ZonesWebmcpPacks.coder.json(value)
                case .zonesWebp(let value): try Cloudflare.ZonesWebp.coder.json(value)
                case .zonesAvif(let value): try Cloudflare.ZonesAvif.coder.json(value)
                case .zonesWebsockets(let value): try Cloudflare.ZonesWebsockets.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    public enum ZonesZoneSettingsSingleRequest: Hashable, Sendable, JSON.Coded {
        indirect case enabled(Cloudflare.ZonesZoneSettingsSingleRequest.Enabled)
        indirect case value(Cloudflare.ZonesZoneSettingsSingleRequest.Value)
        case other(JSON)
    }
}

extension Cloudflare.ZonesZoneSettingsSingleRequest {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .enabled(try Cloudflare.ZonesZoneSettingsSingleRequest.Enabled.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .value(try Cloudflare.ZonesZoneSettingsSingleRequest.Value.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .enabled(let value): try Cloudflare.ZonesZoneSettingsSingleRequest.Enabled.coder.json(value)
                case .value(let value): try Cloudflare.ZonesZoneSettingsSingleRequest.Value.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.ZonesZoneSettingsSingleRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enabled: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare.ZonesZoneSettingsSingleRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var value: Cloudflare.ZonesSettingValue?

        public init(value: Cloudflare.ZonesSettingValue? = nil) {
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmartshieldResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.SmartshieldHealthchecks]
        public let success: Cloudflare.SmartshieldResponseCollection.Success
        public var resultInfo: Cloudflare.SmartshieldResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.SmartshieldHealthchecks], resultInfo: Cloudflare.SmartshieldResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.SmartshieldHealthchecks],
            success: Cloudflare.SmartshieldResponseCollection.Success,
            resultInfo: Cloudflare.SmartshieldResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.SmartshieldResponseCollection.Success {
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

extension Cloudflare.SmartshieldResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmartshieldSingleHcResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.SmartshieldHealthchecks
        public let success: Cloudflare.SmartshieldSingleHcResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.SmartshieldHealthchecks) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.SmartshieldHealthchecks, success: Cloudflare.SmartshieldSingleHcResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.SmartshieldSingleHcResponse.Success {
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

extension Cloudflare.SmartshieldSingleHcResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpectrumAnalyticsQueryResponseAggregate: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.SpectrumAnalyticsQueryResponseAggregate.Success
        public var result: [Cloudflare.SpectrumAnalyticsQueryResponseAggregate.Result]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.SpectrumAnalyticsQueryResponseAggregate.Result]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.SpectrumAnalyticsQueryResponseAggregate.Success,
            result: [Cloudflare.SpectrumAnalyticsQueryResponseAggregate.Result]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.SpectrumAnalyticsQueryResponseAggregate.Success {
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

extension Cloudflare.SpectrumAnalyticsQueryResponseAggregate {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.SpectrumAnalyticsQueryResponseAggregate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("appID")
        public var appId: String
        @Named("bytesEgress")
        public var bytesEgress: Double
        @Named("bytesIngress")
        public var bytesIngress: Double
        public var connections: Double
        @Named("durationAvg")
        public var durationAvg: Double

        public init(appId: String, bytesEgress: Double, bytesIngress: Double, connections: Double, durationAvg: Double) {
            self.appId = appId
            self.bytesEgress = bytesEgress
            self.bytesIngress = bytesIngress
            self.connections = connections
            self.durationAvg = durationAvg
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpectrumAnalyticsQueryResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.SpectrumAnalyticsQueryResponseSingle.Success
        public var result: Cloudflare.SpectrumAnalyticsQueryResponseSingle.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.SpectrumAnalyticsQueryResponseSingle.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.SpectrumAnalyticsQueryResponseSingle.Success,
            result: Cloudflare.SpectrumAnalyticsQueryResponseSingle.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.SpectrumAnalyticsQueryResponseSingle.Success {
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

extension Cloudflare.SpectrumAnalyticsQueryResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.SpectrumAnalyticsQueryResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var data: [Cloudflare.SpectrumAnalyticsColumn]
        public var dataLag: Double
        public var max: [String: Double]
        public var min: [String: Double]
        public var query: Cloudflare.SpectrumAnalyticsQuery
        public var rows: Double
        public var totals: [String: Double]
        public var timeIntervals: [[Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]]?

        public init(
            data: [Cloudflare.SpectrumAnalyticsColumn],
            dataLag: Double,
            max: [String: Double],
            min: [String: Double],
            query: Cloudflare.SpectrumAnalyticsQuery,
            rows: Double,
            totals: [String: Double],
            timeIntervals: [[Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]]? = nil
        ) {
            self.data = data
            self.dataLag = dataLag
            self.max = max
            self.min = min
            self.query = query
            self.rows = rows
            self.totals = totals
            self.timeIntervals = timeIntervals
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpectrumConfigAppConfigCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.SpectrumConfigAppConfigCollection.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: Cloudflare.SpectrumConfigAppConfigCollection.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: Cloudflare.SpectrumConfigAppConfigCollection.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.SpectrumConfigAppConfigCollection.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: Cloudflare.SpectrumConfigAppConfigCollection.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.SpectrumConfigAppConfigCollection.Success {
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

extension Cloudflare.SpectrumConfigAppConfigCollection.Result {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .spectrumConfigAppConfigList(try JSON.Array(Cloudflare.SpectrumConfigAppConfig.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .spectrumConfigPaygoAppConfigList(try JSON.Array(Cloudflare.SpectrumConfigPaygoAppConfig.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .spectrumConfigAppConfigList(let value): try JSON.Array(Cloudflare.SpectrumConfigAppConfig.coder).json(value)
                case .spectrumConfigPaygoAppConfigList(let value): try JSON.Array(Cloudflare.SpectrumConfigPaygoAppConfig.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.SpectrumConfigAppConfigCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.SpectrumConfigAppConfigCollection {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case spectrumConfigAppConfigList([Cloudflare.SpectrumConfigAppConfig])
        indirect case spectrumConfigPaygoAppConfigList([Cloudflare.SpectrumConfigPaygoAppConfig])
        case other(JSON)
    }
}
