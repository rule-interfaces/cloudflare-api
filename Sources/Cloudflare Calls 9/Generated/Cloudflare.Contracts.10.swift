public import Cloudflare_Calls_1
public import Cloudflare_Calls_8
public import Cloudflare_Contracts_37
public import Cloudflare_Contracts_38
public import Cloudflare_Contracts_39
public import Cloudflare_Contracts_40
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Coder
public import Domain
public import IETF_RFC_3339
public import IETF_RFC_3986

extension Cloudflare.Path.Zone.CustomHostname {
    public struct CertificatePackStep: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let customHostnameId: String
        package let certificatePackId: String
    }
}

extension Cloudflare.Path.Zone.CustomHostname {
    public func certificatePack(_ certificatePackId: String) -> Cloudflare.Path.Zone.CustomHostname.CertificatePackStep {
        .init(contract: contract, zoneId: zoneId, customHostnameId: customHostnameId, certificatePackId: certificatePackId)
    }
}

extension Cloudflare.Path.Zone.CustomHostname.CertificatePackStep {
    public struct Certificates: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let customHostnameId: String
        package let certificatePackId: String
    }
}

extension Cloudflare.Path.Zone.CustomHostname.CertificatePackStep {
    public var certificates: Cloudflare.Path.Zone.CustomHostname.CertificatePackStep.Certificates {
        .init(contract: contract, zoneId: zoneId, customHostnameId: customHostnameId, certificatePackId: certificatePackId)
    }
}

extension Cloudflare.Path.Zone.CustomHostname.CertificatePackStep {
    public struct Certificate: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let customHostnameId: String
        package let certificatePackId: String
        package let certificateId: String
    }
}

extension Cloudflare.Path.Zone.CustomHostname.CertificatePackStep {
    public func certificate(_ certificateId: String) -> Cloudflare.Path.Zone.CustomHostname.CertificatePackStep.Certificate {
        .init(contract: contract, zoneId: zoneId, customHostnameId: customHostnameId, certificatePackId: certificatePackId, certificateId: certificateId)
    }
}

