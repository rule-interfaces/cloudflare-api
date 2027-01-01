public import Cloudflare_Calls_1
public import Cloudflare_Calls_8
public import Cloudflare_Contracts_39
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_14
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Zone {
    public struct OriginTlsClientAuth: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var originTlsClientAuth: Cloudflare.Path.Zone.OriginTlsClientAuth { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.OriginTlsClientAuth {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection3 {
        try await self.contract.zones.originTlsClientAuth.list(
            zoneId: self.zoneId,
            CloudflareContracts39.Zones.OriginTlsClientAuth.Request.ListQuery(page: page, perPage: perPage, limit: limit, offset: offset)
        )
    }

    public func create(certificate: String, privateKey: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle3 {
        try await self.contract.zones.originTlsClientAuth.create(zoneId: self.zoneId, CloudflareContracts39.Zones.OriginTlsClientAuth.Request.Create(certificate: certificate, privateKey: privateKey))
    }
}

extension Cloudflare.Path.Zone.OriginTlsClientAuth {
    public struct Hostnames: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.OriginTlsClientAuth {
    public var hostnames: Cloudflare.Path.Zone.OriginTlsClientAuth.Hostnames { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.OriginTlsClientAuth.Hostnames {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        status: CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Request.ListQuery.Status? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesHostnameAssocResponseCollection {
        try await self.contract.zones.originTlsClientAuth.hostnames.list(
            zoneId: self.zoneId,
            CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Request.ListQuery(page: page, perPage: perPage, status: status)
        )
    }

    public func replace(config: [Cloudflare.TlsCertificatesAndHostnamesHostnameCertidInput]) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesHostnameAopResponseCollection {
        try await self.contract.zones.originTlsClientAuth.hostnames.replace(zoneId: self.zoneId, CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Request.Replace(config: config))
    }
}

extension Cloudflare.Path.Zone.OriginTlsClientAuth.Hostnames {
    public struct Certificates: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.OriginTlsClientAuth.Hostnames {
    public var certificates: Cloudflare.Path.Zone.OriginTlsClientAuth.Hostnames.Certificates { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.OriginTlsClientAuth.Hostnames.Certificates {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection4 {
        try await self.contract.zones.originTlsClientAuth.hostnames.certificates.list(
            zoneId: self.zoneId,
            CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Certificates.Request.ListQuery(page: page, perPage: perPage, limit: limit, offset: offset)
        )
    }

    public func create(certificate: String, privateKey: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle4 {
        try await self.contract.zones.originTlsClientAuth.hostnames.certificates.create(
            zoneId: self.zoneId,
            CloudflareContracts39.Zones.OriginTlsClientAuth.Hostnames.Certificates.Request.Create(certificate: certificate, privateKey: privateKey)
        )
    }
}

extension Cloudflare.Path.Zone.OriginTlsClientAuth.Hostnames {
    public struct Certificate: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let certificateId: String
    }
}

extension Cloudflare.Path.Zone.OriginTlsClientAuth.Hostnames {
    public func certificate(_ certificateId: String) -> Cloudflare.Path.Zone.OriginTlsClientAuth.Hostnames.Certificate { .init(contract: contract, zoneId: zoneId, certificateId: certificateId) }
}

extension Cloudflare.Path.Zone.OriginTlsClientAuth.Hostnames.Certificate {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle4 {
        try await self.contract.zones.originTlsClientAuth.hostnames.certificates.get(zoneId: self.zoneId, certificateId: self.certificateId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle4 {
        try await self.contract.zones.originTlsClientAuth.hostnames.certificates.delete(zoneId: self.zoneId, certificateId: self.certificateId)
    }
}

extension Cloudflare.Path.Zone.OriginTlsClientAuth {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.OriginTlsClientAuth {
    public var settings: Cloudflare.Path.Zone.OriginTlsClientAuth.Settings { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.OriginTlsClientAuth.Settings {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesEnabledResponse { try await self.contract.zones.originTlsClientAuth.settings.get(zoneId: self.zoneId) }

    public func replace(enabled: Bool) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesEnabledResponse {
        try await self.contract.zones.originTlsClientAuth.settings.replace(zoneId: self.zoneId, CloudflareContracts39.Zones.OriginTlsClientAuth.Settings.Request.Replace(enabled: enabled))
    }
}

extension Cloudflare.Path.Zone.OriginTlsClientAuth {
    public struct Hostname: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let hostname: String
    }
}

extension Cloudflare.Path.Zone.OriginTlsClientAuth {
    public func hostname(_ hostname: String) -> Cloudflare.Path.Zone.OriginTlsClientAuth.Hostname { .init(contract: contract, zoneId: zoneId, hostname: hostname) }
}

extension Cloudflare.Path.Zone.OriginTlsClientAuth.Hostname {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesHostnameAopSingleResponse {
        try await self.contract.zones.originTlsClientAuth.hostnames.get(zoneId: self.zoneId, hostname: self.hostname)
    }
}

extension Cloudflare.Path.Zone {
    public struct PageShield: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var pageShield: Cloudflare.Path.Zone.PageShield { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.PageShield {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.PageShield.Reply.Get { try await self.contract.zones.pageShield.get(zoneId: self.zoneId) }

    public func replace(
        enabled: Bool? = nil,
        useCloudflareReportingEndpoint: Bool? = nil,
        useConnectionUrlPath: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.PageShield.Reply.Replace {
        try await self.contract.zones.pageShield.replace(
            zoneId: self.zoneId,
            CloudflareContracts39.Zones.PageShield.Request.Replace(enabled: enabled, useCloudflareReportingEndpoint: useCloudflareReportingEndpoint, useConnectionUrlPath: useConnectionUrlPath)
        )
    }
}

extension Cloudflare.Path.Zone.PageShield {
    public struct Connections: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.PageShield {
    public var connections: Cloudflare.Path.Zone.PageShield.Connections { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.PageShield.Connections {
    public func list(
        excludeUrls: String? = nil,
        urls: String? = nil,
        hosts: String? = nil,
        page: String? = nil,
        perPage: Int64? = nil,
        orderBy: CloudflareContracts39.Zones.PageShield.Connections.Request.ListQuery.OrderBy? = nil,
        direction: CloudflareContracts39.Zones.PageShield.Connections.Request.ListQuery.Direction? = nil,
        prioritizeMalicious: Bool? = nil,
        excludeCdnCgi: Bool? = nil,
        status: String? = nil,
        pageUrl: String? = nil,
        export: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ClientSideSecurityListZoneConnectionsResponse {
        try await self.contract.zones.pageShield.connections.list(
            zoneId: self.zoneId,
            CloudflareContracts39.Zones.PageShield.Connections.Request.ListQuery(
                excludeUrls: excludeUrls,
                urls: urls,
                hosts: hosts,
                page: page,
                perPage: perPage,
                orderBy: orderBy,
                direction: direction,
                prioritizeMalicious: prioritizeMalicious,
                excludeCdnCgi: excludeCdnCgi,
                status: status,
                pageUrl: pageUrl,
                export: export
            )
        )
    }
}

extension Cloudflare.Path.Zone.PageShield {
    public struct Cookies: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.PageShield {
    public var cookies: Cloudflare.Path.Zone.PageShield.Cookies { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.PageShield.Cookies {
    public func list(
        hosts: String? = nil,
        page: String? = nil,
        perPage: Int64? = nil,
        orderBy: CloudflareContracts39.Zones.PageShield.Cookies.Request.ListQuery.OrderBy? = nil,
        direction: CloudflareContracts39.Zones.PageShield.Cookies.Request.ListQuery.Direction? = nil,
        pageUrl: String? = nil,
        export: String? = nil,
        name: String? = nil,
        secure: Bool? = nil,
        httpOnly: Bool? = nil,
        sameSite: CloudflareContracts39.Zones.PageShield.Cookies.Request.ListQuery.SameSite? = nil,
        type: CloudflareContracts39.Zones.PageShield.Cookies.Request.ListQuery.TypeValue? = nil,
        path: String? = nil,
        domain: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ClientSideSecurityListZoneCookiesResponse {
        try await self.contract.zones.pageShield.cookies.list(
            zoneId: self.zoneId,
            CloudflareContracts39.Zones.PageShield.Cookies.Request.ListQuery(
                hosts: hosts,
                page: page,
                perPage: perPage,
                orderBy: orderBy,
                direction: direction,
                pageUrl: pageUrl,
                export: export,
                name: name,
                secure: secure,
                httpOnly: httpOnly,
                sameSite: sameSite,
                type: type,
                path: path,
                domain: domain
            )
        )
    }
}

extension Cloudflare.Path.Zone.PageShield {
    public struct Policies: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.PageShield {
    public var policies: Cloudflare.Path.Zone.PageShield.Policies { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.PageShield.Policies {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.ClientSideSecurityListZonePoliciesResponse { try await self.contract.zones.pageShield.policies.list(zoneId: self.zoneId) }

    public func create(
        action: CloudflareContracts39.Zones.PageShield.Policies.Request.Create.Action,
        description: String,
        enabled: Bool,
        expression: String,
        value: String
    ) async throws(Cloudflare.Failure) -> Cloudflare.ClientSideSecurityGetZonePolicyResponse {
        try await self.contract.zones.pageShield.policies.create(
            zoneId: self.zoneId,
            CloudflareContracts39.Zones.PageShield.Policies.Request.Create(action: action, description: description, enabled: enabled, expression: expression, value: value)
        )
    }
}

extension Cloudflare.Path.Zone.PageShield {
    public struct Scripts: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.PageShield {
    public var scripts: Cloudflare.Path.Zone.PageShield.Scripts { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.PageShield.Scripts {
    public func list(
        excludeUrls: String? = nil,
        urls: String? = nil,
        hosts: String? = nil,
        page: String? = nil,
        perPage: Int64? = nil,
        orderBy: CloudflareContracts39.Zones.PageShield.Scripts.Request.ListQuery.OrderBy? = nil,
        direction: CloudflareContracts39.Zones.PageShield.Scripts.Request.ListQuery.Direction? = nil,
        prioritizeMalicious: Bool? = nil,
        excludeCdnCgi: Bool? = nil,
        excludeDuplicates: Bool? = nil,
        status: String? = nil,
        pageUrl: String? = nil,
        export: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ClientSideSecurityListZoneScriptsResponse {
        try await self.contract.zones.pageShield.scripts.list(
            zoneId: self.zoneId,
            CloudflareContracts39.Zones.PageShield.Scripts.Request.ListQuery(
                excludeUrls: excludeUrls,
                urls: urls,
                hosts: hosts,
                page: page,
                perPage: perPage,
                orderBy: orderBy,
                direction: direction,
                prioritizeMalicious: prioritizeMalicious,
                excludeCdnCgi: excludeCdnCgi,
                excludeDuplicates: excludeDuplicates,
                status: status,
                pageUrl: pageUrl,
                export: export
            )
        )
    }
}

extension Cloudflare.Path.Zone.PageShield {
    public struct Connection: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let connectionId: String
    }
}

extension Cloudflare.Path.Zone.PageShield {
    public func connection(_ connectionId: String) -> Cloudflare.Path.Zone.PageShield.Connection { .init(contract: contract, zoneId: zoneId, connectionId: connectionId) }
}

extension Cloudflare.Path.Zone.PageShield.Connection {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ClientSideSecurityGetZoneConnectionResponse {
        try await self.contract.zones.pageShield.connections.get(zoneId: self.zoneId, connectionId: self.connectionId)
    }
}

extension Cloudflare.Path.Zone.PageShield {
    public struct Cookie: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let cookieId: String
    }
}

extension Cloudflare.Path.Zone.PageShield {
    public func cookie(_ cookieId: String) -> Cloudflare.Path.Zone.PageShield.Cookie { .init(contract: contract, zoneId: zoneId, cookieId: cookieId) }
}

extension Cloudflare.Path.Zone.PageShield.Cookie {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ClientSideSecurityGetZoneCookieResponse {
        try await self.contract.zones.pageShield.cookies.get(zoneId: self.zoneId, cookieId: self.cookieId)
    }
}

extension Cloudflare.Path.Zone.PageShield {
    public struct Policy: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let policyId: String
    }
}

extension Cloudflare.Path.Zone.PageShield {
    public func policy(_ policyId: String) -> Cloudflare.Path.Zone.PageShield.Policy { .init(contract: contract, zoneId: zoneId, policyId: policyId) }
}

extension Cloudflare.Path.Zone.PageShield.Policy {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ClientSideSecurityGetZonePolicyResponse {
        try await self.contract.zones.pageShield.policies.get(zoneId: self.zoneId, policyId: self.policyId)
    }

    public func replace(
        action: CloudflareContracts39.Zones.PageShield.Policies.Request.Replace.Action? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        expression: String? = nil,
        value: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ClientSideSecurityGetZonePolicyResponse {
        try await self.contract.zones.pageShield.policies.replace(
            zoneId: self.zoneId,
            policyId: self.policyId,
            CloudflareContracts39.Zones.PageShield.Policies.Request.Replace(action: action, description: description, enabled: enabled, expression: expression, value: value)
        )
    }

    public func delete() async throws(Cloudflare.Failure) { try await self.contract.zones.pageShield.policies.delete(zoneId: self.zoneId, policyId: self.policyId) }
}

extension Cloudflare.Path.Zone.PageShield {
    public struct Script: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let scriptId: String
    }
}

extension Cloudflare.Path.Zone.PageShield {
    public func script(_ scriptId: String) -> Cloudflare.Path.Zone.PageShield.Script { .init(contract: contract, zoneId: zoneId, scriptId: scriptId) }
}

extension Cloudflare.Path.Zone.PageShield.Script {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ClientSideSecurityGetZoneScriptResponse {
        try await self.contract.zones.pageShield.scripts.get(zoneId: self.zoneId, scriptId: self.scriptId)
    }
}

extension Cloudflare.Path.Zone {
    public struct Pagerules: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var pagerules: Cloudflare.Path.Zone.Pagerules { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Pagerules {
    public func list(
        order: CloudflareContracts39.Zones.Pagerules.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts39.Zones.Pagerules.Request.ListQuery.Direction? = nil,
        match: CloudflareContracts39.Zones.Pagerules.Request.ListQuery.Match? = nil,
        status: CloudflareContracts39.Zones.Pagerules.Request.ListQuery.Status? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Pagerules.Reply.List {
        try await self.contract.zones.pagerules.list(zoneId: self.zoneId, CloudflareContracts39.Zones.Pagerules.Request.ListQuery(order: order, direction: direction, match: match, status: status))
    }

    public func create(
        actions: [CloudflareContracts39.Zones.Pagerules.Request.Create.Actions],
        targets: [Cloudflare.ZonesUrlTarget],
        priority: Int64? = nil,
        status: CloudflareContracts39.Zones.Pagerules.Request.Create.Status? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Pagerules.Reply.Create {
        try await self.contract.zones.pagerules.create(
            zoneId: self.zoneId,
            CloudflareContracts39.Zones.Pagerules.Request.Create(actions: actions, targets: targets, priority: priority, status: status)
        )
    }
}

extension Cloudflare.Path.Zone.Pagerules {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Pagerules {
    public var settings: Cloudflare.Path.Zone.Pagerules.Settings { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Pagerules.Settings {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Pagerules.Settings.Reply.List { try await self.contract.zones.pagerules.settings.list(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone {
    public struct PayPerCrawl: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var payPerCrawl: Cloudflare.Path.Zone.PayPerCrawl { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.PayPerCrawl {
    public struct CanBeEnabled: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.PayPerCrawl {
    public var canBeEnabled: Cloudflare.Path.Zone.PayPerCrawl.CanBeEnabled { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.PayPerCrawl.CanBeEnabled {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlGetZoneCanBeEnabledResponse { try await self.contract.zones.payPerCrawl.canBeEnabled.get(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.PayPerCrawl {
    public struct Configuration: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.PayPerCrawl {
    public var configuration: Cloudflare.Path.Zone.PayPerCrawl.Configuration { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.PayPerCrawl.Configuration {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlGetConfigResponse { try await self.contract.zones.payPerCrawl.configuration.get(zoneId: self.zoneId) }

    public func create(
        botOverrides: [String: CloudflareContracts39.Zones.PayPerCrawl.Configuration.Request.Create.BotOverrides],
        enabled: Bool,
        priceUsdMicrocents: Int64
    ) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlGetConfigResponse {
        try await self.contract.zones.payPerCrawl.configuration.create(
            zoneId: self.zoneId,
            CloudflareContracts39.Zones.PayPerCrawl.Configuration.Request.Create(botOverrides: botOverrides, enabled: enabled, priceUsdMicrocents: priceUsdMicrocents)
        )
    }

    public func update(
        botOverrides: [String: CloudflareContracts39.Zones.PayPerCrawl.Configuration.Request.Update.BotOverrides]? = nil,
        enabled: Bool? = nil,
        priceUsdMicrocents: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlGetConfigResponse {
        try await self.contract.zones.payPerCrawl.configuration.update(
            zoneId: self.zoneId,
            CloudflareContracts39.Zones.PayPerCrawl.Configuration.Request.Update(botOverrides: botOverrides, enabled: enabled, priceUsdMicrocents: priceUsdMicrocents)
        )
    }
}

extension Cloudflare.Path.Zone {
    public struct Precursor: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var precursor: Cloudflare.Path.Zone.Precursor { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Precursor {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.PrecursorPrecursorConfigResponseBody {
        try await self.contract.zones.precursor.get(zoneId: self.zoneId, CloudflareContracts39.Zones.Precursor.Request.GetHeaders())
    }

    public func replace(
        mode: CloudflareContracts39.Zones.Precursor.Request.Replace.Mode? = nil,
        rules: [Cloudflare.PrecursorPrecursorRule]? = nil,
        showInterstitial: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PrecursorPrecursorConfigResponseBody {
        try await self.contract.zones.precursor.replace(
            zoneId: self.zoneId,
            CloudflareContracts39.Zones.Precursor.Request.ReplaceHeaders(),
            CloudflareContracts39.Zones.Precursor.Request.Replace(mode: mode, rules: rules, showInterstitial: showInterstitial)
        )
    }
}

extension Cloudflare.Path.Zone {
    public struct PurgeCache: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var purgeCache: Cloudflare.Path.Zone.PurgeCache { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.PurgeCache {
    public func create(_ request: CloudflareContracts39.Zones.PurgeCache.Request.CreateBody) async throws(Cloudflare.Failure) -> Cloudflare.CachePurgeApiResponseSingleId {
        try await self.contract.zones.purgeCache.create(zoneId: self.zoneId, request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.CachePurgeApiResponseSingleId { try await self.contract.zones.purgeCache.delete(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone {
    public struct RateLimitAnalytics: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var rateLimitAnalytics: Cloudflare.Path.Zone.RateLimitAnalytics { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.RateLimitAnalytics {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        timeDelta: Int64
    ) async throws(Cloudflare.Failure) -> Cloudflare.RlanalyticsRateLimitAnalytics {
        try await self.contract.zones.rateLimitAnalytics.get(zoneId: self.zoneId, CloudflareContracts39.Zones.RateLimitAnalytics.Request.GetQuery(since: since, until: until, timeDelta: timeDelta))
    }
}
