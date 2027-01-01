public import Cloudflare_Calls_1
public import Cloudflare_Calls_8
public import Cloudflare_Contracts_36
public import Cloudflare_Contracts_37
public import Cloudflare_Contracts_42
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_9

extension Cloudflare.Path.Zone.TokenValidation {
    public struct Rule: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let ruleId: String
    }
}

extension Cloudflare.Path.Zone.TokenValidation {
    public func rule(_ ruleId: String) -> Cloudflare.Path.Zone.TokenValidation.Rule { .init(contract: contract, zoneId: zoneId, ruleId: ruleId) }
}

extension Cloudflare.Path.Zone.TokenValidation.Rule {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Rules.Reply.Get {
        try await self.contract.zones.tokenValidation.rules.get(zoneId: self.zoneId, ruleId: self.ruleId)
    }

    public func update(
        action: CloudflareContracts42.Zones.TokenValidation.Rules.Request.Update.Action? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        expression: String? = nil,
        selector: Cloudflare.ApiShieldSelector? = nil,
        title: String? = nil,
        position: Cloudflare.ApiShieldPosition? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Rules.Reply.Update {
        try await self.contract.zones.tokenValidation.rules.update(
            zoneId: self.zoneId,
            ruleId: self.ruleId,
            CloudflareContracts42.Zones.TokenValidation.Rules.Request.Update(
                action: action,
                description: description,
                enabled: enabled,
                expression: expression,
                selector: selector,
                title: title,
                position: position
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldApiResponseSingleObj {
        try await self.contract.zones.tokenValidation.rules.delete(zoneId: self.zoneId, ruleId: self.ruleId)
    }
}

extension Cloudflare.Path.Zone {
    public struct UrlNormalization: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var urlNormalization: Cloudflare.Path.Zone.UrlNormalization { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.UrlNormalization {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.UrlNormalization.Reply.Get { try await self.contract.zones.urlNormalization.get(zoneId: self.zoneId) }

    public func replace(
        scope: CloudflareContracts42.Zones.UrlNormalization.Request.Replace.Scope,
        type: CloudflareContracts42.Zones.UrlNormalization.Request.Replace.TypeValue
    ) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.UrlNormalization.Reply.Replace {
        try await self.contract.zones.urlNormalization.replace(zoneId: self.zoneId, CloudflareContracts42.Zones.UrlNormalization.Request.Replace(scope: scope, type: type))
    }

    public func delete() async throws(Cloudflare.Failure) { try await self.contract.zones.urlNormalization.delete(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone {
    public struct WaitingRooms: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var waitingRooms: Cloudflare.Path.Zone.WaitingRooms { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.WaitingRooms {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomResponseCollection {
        try await self.contract.zones.waitingRooms.list(zoneId: self.zoneId, CloudflareContracts42.Zones.WaitingRooms.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(
        host: String,
        name: String,
        newUsersPerMinute: Int64,
        totalActiveUsers: Int64,
        additionalRoutes: [CloudflareContracts42.Zones.WaitingRooms.Request.Create.AdditionalRoutes]? = nil,
        cookieAttributes: Cloudflare.WaitingroomCookieAttributes? = nil,
        cookieSuffix: String? = nil,
        customPageHtml: String? = nil,
        defaultTemplateLanguage: CloudflareContracts42.Zones.WaitingRooms.Request.Create.DefaultTemplateLanguage? = nil,
        description: String? = nil,
        disableSessionRenewal: Bool? = nil,
        enabledOriginCommands: [String]? = nil,
        jsonResponseEnabled: Bool? = nil,
        path: String? = nil,
        queueAll: Bool? = nil,
        queueingMethod: CloudflareContracts42.Zones.WaitingRooms.Request.Create.QueueingMethod? = nil,
        queueingStatusCode: Int64? = nil,
        sessionDuration: Int64? = nil,
        suspended: Bool? = nil,
        turnstileAction: CloudflareContracts42.Zones.WaitingRooms.Request.Create.TurnstileAction? = nil,
        turnstileMode: CloudflareContracts42.Zones.WaitingRooms.Request.Create.TurnstileMode? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomSingleResponse {
        try await self.contract.zones.waitingRooms.create(
            zoneId: self.zoneId,
            CloudflareContracts42.Zones.WaitingRooms.Request.Create(
                host: host,
                name: name,
                newUsersPerMinute: newUsersPerMinute,
                totalActiveUsers: totalActiveUsers,
                additionalRoutes: additionalRoutes,
                cookieAttributes: cookieAttributes,
                cookieSuffix: cookieSuffix,
                customPageHtml: customPageHtml,
                defaultTemplateLanguage: defaultTemplateLanguage,
                description: description,
                disableSessionRenewal: disableSessionRenewal,
                enabledOriginCommands: enabledOriginCommands,
                jsonResponseEnabled: jsonResponseEnabled,
                path: path,
                queueAll: queueAll,
                queueingMethod: queueingMethod,
                queueingStatusCode: queueingStatusCode,
                sessionDuration: sessionDuration,
                suspended: suspended,
                turnstileAction: turnstileAction,
                turnstileMode: turnstileMode
            )
        )
    }
}

extension Cloudflare.Path.Zone.WaitingRooms {
    public struct Preview: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.WaitingRooms {
    public var preview: Cloudflare.Path.Zone.WaitingRooms.Preview { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.WaitingRooms.Preview {
    public func create(customHtml: String) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomPreviewResponse {
        try await self.contract.zones.waitingRooms.preview.create(zoneId: self.zoneId, CloudflareContracts42.Zones.WaitingRooms.Preview.Request.Create(customHtml: customHtml))
    }
}

extension Cloudflare.Path.Zone.WaitingRooms {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.WaitingRooms {
    public var settings: Cloudflare.Path.Zone.WaitingRooms.Settings { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.WaitingRooms.Settings {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomZoneSettingsResponse { try await self.contract.zones.waitingRooms.settings.get(zoneId: self.zoneId) }

    public func replace(searchEngineCrawlerBypass: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomZoneSettingsResponse {
        try await self.contract.zones.waitingRooms.settings.replace(
            zoneId: self.zoneId,
            CloudflareContracts42.Zones.WaitingRooms.Settings.Request.Replace(searchEngineCrawlerBypass: searchEngineCrawlerBypass)
        )
    }

    public func update(searchEngineCrawlerBypass: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomZoneSettingsResponse {
        try await self.contract.zones.waitingRooms.settings.update(
            zoneId: self.zoneId,
            CloudflareContracts42.Zones.WaitingRooms.Settings.Request.Update(searchEngineCrawlerBypass: searchEngineCrawlerBypass)
        )
    }
}

extension Cloudflare.Path.Zone {
    public struct Web3: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var web3: Cloudflare.Path.Zone.Web3 { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Web3 {
    public struct Hostnames: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Web3 {
    public var hostnames: Cloudflare.Path.Zone.Web3.Hostnames { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Web3.Hostnames {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.Web3CollectionResponse { try await self.contract.zones.web3.hostnames.list(zoneId: self.zoneId) }

    public func create(
        name: String,
        target: CloudflareContracts42.Zones.Web3.Hostnames.Request.Create.Target,
        description: String? = nil,
        dnslink: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.Web3SingleResponse {
        try await self.contract.zones.web3.hostnames.create(
            zoneId: self.zoneId,
            CloudflareContracts42.Zones.Web3.Hostnames.Request.Create(name: name, target: target, description: description, dnslink: dnslink)
        )
    }
}

extension Cloudflare.Path.Zone.Web3 {
    public struct Hostname: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let identifier: String
    }
}

extension Cloudflare.Path.Zone.Web3 {
    public func hostname(_ identifier: String) -> Cloudflare.Path.Zone.Web3.Hostname { .init(contract: contract, zoneId: zoneId, identifier: identifier) }
}

extension Cloudflare.Path.Zone.Web3.Hostname {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.Web3SingleResponse { try await self.contract.zones.web3.hostnames.get(zoneId: self.zoneId, identifier: self.identifier) }

    public func update(description: String? = nil, dnslink: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.Web3SingleResponse {
        try await self.contract.zones.web3.hostnames.update(
            zoneId: self.zoneId,
            identifier: self.identifier,
            CloudflareContracts42.Zones.Web3.Hostnames.Request.Update(description: description, dnslink: dnslink)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.Web3ApiResponseSingleId {
        try await self.contract.zones.web3.hostnames.delete(zoneId: self.zoneId, identifier: self.identifier)
    }
}

extension Cloudflare.Path.Zone.Web3.Hostname {
    public struct IpfsUniversalPath: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let identifier: String
    }
}

extension Cloudflare.Path.Zone.Web3.Hostname {
    public var ipfsUniversalPath: Cloudflare.Path.Zone.Web3.Hostname.IpfsUniversalPath { .init(contract: contract, zoneId: zoneId, identifier: identifier) }
}

extension Cloudflare.Path.Zone.Web3.Hostname.IpfsUniversalPath {
    public struct ContentList: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let identifier: String
    }
}

extension Cloudflare.Path.Zone.Web3.Hostname.IpfsUniversalPath {
    public var contentList: Cloudflare.Path.Zone.Web3.Hostname.IpfsUniversalPath.ContentList { .init(contract: contract, zoneId: zoneId, identifier: identifier) }
}

extension Cloudflare.Path.Zone.Web3.Hostname.IpfsUniversalPath.ContentList {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.Web3ContentListDetailsResponse {
        try await self.contract.zones.web3.hostnames.ipfsUniversalPath.contentList.get(zoneId: self.zoneId, identifier: self.identifier)
    }

    public func replace(entries: [Cloudflare.Web3ContentListEntry]) async throws(Cloudflare.Failure) -> Cloudflare.Web3ContentListDetailsResponse {
        try await self.contract.zones.web3.hostnames.ipfsUniversalPath.contentList.replace(
            zoneId: self.zoneId,
            identifier: self.identifier,
            CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Request.Replace(entries: entries)
        )
    }
}

extension Cloudflare.Path.Zone.Web3.Hostname.IpfsUniversalPath.ContentList {
    public struct Entries: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let identifier: String
    }
}

extension Cloudflare.Path.Zone.Web3.Hostname.IpfsUniversalPath.ContentList {
    public var entries: Cloudflare.Path.Zone.Web3.Hostname.IpfsUniversalPath.ContentList.Entries { .init(contract: contract, zoneId: zoneId, identifier: identifier) }
}

extension Cloudflare.Path.Zone.Web3.Hostname.IpfsUniversalPath.ContentList.Entries {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.Web3ContentListEntryCollectionResponse {
        try await self.contract.zones.web3.hostnames.ipfsUniversalPath.contentList.entries.get(zoneId: self.zoneId, identifier: self.identifier)
    }

    public func create(
        content: String,
        type: CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Request.Create.TypeValue,
        description: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.Web3ContentListEntrySingleResponse {
        try await self.contract.zones.web3.hostnames.ipfsUniversalPath.contentList.entries.create(
            zoneId: self.zoneId,
            identifier: self.identifier,
            CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Request.Create(content: content, type: type, description: description)
        )
    }
}

extension Cloudflare.Path.Zone.Web3.Hostname.IpfsUniversalPath.ContentList {
    public struct ContentListEntry: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let identifier: String
        package let contentListEntryIdentifier: String
    }
}

extension Cloudflare.Path.Zone.Web3.Hostname.IpfsUniversalPath.ContentList {
    public func contentListEntry(_ contentListEntryIdentifier: String) -> Cloudflare.Path.Zone.Web3.Hostname.IpfsUniversalPath.ContentList.ContentListEntry {
        .init(contract: contract, zoneId: zoneId, identifier: identifier, contentListEntryIdentifier: contentListEntryIdentifier)
    }
}

extension Cloudflare.Path.Zone.Web3.Hostname.IpfsUniversalPath.ContentList.ContentListEntry {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.Web3ContentListEntrySingleResponse {
        try await self.contract.zones.web3.hostnames.ipfsUniversalPath.contentList.entries.get(
            zoneId: self.zoneId,
            identifier: self.identifier,
            contentListEntryIdentifier: self.contentListEntryIdentifier
        )
    }

    public func replace(
        content: String,
        type: CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Request.Replace.TypeValue,
        description: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.Web3ContentListEntrySingleResponse {
        try await self.contract.zones.web3.hostnames.ipfsUniversalPath.contentList.entries.replace(
            zoneId: self.zoneId,
            identifier: self.identifier,
            contentListEntryIdentifier: self.contentListEntryIdentifier,
            CloudflareContracts42.Zones.Web3.Hostnames.IpfsUniversalPath.ContentList.Entries.Request.Replace(content: content, type: type, description: description)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.Web3ApiResponseSingleId {
        try await self.contract.zones.web3.hostnames.ipfsUniversalPath.contentList.entries.delete(
            zoneId: self.zoneId,
            identifier: self.identifier,
            contentListEntryIdentifier: self.contentListEntryIdentifier
        )
    }
}

extension Cloudflare.Path.Zone {
    public struct Workers: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var workers: Cloudflare.Path.Zone.Workers { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Workers {
    public struct Routes: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Workers {
    public var routes: Cloudflare.Path.Zone.Workers.Routes { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Workers.Routes {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.Workers.Routes.Reply.List { try await self.contract.zones.workers.routes.list(zoneId: self.zoneId) }

    public func create(id: String, pattern: String, script: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.Workers.Routes.Reply.Create {
        try await self.contract.zones.workers.routes.create(zoneId: self.zoneId, CloudflareContracts42.Zones.Workers.Routes.Request.Create(id: id, pattern: pattern, script: script))
    }
}

extension Cloudflare.Path.Zone.Workers {
    public struct Route: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let routeId: String
    }
}

extension Cloudflare.Path.Zone.Workers {
    public func route(_ routeId: String) -> Cloudflare.Path.Zone.Workers.Route { .init(contract: contract, zoneId: zoneId, routeId: routeId) }
}

extension Cloudflare.Path.Zone.Workers.Route {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.Workers.Routes.Reply.Get {
        try await self.contract.zones.workers.routes.get(zoneId: self.zoneId, routeId: self.routeId)
    }

    public func replace(id: String, pattern: String, script: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.Workers.Routes.Reply.Replace {
        try await self.contract.zones.workers.routes.replace(
            zoneId: self.zoneId,
            routeId: self.routeId,
            CloudflareContracts42.Zones.Workers.Routes.Request.Replace(id: id, pattern: pattern, script: script)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.Workers.Routes.Reply.Delete {
        try await self.contract.zones.workers.routes.delete(zoneId: self.zoneId, routeId: self.routeId)
    }
}

extension Cloudflare.Path.Zone {
    public struct Plan: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let planIdentifier: String
    }
}

extension Cloudflare.Path.Zone {
    public func plan(_ planIdentifier: String) -> Cloudflare.Path.Zone.Plan { .init(contract: contract, zoneId: zoneId, planIdentifier: planIdentifier) }
}

extension Cloudflare.Path.Zone.Plan {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.AvailablePlans.Reply.Get {
        try await self.contract.zones.availablePlans.get(zoneId: self.zoneId, planIdentifier: self.planIdentifier)
    }
}

extension Cloudflare.Path.Zone {
    public struct ClientCertificate: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let clientCertificateId: String
    }
}

extension Cloudflare.Path.Zone {
    public func clientCertificate(_ clientCertificateId: String) -> Cloudflare.Path.Zone.ClientCertificate { .init(contract: contract, zoneId: zoneId, clientCertificateId: clientCertificateId) }
}

extension Cloudflare.Path.Zone.ClientCertificate {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseSingle {
        try await self.contract.zones.clientCertificates.get(zoneId: self.zoneId, clientCertificateId: self.clientCertificateId)
    }

    public func update(reactivate: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseSingle {
        try await self.contract.zones.clientCertificates.update(
            zoneId: self.zoneId,
            clientCertificateId: self.clientCertificateId,
            CloudflareContracts36.Zones.ClientCertificates.Request.Update(reactivate: reactivate)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesClientCertificateResponseSingle {
        try await self.contract.zones.clientCertificates.delete(zoneId: self.zoneId, clientCertificateId: self.clientCertificateId)
    }
}

extension Cloudflare.Path.Zone {
    public struct CustomCertificate: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let customCertificateId: String
    }
}

extension Cloudflare.Path.Zone {
    public func customCertificate(_ customCertificateId: String) -> Cloudflare.Path.Zone.CustomCertificate { .init(contract: contract, zoneId: zoneId, customCertificateId: customCertificateId) }
}

extension Cloudflare.Path.Zone.CustomCertificate {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle {
        try await self.contract.zones.customCertificates.get(zoneId: self.zoneId, customCertificateId: self.customCertificateId)
    }

    public func update(
        bundleMethod: CloudflareContracts37.Zones.CustomCertificates.Request.Update.BundleMethod? = nil,
        certificate: String? = nil,
        customCsrId: String? = nil,
        deploy: CloudflareContracts37.Zones.CustomCertificates.Request.Update.Deploy? = nil,
        geoRestrictions: Cloudflare.TlsCertificatesAndHostnamesGeoRestrictions? = nil,
        policy: String? = nil,
        privateKey: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle {
        try await self.contract.zones.customCertificates.update(
            zoneId: self.zoneId,
            customCertificateId: self.customCertificateId,
            CloudflareContracts37.Zones.CustomCertificates.Request.Update(
                bundleMethod: bundleMethod,
                certificate: certificate,
                customCsrId: customCsrId,
                deploy: deploy,
                geoRestrictions: geoRestrictions,
                policy: policy,
                privateKey: privateKey
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseIdOnly {
        try await self.contract.zones.customCertificates.delete(zoneId: self.zoneId, customCertificateId: self.customCertificateId)
    }
}

extension Cloudflare.Path.Zone {
    public struct CustomCsr: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let customCsrId: String
    }
}

extension Cloudflare.Path.Zone {
    public func customCsr(_ customCsrId: String) -> Cloudflare.Path.Zone.CustomCsr { .init(contract: contract, zoneId: zoneId, customCsrId: customCsrId) }
}

extension Cloudflare.Path.Zone.CustomCsr {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle {
        try await self.contract.zones.customCsrs.get(zoneId: self.zoneId, customCsrId: self.customCsrId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseIdOnly {
        try await self.contract.zones.customCsrs.delete(zoneId: self.zoneId, customCsrId: self.customCsrId)
    }
}

extension Cloudflare.Path.Zone {
    public struct CustomHostname: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let customHostnameId: String
    }
}

extension Cloudflare.Path.Zone {
    public func customHostname(_ customHostnameId: String) -> Cloudflare.Path.Zone.CustomHostname { .init(contract: contract, zoneId: zoneId, customHostnameId: customHostnameId) }
}

extension Cloudflare.Path.Zone.CustomHostname {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle {
        try await self.contract.zones.customHostnames.get(zoneId: self.zoneId, customHostnameId: self.customHostnameId)
    }

    public func update(
        customMetadata: [String: String]? = nil,
        customOriginServer: String? = nil,
        customOriginSni: String? = nil,
        ssl: CloudflareContracts37.Zones.CustomHostnames.Request.Update.Ssl? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle {
        try await self.contract.zones.customHostnames.update(
            zoneId: self.zoneId,
            customHostnameId: self.customHostnameId,
            CloudflareContracts37.Zones.CustomHostnames.Request.Update(customMetadata: customMetadata, customOriginServer: customOriginServer, customOriginSni: customOriginSni, ssl: ssl)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.CustomHostnameForAZoneDeleteCustomHostnameAndAnyIssuedSslCertificatesReply {
        try await self.contract.zones.customHostnames.delete(zoneId: self.zoneId, customHostnameId: self.customHostnameId)
    }
}

extension Cloudflare.Path.Zone.CustomHostname {
    public struct CertificatePack: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let customHostnameId: String
    }
}

extension Cloudflare.Path.Zone.CustomHostname {
    public var certificatePack: Cloudflare.Path.Zone.CustomHostname.CertificatePack { .init(contract: contract, zoneId: zoneId, customHostnameId: customHostnameId) }
}