extension Cloudflare.Path.Zone.CustomHostname.CertificatePackStep.Certificate {
    public func replace(customCertificate: String, customKey: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle {
        try await self.contract.zones.customHostnames.certificatePack.certificates.replace(
            zoneId: self.zoneId,
            customHostnameId: self.customHostnameId,
            certificatePackId: self.certificatePackId,
            certificateId: self.certificateId,
            CloudflareContracts37.Zones.CustomHostnames.CertificatePack.Certificates.Request.Replace(customCertificate: customCertificate, customKey: customKey)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.CustomHostnameForAZoneDeleteCustomHostnameAndAnyIssuedSslCertificatesReply {
        try await self.contract.zones.customHostnames.certificatePack.certificates.delete(
            zoneId: self.zoneId,
            customHostnameId: self.customHostnameId,
            certificatePackId: self.certificatePackId,
            certificateId: self.certificateId
        )
    }
}

extension Cloudflare.Path.Zone {
    public struct CustomPage: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let identifier: String
    }
}

extension Cloudflare.Path.Zone {
    public func customPage(_ identifier: String) -> Cloudflare.Path.Zone.CustomPage { .init(contract: contract, zoneId: zoneId, identifier: identifier) }
}

extension Cloudflare.Path.Zone.CustomPage {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomPage { try await self.contract.zones.customPages.get(zoneId: self.zoneId, identifier: self.identifier) }

    public func replace(
        state: CloudflareContracts37.Zones.CustomPages.Request.Replace.State,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
    ) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomPageResult {
        try await self.contract.zones.customPages.replace(zoneId: self.zoneId, identifier: self.identifier, CloudflareContracts37.Zones.CustomPages.Request.Replace(state: state, url: url))
    }
}

extension Cloudflare.Path.Zone {
    public struct DnsRecord: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let dnsRecordId: String
    }
}

extension Cloudflare.Path.Zone {
    public func dnsRecord(_ dnsRecordId: String) -> Cloudflare.Path.Zone.DnsRecord { .init(contract: contract, zoneId: zoneId, dnsRecordId: dnsRecordId) }
}

extension Cloudflare.Path.Zone.DnsRecord {
    public func get(includeShadowMetadata: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseSingle {
        try await self.contract.zones.dnsRecords.get(
            zoneId: self.zoneId,
            dnsRecordId: self.dnsRecordId,
            CloudflareContracts37.Zones.DnsRecords.Request.GetQuery(includeShadowMetadata: includeShadowMetadata)
        )
    }

    public func replace(
        _ query: CloudflareContracts37.Zones.DnsRecords.Request.ReplaceQuery,
        _ request: Cloudflare.DnsRecordsDnsRecordPost
    ) async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseSingle {
        try await self.contract.zones.dnsRecords.replace(zoneId: self.zoneId, dnsRecordId: self.dnsRecordId, query, request)
    }

    public func update(
        _ query: CloudflareContracts37.Zones.DnsRecords.Request.UpdateQuery,
        _ request: Cloudflare.DnsRecordsDnsRecordPatch
    ) async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseSingle {
        try await self.contract.zones.dnsRecords.update(zoneId: self.zoneId, dnsRecordId: self.dnsRecordId, query, request)
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts37.Zones.DnsRecords.Reply.Delete {
        try await self.contract.zones.dnsRecords.delete(zoneId: self.zoneId, dnsRecordId: self.dnsRecordId)
    }
}

extension Cloudflare.Path.Zone {
    public struct Environment: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let environmentId: String
    }
}

extension Cloudflare.Path.Zone {
    public func environment(_ environmentId: String) -> Cloudflare.Path.Zone.Environment { .init(contract: contract, zoneId: zoneId, environmentId: environmentId) }
}

extension Cloudflare.Path.Zone.Environment {
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.KaminoEnvironmentsResponse {
        try await self.contract.zones.environments.delete(zoneId: self.zoneId, environmentId: self.environmentId)
    }

    public func invalidateCache(_ request: CloudflareContracts37.Zones.Environments.Request.InvalidateCacheBody) async throws(Cloudflare.Failure) -> Cloudflare.CachePurgeApiResponseSingleId {
        try await self.contract.zones.environments.invalidateCache(zoneId: self.zoneId, environmentId: self.environmentId, request)
    }

