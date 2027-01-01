public import Cloudflare_Calls_1
public import Cloudflare_Contracts_35
public import Cloudflare_Contracts_36
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_9
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Zone.Access {
    public struct Certificate: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let certificateId: String
    }
}

extension Cloudflare.Path.Zone.Access {
    public func certificate(_ certificateId: String) -> Cloudflare.Path.Zone.Access.Certificate { .init(contract: contract, zoneId: zoneId, certificateId: certificateId) }
}

extension Cloudflare.Path.Zone.Access.Certificate {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse21 {
        try await self.contract.zones.access.certificates.get(zoneId: self.zoneId, certificateId: self.certificateId)
    }

    public func replace(associatedHostnames: [String], name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse21 {
        try await self.contract.zones.access.certificates.replace(
            zoneId: self.zoneId,
            certificateId: self.certificateId,
            CloudflareContracts35.Zones.Access.Certificates.Request.Replace(associatedHostnames: associatedHostnames, name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse3 {
        try await self.contract.zones.access.certificates.delete(zoneId: self.zoneId, certificateId: self.certificateId)
    }
}

extension Cloudflare.Path.Zone.Access {
    public struct Group: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let groupId: String
    }
}

extension Cloudflare.Path.Zone.Access {
    public func group(_ groupId: String) -> Cloudflare.Path.Zone.Access.Group { .init(contract: contract, zoneId: zoneId, groupId: groupId) }
}

extension Cloudflare.Path.Zone.Access.Group {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse18 { try await self.contract.zones.access.groups.get(zoneId: self.zoneId, groupId: self.groupId) }

    public func replace(
        include: [Cloudflare.AccessRule],
        name: String,
        exclude: [Cloudflare.AccessRule]? = nil,
        require: [Cloudflare.AccessRule]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse18 {
        try await self.contract.zones.access.groups.replace(
            zoneId: self.zoneId,
            groupId: self.groupId,
            CloudflareContracts35.Zones.Access.Groups.Request.Replace(include: include, name: name, exclude: exclude, require: require)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse { try await self.contract.zones.access.groups.delete(zoneId: self.zoneId, groupId: self.groupId) }
}

extension Cloudflare.Path.Zone.Access {
    public struct IdentityProvider: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let identityProviderId: String
    }
}

extension Cloudflare.Path.Zone.Access {
    public func identityProvider(_ identityProviderId: String) -> Cloudflare.Path.Zone.Access.IdentityProvider { .init(contract: contract, zoneId: zoneId, identityProviderId: identityProviderId) }
}

extension Cloudflare.Path.Zone.Access.IdentityProvider {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse17 {
        try await self.contract.zones.access.identityProviders.get(zoneId: self.zoneId, identityProviderId: self.identityProviderId)
    }

    public func replace(_ request: Cloudflare.AccessIdentityProviders2) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse17 {
        try await self.contract.zones.access.identityProviders.replace(zoneId: self.zoneId, identityProviderId: self.identityProviderId, request)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse {
        try await self.contract.zones.access.identityProviders.delete(zoneId: self.zoneId, identityProviderId: self.identityProviderId)
    }
}

extension Cloudflare.Path.Zone.Access {
    public struct ServiceToken: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let serviceTokenId: String
    }
}

extension Cloudflare.Path.Zone.Access {
    public func serviceToken(_ serviceTokenId: String) -> Cloudflare.Path.Zone.Access.ServiceToken { .init(contract: contract, zoneId: zoneId, serviceTokenId: serviceTokenId) }
}

extension Cloudflare.Path.Zone.Access.ServiceToken {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse19 {
        try await self.contract.zones.access.serviceTokens.get(zoneId: self.zoneId, serviceTokenId: self.serviceTokenId)
    }

    public func replace(
        clientSecretVersion: Int64? = nil,
        duration: String? = nil,
        enabled: Bool? = nil,
        name: String? = nil,
        previousClientSecretExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        tags: [String: String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse19 {
        try await self.contract.zones.access.serviceTokens.replace(
            zoneId: self.zoneId,
            serviceTokenId: self.serviceTokenId,
            CloudflareContracts35.Zones.Access.ServiceTokens.Request.Replace(
                clientSecretVersion: clientSecretVersion,
                duration: duration,
                enabled: enabled,
                name: name,
                previousClientSecretExpiresAt: previousClientSecretExpiresAt,
                tags: tags
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse19 {
        try await self.contract.zones.access.serviceTokens.delete(zoneId: self.zoneId, serviceTokenId: self.serviceTokenId)
    }
}

extension Cloudflare.Path.Zone {
    public struct Acm: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var acm: Cloudflare.Path.Zone.Acm { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Acm {
    public struct CustomTrustStore: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Acm {
    public var customTrustStore: Cloudflare.Path.Zone.Acm.CustomTrustStore { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Acm.CustomTrustStore {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseCollection {
        try await self.contract.zones.acm.customTrustStore.list(
            zoneId: self.zoneId,
            CloudflareContracts35.Zones.Acm.CustomTrustStore.Request.ListQuery(page: page, perPage: perPage, limit: limit, offset: offset)
        )
    }

    public func create(certificate: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseSingle {
        try await self.contract.zones.acm.customTrustStore.create(zoneId: self.zoneId, CloudflareContracts35.Zones.Acm.CustomTrustStore.Request.Create(certificate: certificate))
    }
}

extension Cloudflare.Path.Zone.Acm {
    public struct TotalTls: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Acm {
    public var totalTls: Cloudflare.Path.Zone.Acm.TotalTls { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Acm.TotalTls {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesTotalTlsSettingsResponse { try await self.contract.zones.acm.totalTls.get(zoneId: self.zoneId) }

    public func create(
        enabled: Bool,
        certificateAuthority: CloudflareContracts35.Zones.Acm.TotalTls.Request.Create.CertificateAuthority? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesTotalTlsSettingsResponse {
        try await self.contract.zones.acm.totalTls.create(zoneId: self.zoneId, CloudflareContracts35.Zones.Acm.TotalTls.Request.Create(enabled: enabled, certificateAuthority: certificateAuthority))
    }
}

extension Cloudflare.Path.Zone.Acm {
    public struct CustomOriginTrustStore: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let customOriginTrustStoreId: String
    }
}

extension Cloudflare.Path.Zone.Acm {
    public func customOriginTrustStore(_ customOriginTrustStoreId: String) -> Cloudflare.Path.Zone.Acm.CustomOriginTrustStore {
        .init(contract: contract, zoneId: zoneId, customOriginTrustStoreId: customOriginTrustStoreId)
    }
}

extension Cloudflare.Path.Zone.Acm.CustomOriginTrustStore {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseSingle {
        try await self.contract.zones.acm.customTrustStore.get(zoneId: self.zoneId, customOriginTrustStoreId: self.customOriginTrustStoreId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseIdOnly {
        try await self.contract.zones.acm.customTrustStore.delete(zoneId: self.zoneId, customOriginTrustStoreId: self.customOriginTrustStoreId)
    }
}

extension Cloudflare.Path.Zone {
    public struct ActivationCheck: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var activationCheck: Cloudflare.Path.Zone.ActivationCheck { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ActivationCheck {
    public func replace() async throws(Cloudflare.Failure) -> CloudflareContracts35.Zones.ActivationCheck.Reply.Replace { try await self.contract.zones.activationCheck.replace(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone {
    public struct Addressing: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var addressing: Cloudflare.Path.Zone.Addressing { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Addressing {
    public struct RegionalHostnames: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Addressing {
    public var regionalHostnames: Cloudflare.Path.Zone.Addressing.RegionalHostnames { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Addressing.RegionalHostnames {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.List {
        try await self.contract.zones.addressing.regionalHostnames.list(zoneId: self.zoneId)
    }

    public func create(hostname: String, regionKey: String, routing: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.Create {
        try await self.contract.zones.addressing.regionalHostnames.create(
            zoneId: self.zoneId,
            CloudflareContracts35.Zones.Addressing.RegionalHostnames.Request.Create(hostname: hostname, regionKey: regionKey, routing: routing)
        )
    }
}

extension Cloudflare.Path.Zone.Addressing {
    public struct Hostname: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let hostname: String
    }
}

extension Cloudflare.Path.Zone.Addressing {
    public func hostname(_ hostname: String) -> Cloudflare.Path.Zone.Addressing.Hostname { .init(contract: contract, zoneId: zoneId, hostname: hostname) }
}

extension Cloudflare.Path.Zone.Addressing.Hostname {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.Get {
        try await self.contract.zones.addressing.regionalHostnames.get(zoneId: self.zoneId, hostname: self.hostname)
    }

    public func update(regionKey: String) async throws(Cloudflare.Failure) -> CloudflareContracts35.Zones.Addressing.RegionalHostnames.Reply.Update {
        try await self.contract.zones.addressing.regionalHostnames.update(
            zoneId: self.zoneId,
            hostname: self.hostname,
            CloudflareContracts35.Zones.Addressing.RegionalHostnames.Request.Update(regionKey: regionKey)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DlsApiResponseCommon {
        try await self.contract.zones.addressing.regionalHostnames.delete(zoneId: self.zoneId, hostname: self.hostname)
    }
}

extension Cloudflare.Path.Zone {
    public struct AiAudit: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var aiAudit: Cloudflare.Path.Zone.AiAudit { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.AiAudit {
    public struct Robots: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.AiAudit {
    public var robots: Cloudflare.Path.Zone.AiAudit.Robots { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.AiAudit.Robots {
    public func get(subdomain: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts35.Zones.AiAudit.Robots.Reply.Get {
        try await self.contract.zones.aiAudit.robots.get(zoneId: self.zoneId, CloudflareContracts35.Zones.AiAudit.Robots.Request.GetQuery(subdomain: subdomain))
    }
}

extension Cloudflare.Path.Zone.AiAudit.Robots {
    public struct Bulk: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.AiAudit.Robots {
    public var bulk: Cloudflare.Path.Zone.AiAudit.Robots.Bulk { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.AiAudit.Robots.Bulk {
    public func create(_ request: [String]) async throws(Cloudflare.Failure) -> CloudflareContracts35.Zones.AiAudit.Robots.Bulk.Reply.Create {
        try await self.contract.zones.aiAudit.robots.bulk.create(zoneId: self.zoneId, request)
    }
}

extension Cloudflare.Path.Zone {
    public struct AiSecurity: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var aiSecurity: Cloudflare.Path.Zone.AiSecurity { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.AiSecurity {
    public struct CustomTopics: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.AiSecurity {
    public var customTopics: Cloudflare.Path.Zone.AiSecurity.CustomTopics { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.AiSecurity.CustomTopics {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseCustomTopics { try await self.contract.zones.aiSecurity.customTopics.get(zoneId: self.zoneId) }

    public func replace(topics: [Cloudflare.WadPublicCustomTopic]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseCustomTopics {
        try await self.contract.zones.aiSecurity.customTopics.replace(zoneId: self.zoneId, CloudflareContracts35.Zones.AiSecurity.CustomTopics.Request.Replace(topics: topics))
    }
}

extension Cloudflare.Path.Zone.AiSecurity {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.AiSecurity {
    public var settings: Cloudflare.Path.Zone.AiSecurity.Settings { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.AiSecurity.Settings {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseSettings { try await self.contract.zones.aiSecurity.settings.get(zoneId: self.zoneId) }

    public func replace(enabled: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseSettings {
        try await self.contract.zones.aiSecurity.settings.replace(zoneId: self.zoneId, CloudflareContracts35.Zones.AiSecurity.Settings.Request.Replace(enabled: enabled))
    }
}

extension Cloudflare.Path.Zone {
    public struct Analytics: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var analytics: Cloudflare.Path.Zone.Analytics { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Analytics {
    public struct Colos: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Analytics {
    public var colos: Cloudflare.Path.Zone.Analytics.Colos { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Analytics.Colos {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        until: Cloudflare.ZoneAnalyticsApiUntilForm? = nil,
        since: CloudflareContracts36.Zones.Analytics.Colos.Request.ListQuery.Since? = nil,
        continuous: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ZoneAnalyticsApiColoResponse {
        try await self.contract.zones.analytics.colos.list(zoneId: self.zoneId, CloudflareContracts36.Zones.Analytics.Colos.Request.ListQuery(until: until, since: since, continuous: continuous))
    }
}

extension Cloudflare.Path.Zone.Analytics {
    public struct Dashboard: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Analytics {
    public var dashboard: Cloudflare.Path.Zone.Analytics.Dashboard { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Analytics.Dashboard {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        until: Cloudflare.ZoneAnalyticsApiUntilForm? = nil,
        since: CloudflareContracts36.Zones.Analytics.Dashboard.Request.GetQuery.Since? = nil,
        continuous: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ZoneAnalyticsApiDashboardResponse {
        try await self.contract.zones.analytics.dashboard.get(zoneId: self.zoneId, CloudflareContracts36.Zones.Analytics.Dashboard.Request.GetQuery(until: until, since: since, continuous: continuous))
    }
}

extension Cloudflare.Path.Zone.Analytics {
    public struct Latency: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Analytics {
    public var latency: Cloudflare.Path.Zone.Analytics.Latency { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Analytics.Latency {
    public func get(bins: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ArgoAnalyticsResponseSingle {
        try await self.contract.zones.analytics.latency.get(zoneId: self.zoneId, CloudflareContracts36.Zones.Analytics.Latency.Request.GetQuery(bins: bins))
    }
}

extension Cloudflare.Path.Zone.Analytics.Latency {
    public struct Colos: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Analytics.Latency {
    public var colos: Cloudflare.Path.Zone.Analytics.Latency.Colos { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Analytics.Latency.Colos {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ArgoAnalyticsResponseSingle { try await self.contract.zones.analytics.latency.colos.get(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone {
    public struct ApiGateway: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var apiGateway: Cloudflare.Path.Zone.ApiGateway { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ApiGateway {
    public struct Configuration: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway {
    public var configuration: Cloudflare.Path.Zone.ApiGateway.Configuration { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ApiGateway.Configuration {
    public func get(normalize: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldConfigurationSingleResponse {
        try await self.contract.zones.apiGateway.configuration.get(zoneId: self.zoneId, CloudflareContracts36.Zones.ApiGateway.Configuration.Request.GetQuery(normalize: normalize))
    }

    public func replace(
        authIdCharacteristics: [CloudflareContracts36.Zones.ApiGateway.Configuration.Request.Replace.AuthIdCharacteristics],
        normalize: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldConfigurationSingleResponse {
        try await self.contract.zones.apiGateway.configuration.replace(
            zoneId: self.zoneId,
            CloudflareContracts36.Zones.ApiGateway.Configuration.Request.ReplaceQuery(normalize: normalize),
            CloudflareContracts36.Zones.ApiGateway.Configuration.Request.Replace(authIdCharacteristics: authIdCharacteristics)
        )
    }
}

extension Cloudflare.Path.Zone.ApiGateway {
    public struct Discovery: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway {
    public var discovery: Cloudflare.Path.Zone.ApiGateway.Discovery { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ApiGateway.Discovery {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldSchemaResponseDiscovery { try await self.contract.zones.apiGateway.discovery.get(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.ApiGateway.Discovery {
    public struct Operations: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Discovery {
    public var operations: Cloudflare.Path.Zone.ApiGateway.Discovery.Operations { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ApiGateway.Discovery.Operations {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        host: [String]? = nil,
        method: [String]? = nil,
        endpoint: String? = nil,
        direction: CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.ListZoneIdQuery.Direction? = nil,
        order: CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.ListZoneIdQuery.Order? = nil,
        diff: Bool? = nil,
        origin: CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.ListZoneIdQuery.Origin? = nil,
        state: CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.ListZoneIdQuery.State? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Reply.ListZoneIdQuery {
        try await self.contract.zones.apiGateway.discovery.operations.list(
            zoneId: self.zoneId,
            CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.ListZoneIdQuery(
                page: page,
                perPage: perPage,
                host: host,
                method: method,
                endpoint: endpoint,
                direction: direction,
                order: order,
                diff: diff,
                origin: origin,
                state: state
            )
        )
    }

    public func update(_ request: [String: Cloudflare.ApiShieldApiDiscoveryPatchMultipleRequestEntry]) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldPatchDiscoveriesResponse {
        try await self.contract.zones.apiGateway.discovery.operations.update(zoneId: self.zoneId, request)
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Discovery {
    public struct Discovery: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let discoveryId: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Discovery {
    public func discovery(_ discoveryId: String) -> Cloudflare.Path.Zone.ApiGateway.Discovery.Discovery { .init(contract: contract, zoneId: zoneId, discoveryId: discoveryId) }
}

extension Cloudflare.Path.Zone.ApiGateway.Discovery.Discovery {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Reply.ListZoneIdDiscoveryId {
        try await self.contract.zones.apiGateway.discovery.operations.list(zoneId: self.zoneId, discoveryId: self.discoveryId)
    }

    public func update(
        state: CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.UpdateZoneIdDiscoveryId.State? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldPatchDiscoveryResponse {
        try await self.contract.zones.apiGateway.discovery.operations.update(
            zoneId: self.zoneId,
            discoveryId: self.discoveryId,
            CloudflareContracts36.Zones.ApiGateway.Discovery.Operations.Request.UpdateZoneIdDiscoveryId(state: state)
        )
    }
}