    public func rollback() async throws(Cloudflare.Failure) -> Cloudflare.KaminoEnvironmentsResponse {
        try await self.contract.zones.environments.rollback(zoneId: self.zoneId, environmentId: self.environmentId)
    }
}

extension Cloudflare.Path.Zone.Environment {
    public struct PurgeCache: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let environmentId: String
    }
}

extension Cloudflare.Path.Zone.Environment {
    public var purgeCache: Cloudflare.Path.Zone.Environment.PurgeCache { .init(contract: contract, zoneId: zoneId, environmentId: environmentId) }
}

extension Cloudflare.Path.Zone.Environment.PurgeCache {
    public func create(_ request: CloudflareContracts37.Zones.Environments.PurgeCache.Request.CreateBody) async throws(Cloudflare.Failure) -> Cloudflare.CachePurgeApiResponseSingleId {
        try await self.contract.zones.environments.purgeCache.create(zoneId: self.zoneId, environmentId: self.environmentId, request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.CachePurgeApiResponseSingleId {
        try await self.contract.zones.environments.purgeCache.delete(zoneId: self.zoneId, environmentId: self.environmentId)
    }
}

extension Cloudflare.Path.Zone {
    public struct Filter: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let filterId: String
    }
}

extension Cloudflare.Path.Zone {
    public func filter(_ filterId: String) -> Cloudflare.Path.Zone.Filter { .init(contract: contract, zoneId: zoneId, filterId: filterId) }
}

extension Cloudflare.Path.Zone.Filter {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterResponseSingle { try await self.contract.zones.filters.get(zoneId: self.zoneId, filterId: self.filterId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(
        description: String? = nil,
        expression: String? = nil,
        id: String? = nil,
        paused: Bool? = nil,
        ref: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterResponseSingle {
        try await self.contract.zones.filters.replace(
            zoneId: self.zoneId,
            filterId: self.filterId,
            CloudflareContracts38.Zones.Filters.Request.ReplaceZoneIdFilterId(description: description, expression: expression, id: id, paused: paused, ref: ref)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterDeleteResponseSingle {
        try await self.contract.zones.filters.delete(zoneId: self.zoneId, filterId: self.filterId)
    }
}

extension Cloudflare.Path.Zone {
    public struct Healthcheck: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let healthcheckId: String
    }
}

extension Cloudflare.Path.Zone {
    public func healthcheck(_ healthcheckId: String) -> Cloudflare.Path.Zone.Healthcheck { .init(contract: contract, zoneId: zoneId, healthcheckId: healthcheckId) }
}

extension Cloudflare.Path.Zone.Healthcheck {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.HealthchecksSingleResponse {
        try await self.contract.zones.healthchecks.get(zoneId: self.zoneId, healthcheckId: self.healthcheckId)
    }

    public func replace(
        address: String,
        name: String,
        checkRegions: [CloudflareContracts38.Zones.Healthchecks.Request.Replace.CheckRegions]? = nil,
        consecutiveFails: Int64? = nil,
        consecutiveSuccesses: Int64? = nil,
        description: String? = nil,
        httpConfig: Cloudflare.HealthchecksHttpConfig? = nil,
        interval: Int64? = nil,
        retries: Int64? = nil,
        suspended: Bool? = nil,
        tcpConfig: Cloudflare.HealthchecksTcpConfig? = nil,
        timeout: Int64? = nil,
        type: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.HealthchecksSingleResponse {
        try await self.contract.zones.healthchecks.replace(
            zoneId: self.zoneId,
            healthcheckId: self.healthcheckId,
            CloudflareContracts38.Zones.Healthchecks.Request.Replace(
                address: address,
                name: name,
                checkRegions: checkRegions,
                consecutiveFails: consecutiveFails,
                consecutiveSuccesses: consecutiveSuccesses,
                description: description,
                httpConfig: httpConfig,
                interval: interval,
                retries: retries,
                suspended: suspended,
                tcpConfig: tcpConfig,
                timeout: timeout,
                type: type
            )
        )
    }

    public func update(
        address: String,
        name: String,
        checkRegions: [CloudflareContracts38.Zones.Healthchecks.Request.Update.CheckRegions]? = nil,
        consecutiveFails: Int64? = nil,
        consecutiveSuccesses: Int64? = nil,
        description: String? = nil,
        httpConfig: Cloudflare.HealthchecksHttpConfig? = nil,
        interval: Int64? = nil,
        retries: Int64? = nil,
        suspended: Bool? = nil,
        tcpConfig: Cloudflare.HealthchecksTcpConfig? = nil,
        timeout: Int64? = nil,
        type: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.HealthchecksSingleResponse {
        try await self.contract.zones.healthchecks.update(
            zoneId: self.zoneId,
            healthcheckId: self.healthcheckId,
            CloudflareContracts38.Zones.Healthchecks.Request.Update(
                address: address,
                name: name,
                checkRegions: checkRegions,
                consecutiveFails: consecutiveFails,
                consecutiveSuccesses: consecutiveSuccesses,
                description: description,
                httpConfig: httpConfig,
                interval: interval,
                retries: retries,
                suspended: suspended,
                tcpConfig: tcpConfig,
                timeout: timeout,
                type: type
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.HealthchecksIdResponse {
        try await self.contract.zones.healthchecks.delete(zoneId: self.zoneId, healthcheckId: self.healthcheckId)
    }
}

extension Cloudflare.Path.Zone {
    public struct KeylessCertificate: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let keylessCertificateId: String
    }
}

extension Cloudflare.Path.Zone {
    public func keylessCertificate(_ keylessCertificateId: String) -> Cloudflare.Path.Zone.KeylessCertificate { .init(contract: contract, zoneId: zoneId, keylessCertificateId: keylessCertificateId) }
}

extension Cloudflare.Path.Zone.KeylessCertificate {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingle {
        try await self.contract.zones.keylessCertificates.get(zoneId: self.zoneId, keylessCertificateId: self.keylessCertificateId)
    }

    public func update(
        enabled: Bool? = nil,
        host: Coder::Coder.Text<Domain::Domain>? = nil,
        name: String? = nil,
        port: Int64? = nil,
        tunnel: Cloudflare.TlsCertificatesAndHostnamesKeylessTunnel? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingle {
        try await self.contract.zones.keylessCertificates.update(
            zoneId: self.zoneId,
            keylessCertificateId: self.keylessCertificateId,
            CloudflareContracts38.Zones.KeylessCertificates.Request.Update(enabled: enabled, host: host, name: name, port: port, tunnel: tunnel)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingleId {
        try await self.contract.zones.keylessCertificates.delete(zoneId: self.zoneId, keylessCertificateId: self.keylessCertificateId)
    }
}

extension Cloudflare.Path.Zone {
    public struct LoadBalancer: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let loadBalancerId: String
    }
}

extension Cloudflare.Path.Zone {
    public func loadBalancer(_ loadBalancerId: String) -> Cloudflare.Path.Zone.LoadBalancer { .init(contract: contract, zoneId: zoneId, loadBalancerId: loadBalancerId) }
}

extension Cloudflare.Path.Zone.LoadBalancer {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingLoadBalancerComponentsSchemasSingleResponse {
        try await self.contract.zones.loadBalancers.get(zoneId: self.zoneId, loadBalancerId: self.loadBalancerId)
    }

    public func replace(
        defaultPools: [String],
        fallbackPool: String,
        name: String,
        adaptiveRouting: Cloudflare.LoadBalancingAdaptiveRouting? = nil,
        countryPools: [String: [String]]? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        locationStrategy: Cloudflare.LoadBalancingLocationStrategy? = nil,
        networks: [String]? = nil,
        poolSets: [Cloudflare.LoadBalancingPoolSet]? = nil,
        popPools: [String: [String]]? = nil,
        proxied: Bool? = nil,
        randomSteering: Cloudflare.LoadBalancingRandomSteering? = nil,
        regionPools: [String: [String]]? = nil,
        rules: [CloudflareContracts38.Zones.LoadBalancers.Request.Replace.Rules]? = nil,
        sessionAffinity: CloudflareContracts38.Zones.LoadBalancers.Request.Replace.SessionAffinity? = nil,
        sessionAffinityAttributes: Cloudflare.LoadBalancingSessionAffinityAttributes? = nil,
        sessionAffinityTtl: Int64? = nil,
        steeringPolicy: CloudflareContracts38.Zones.LoadBalancers.Request.Replace.SteeringPolicy? = nil,
        ttl: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingLoadBalancerComponentsSchemasSingleResponse {
        try await self.contract.zones.loadBalancers.replace(
            zoneId: self.zoneId,
            loadBalancerId: self.loadBalancerId,
            CloudflareContracts38.Zones.LoadBalancers.Request.Replace(
                defaultPools: defaultPools,
                fallbackPool: fallbackPool,
                name: name,
                adaptiveRouting: adaptiveRouting,
                countryPools: countryPools,
                description: description,
                enabled: enabled,
                locationStrategy: locationStrategy,
                networks: networks,
                poolSets: poolSets,
                popPools: popPools,
                proxied: proxied,
                randomSteering: randomSteering,
                regionPools: regionPools,
                rules: rules,
                sessionAffinity: sessionAffinity,
                sessionAffinityAttributes: sessionAffinityAttributes,
                sessionAffinityTtl: sessionAffinityTtl,
                steeringPolicy: steeringPolicy,
                ttl: ttl
            )
        )
    }

    public func update(
        adaptiveRouting: Cloudflare.LoadBalancingAdaptiveRouting? = nil,
        countryPools: [String: [String]]? = nil,
        defaultPools: [String]? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        fallbackPool: String? = nil,
        locationStrategy: Cloudflare.LoadBalancingLocationStrategy? = nil,
        name: String? = nil,
        networks: [String]? = nil,
        poolSets: [Cloudflare.LoadBalancingPoolSet]? = nil,
        popPools: [String: [String]]? = nil,
        proxied: Bool? = nil,
        randomSteering: Cloudflare.LoadBalancingRandomSteering? = nil,
        regionPools: [String: [String]]? = nil,
        rules: [CloudflareContracts38.Zones.LoadBalancers.Request.Update.Rules]? = nil,
        sessionAffinity: CloudflareContracts38.Zones.LoadBalancers.Request.Update.SessionAffinity? = nil,
        sessionAffinityAttributes: Cloudflare.LoadBalancingSessionAffinityAttributes? = nil,
        sessionAffinityTtl: Int64? = nil,
        steeringPolicy: CloudflareContracts38.Zones.LoadBalancers.Request.Update.SteeringPolicy? = nil,
        ttl: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingLoadBalancerComponentsSchemasSingleResponse {
        try await self.contract.zones.loadBalancers.update(
            zoneId: self.zoneId,
            loadBalancerId: self.loadBalancerId,
            CloudflareContracts38.Zones.LoadBalancers.Request.Update(
                adaptiveRouting: adaptiveRouting,
                countryPools: countryPools,
                defaultPools: defaultPools,
                description: description,
                enabled: enabled,
                fallbackPool: fallbackPool,
                locationStrategy: locationStrategy,
                name: name,
                networks: networks,
                poolSets: poolSets,
                popPools: popPools,
                proxied: proxied,
                randomSteering: randomSteering,
                regionPools: regionPools,
                rules: rules,
                sessionAffinity: sessionAffinity,
                sessionAffinityAttributes: sessionAffinityAttributes,
                sessionAffinityTtl: sessionAffinityTtl,
                steeringPolicy: steeringPolicy,
                ttl: ttl
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingComponentsSchemasIdResponse {
        try await self.contract.zones.loadBalancers.delete(zoneId: self.zoneId, loadBalancerId: self.loadBalancerId)
    }
}

extension Cloudflare.Path.Zone {
    public struct Certificate: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let certificateId: String
    }
}

extension Cloudflare.Path.Zone {
    public func certificate(_ certificateId: String) -> Cloudflare.Path.Zone.Certificate { .init(contract: contract, zoneId: zoneId, certificateId: certificateId) }
}

extension Cloudflare.Path.Zone.Certificate {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle3 {
        try await self.contract.zones.originTlsClientAuth.get(zoneId: self.zoneId, certificateId: self.certificateId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle3 {
        try await self.contract.zones.originTlsClientAuth.delete(zoneId: self.zoneId, certificateId: self.certificateId)
    }
}

extension Cloudflare.Path.Zone {
    public struct Pagerule: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let pageruleId: String
    }
}

extension Cloudflare.Path.Zone {
    public func pagerule(_ pageruleId: String) -> Cloudflare.Path.Zone.Pagerule { .init(contract: contract, zoneId: zoneId, pageruleId: pageruleId) }
}

extension Cloudflare.Path.Zone.Pagerule {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Pagerules.Reply.Get {
        try await self.contract.zones.pagerules.get(zoneId: self.zoneId, pageruleId: self.pageruleId)
    }

    public func replace(
        actions: [CloudflareContracts39.Zones.Pagerules.Request.Replace.Actions],
        targets: [Cloudflare.ZonesUrlTarget],
        priority: Int64? = nil,
        status: CloudflareContracts39.Zones.Pagerules.Request.Replace.Status? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Pagerules.Reply.Replace {
        try await self.contract.zones.pagerules.replace(
            zoneId: self.zoneId,
            pageruleId: self.pageruleId,
            CloudflareContracts39.Zones.Pagerules.Request.Replace(actions: actions, targets: targets, priority: priority, status: status)
        )
    }

    public func update(
        actions: [CloudflareContracts39.Zones.Pagerules.Request.Update.Actions]? = nil,
        priority: Int64? = nil,
        status: CloudflareContracts39.Zones.Pagerules.Request.Update.Status? = nil,
        targets: [Cloudflare.ZonesUrlTarget]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Pagerules.Reply.Update {
        try await self.contract.zones.pagerules.update(
            zoneId: self.zoneId,
            pageruleId: self.pageruleId,
            CloudflareContracts39.Zones.Pagerules.Request.Update(actions: actions, priority: priority, status: status, targets: targets)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ZonesApiResponseSingleId2 { try await self.contract.zones.pagerules.delete(zoneId: self.zoneId, pageruleId: self.pageruleId) }
}

extension Cloudflare.Path.Zone {
    public struct RateLimit: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let rateLimitId: String
    }
}

extension Cloudflare.Path.Zone {
    public func rateLimit(_ rateLimitId: String) -> Cloudflare.Path.Zone.RateLimit { .init(contract: contract, zoneId: zoneId, rateLimitId: rateLimitId) }
}

extension Cloudflare.Path.Zone.RateLimit {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) { try await self.contract.zones.rateLimits.get(zoneId: self.zoneId, rateLimitId: self.rateLimitId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(
        action: CloudflareContracts39.Zones.RateLimits.Request.Replace.Action,
        match: CloudflareContracts39.Zones.RateLimits.Request.Replace.Match,
        period: Int64,
        threshold: Double
    ) async throws(Cloudflare.Failure) {
        try await self.contract.zones.rateLimits.replace(
            zoneId: self.zoneId,
            rateLimitId: self.rateLimitId,
            CloudflareContracts39.Zones.RateLimits.Request.Replace(action: action, match: match, period: period, threshold: threshold)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Cloudflare.Failure) { try await self.contract.zones.rateLimits.delete(zoneId: self.zoneId, rateLimitId: self.rateLimitId) }
}

extension Cloudflare.Path.Zone {
    public struct Ruleset: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let rulesetId: String
    }
}

extension Cloudflare.Path.Zone {
    public func ruleset(_ rulesetId: String) -> Cloudflare.Path.Zone.Ruleset { .init(contract: contract, zoneId: zoneId, rulesetId: rulesetId) }
}

extension Cloudflare.Path.Zone.Ruleset {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.Rulesets.Reply.Get { try await self.contract.zones.rulesets.get(zoneId: self.zoneId, rulesetId: self.rulesetId) }

    public func replace(
        id: String,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        version: String,
        dryRun: Bool? = nil,
        description: String? = nil,
        name: String? = nil,
        kind: CloudflareContracts40.Zones.Rulesets.Request.Replace.Kind? = nil,
        phase: CloudflareContracts40.Zones.Rulesets.Request.Replace.Phase? = nil,
        rules: [Cloudflare.RulesetsRequestRule]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.Rulesets.Reply.Replace {
        try await self.contract.zones.rulesets.replace(
            zoneId: self.zoneId,
            rulesetId: self.rulesetId,
            CloudflareContracts40.Zones.Rulesets.Request.ReplaceQuery(dryRun: dryRun),
            CloudflareContracts40.Zones.Rulesets.Request.Replace(id: id, lastUpdated: lastUpdated, version: version, description: description, name: name, kind: kind, phase: phase, rules: rules)
        )
    }

    public func delete(dryRun: Bool? = nil) async throws(Cloudflare.Failure) {
        try await self.contract.zones.rulesets.delete(zoneId: self.zoneId, rulesetId: self.rulesetId, CloudflareContracts40.Zones.Rulesets.Request.DeleteQuery(dryRun: dryRun))
    }
}
