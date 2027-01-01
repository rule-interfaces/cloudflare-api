public import Cloudflare_Calls_1
import Cloudflare_Contracts_44
public import Cloudflare_Contracts_45
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import Coder
public import Domain
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986

extension Cloudflare.Path.Scope.Access.App {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Scope.Access.App {
    public var settings: Cloudflare.Path.Scope.Access.App.Settings { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, appId: appId) }
}

extension Cloudflare.Path.Scope.Access.App.Settings {
    public func replace(allowIframe: Bool? = nil, skipInterstitial: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponseUpdate {
        try await self.contract.access.apps.settings.replace(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            appId: self.appId,
            CloudflareContracts44.Access.Apps.Settings.Request.Replace(allowIframe: allowIframe, skipInterstitial: skipInterstitial)
        )
    }

    public func update(allowIframe: Bool? = nil, skipInterstitial: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponseUpdate {
        try await self.contract.access.apps.settings.update(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            appId: self.appId,
            CloudflareContracts44.Access.Apps.Settings.Request.Update(allowIframe: allowIframe, skipInterstitial: skipInterstitial)
        )
    }
}

extension Cloudflare.Path.Scope.Access.App {
    public struct UserPolicyChecks: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Scope.Access.App {
    public var userPolicyChecks: Cloudflare.Path.Scope.Access.App.UserPolicyChecks { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, appId: appId) }
}

extension Cloudflare.Path.Scope.Access.App.UserPolicyChecks {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessPolicyCheckResponse {
        try await self.contract.access.apps.userPolicyChecks.get(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, appId: self.appId)
    }
}

extension Cloudflare.Path.Scope.Access.App {
    public struct Policy: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let appId: String
        package let policyId: String
    }
}

extension Cloudflare.Path.Scope.Access.App {
    public func policy(_ policyId: String) -> Cloudflare.Path.Scope.Access.App.Policy {
        .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, appId: appId, policyId: policyId)
    }
}

extension Cloudflare.Path.Scope.Access.App.Policy {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse10 {
        try await self.contract.access.apps.policies.get(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, appId: self.appId, policyId: self.policyId)
    }

    public func replace(_ request: Cloudflare.AccessAppPolicyWriteRequest) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse10 {
        try await self.contract.access.apps.policies.replace(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, appId: self.appId, policyId: self.policyId, request)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse {
        try await self.contract.access.apps.policies.delete(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, appId: self.appId, policyId: self.policyId)
    }
}

extension Cloudflare.Path.Scope.Access {
    public struct Certificate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let certificateId: String
    }
}

extension Cloudflare.Path.Scope.Access {
    public func certificate(_ certificateId: String) -> Cloudflare.Path.Scope.Access.Certificate {
        .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, certificateId: certificateId)
    }
}

extension Cloudflare.Path.Scope.Access.Certificate {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse7 {
        try await self.contract.access.certificates.get(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, certificateId: self.certificateId)
    }

    public func replace(associatedHostnames: [String], name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse7 {
        try await self.contract.access.certificates.replace(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            certificateId: self.certificateId,
            CloudflareContracts44.Access.Certificates.Request.Replace(associatedHostnames: associatedHostnames, name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse3 {
        try await self.contract.access.certificates.delete(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, certificateId: self.certificateId)
    }
}

extension Cloudflare.Path.Scope.Access {
    public struct Group: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let groupId: String
    }
}

extension Cloudflare.Path.Scope.Access {
    public func group(_ groupId: String) -> Cloudflare.Path.Scope.Access.Group { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, groupId: groupId) }
}

extension Cloudflare.Path.Scope.Access.Group {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse4 {
        try await self.contract.access.groups.get(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, groupId: self.groupId)
    }

    public func replace(
        include: [Cloudflare.AccessRule],
        name: String,
        exclude: [Cloudflare.AccessRule]? = nil,
        isDefault: Bool? = nil,
        require: [Cloudflare.AccessRule]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse4 {
        try await self.contract.access.groups.replace(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            groupId: self.groupId,
            CloudflareContracts44.Access.Groups.Request.Replace(include: include, name: name, exclude: exclude, isDefault: isDefault, require: require)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse {
        try await self.contract.access.groups.delete(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, groupId: self.groupId)
    }
}

extension Cloudflare.Path.Scope.Access {
    public struct IdentityProvider: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let identityProviderId: String
    }
}

extension Cloudflare.Path.Scope.Access {
    public func identityProvider(_ identityProviderId: String) -> Cloudflare.Path.Scope.Access.IdentityProvider {
        .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, identityProviderId: identityProviderId)
    }
}

extension Cloudflare.Path.Scope.Access.IdentityProvider {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse3 {
        try await self.contract.access.identityProviders.get(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, identityProviderId: self.identityProviderId)
    }

    public func replace(_ request: Cloudflare.AccessIdentityProviders) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse3 {
        try await self.contract.access.identityProviders.replace(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, identityProviderId: self.identityProviderId, request)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse {
        try await self.contract.access.identityProviders.delete(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, identityProviderId: self.identityProviderId)
    }
}

extension Cloudflare.Path.Scope.Access {
    public struct ServiceToken: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let serviceTokenId: String
    }
}

extension Cloudflare.Path.Scope.Access {
    public func serviceToken(_ serviceTokenId: String) -> Cloudflare.Path.Scope.Access.ServiceToken {
        .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, serviceTokenId: serviceTokenId)
    }
}

extension Cloudflare.Path.Scope.Access.ServiceToken {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse2 {
        try await self.contract.access.serviceTokens.get(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, serviceTokenId: self.serviceTokenId)
    }

    public func replace(
        clientSecretVersion: Int64? = nil,
        duration: String? = nil,
        enabled: Bool? = nil,
        name: String? = nil,
        previousClientSecretExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        tags: [String: String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse2 {
        try await self.contract.access.serviceTokens.replace(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            serviceTokenId: self.serviceTokenId,
            CloudflareContracts44.Access.ServiceTokens.Request.Replace(
                clientSecretVersion: clientSecretVersion,
                duration: duration,
                enabled: enabled,
                name: name,
                previousClientSecretExpiresAt: previousClientSecretExpiresAt,
                tags: tags
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse2 {
        try await self.contract.access.serviceTokens.delete(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, serviceTokenId: self.serviceTokenId)
    }
}

extension Cloudflare.Path.Scope {
    public struct CustomCsrs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope {
    public var customCsrs: Cloudflare.Path.Scope.CustomCsrs { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.CustomCsrs {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts45.CustomCsrs.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts45.CustomCsrs.Request.ListQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseCollection2 {
        try await self.contract.customCsrs.list(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts45.CustomCsrs.Request.ListQuery(page: page, perPage: perPage, order: order, direction: direction)
        )
    }

    public func create(
        commonName: String,
        country: String,
        locality: String,
        organization: String,
        sans: [String],
        state: String,
        description: String? = nil,
        keyType: CloudflareContracts45.CustomCsrs.Request.Create.KeyType? = nil,
        name: String? = nil,
        organizationalUnit: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle2 {
        try await self.contract.customCsrs.create(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts45.CustomCsrs.Request.Create(
                commonName: commonName,
                country: country,
                locality: locality,
                organization: organization,
                sans: sans,
                state: state,
                description: description,
                keyType: keyType,
                name: name,
                organizationalUnit: organizationalUnit
            )
        )
    }
}

extension Cloudflare.Path.Scope {
    public struct CustomNs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope {
    public var customNs: Cloudflare.Path.Scope.CustomNs { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.CustomNs {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.DnsCustomNameserversAcnsResponseCollection {
        try await self.contract.customNs.list(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId)
    }

    public func create(nsName: Coder::Coder.Text<Domain::Domain>, nsSet: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.DnsCustomNameserversAcnsResponseSingle {
        try await self.contract.customNs.create(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, CloudflareContracts45.CustomNs.Request.Create(nsName: nsName, nsSet: nsSet))
    }
}

extension Cloudflare.Path.Scope {
    public struct CustomPages: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope {
    public var customPages: Cloudflare.Path.Scope.CustomPages { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.CustomPages {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomPageResultList {
        try await self.contract.customPages.list(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId)
    }
}

extension Cloudflare.Path.Scope.CustomPages {
    public struct Assets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.CustomPages {
    public var assets: Cloudflare.Path.Scope.CustomPages.Assets { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.CustomPages.Assets {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomAssetResultList {
        try await self.contract.customPages.assets.list(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts45.CustomPages.Assets.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func create(description: String, name: String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomAssetResult {
        try await self.contract.customPages.assets.create(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts45.CustomPages.Assets.Request.Create(description: description, name: name, url: url)
        )
    }
}

extension Cloudflare.Path.Scope.CustomPages {
    public struct PreviewTokens: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.CustomPages {
    public var previewTokens: Cloudflare.Path.Scope.CustomPages.PreviewTokens { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.CustomPages.PreviewTokens {
    public func create(act: String, target: String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesPreviewTokenResult {
        try await self.contract.customPages.previewTokens.create(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts45.CustomPages.PreviewTokens.Request.Create(act: act, target: target, url: url)
        )
    }
}

extension Cloudflare.Path.Scope.CustomPages {
    public struct Asset: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let assetName: String
    }
}

extension Cloudflare.Path.Scope.CustomPages {
    public func asset(_ assetName: String) -> Cloudflare.Path.Scope.CustomPages.Asset {
        .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, assetName: assetName)
    }
}

extension Cloudflare.Path.Scope.CustomPages.Asset {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomAssetResult {
        try await self.contract.customPages.assets.get(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, assetName: self.assetName)
    }

    public func replace(description: String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomAssetResult {
        try await self.contract.customPages.assets.replace(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            assetName: self.assetName,
            CloudflareContracts45.CustomPages.Assets.Request.Replace(description: description, url: url)
        )
    }

    public func delete() async throws(Cloudflare.Failure) {
        try await self.contract.customPages.assets.delete(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, assetName: self.assetName)
    }
}

extension Cloudflare.Path.Scope {
    public struct DnsRecords: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope {
    public var dnsRecords: Cloudflare.Path.Scope.DnsRecords { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.DnsRecords {
    public struct Usage: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.DnsRecords {
    public var usage: Cloudflare.Path.Scope.DnsRecords.Usage { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.DnsRecords.Usage {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseAccountUsage {
        try await self.contract.dnsRecords.usage.get(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId)
    }
}

extension Cloudflare.Path.Scope {
    public struct DnsSettings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope {
    public var dnsSettings: Cloudflare.Path.Scope.DnsSettings { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.DnsSettings {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsDnsResponseSingle {
        try await self.contract.dnsSettings.get(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId)
    }

    public func update(enforceDnsOnly: Bool? = nil, zoneDefaults: Cloudflare.DnsSettingsDnsSettingsAccountPatch? = nil) async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsDnsResponseSingle {
        try await self.contract.dnsSettings.update(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts45.DnsSettings.Request.Update(enforceDnsOnly: enforceDnsOnly, zoneDefaults: zoneDefaults)
        )
    }
}

extension Cloudflare.Path.Scope {
    public struct Email: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope {
    public var email: Cloudflare.Path.Scope.Email { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Email {
    public struct Routing: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Email {
    public var routing: Cloudflare.Path.Scope.Email.Routing { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Email.Routing {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Email.Routing {
    public var rules: Cloudflare.Path.Scope.Email.Routing.Rules { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Email.Routing.Rules {
    public func list(page: Int64? = nil, perPage: Int64? = nil, enabled: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.EmailAccountRulesResponseCollection {
        try await self.contract.email.routing.rules.list(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts45.Email.Routing.Rules.Request.ListQuery(page: page, perPage: perPage, enabled: enabled)
        )
    }
}

extension Cloudflare.Path.Scope {
    public struct Entitlements: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope {
    public var entitlements: Cloudflare.Path.Scope.Entitlements { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Entitlements {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.EntitlementsEntitlementsResponse? {
        try await self.contract.entitlements.list(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId).body
    }

    public func listReply() async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Cloudflare.EntitlementsEntitlementsResponse?> {
        try await self.contract.entitlements.list(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId)
    }
}

extension Cloudflare.Path.Scope {
    public struct Firewall: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope {
    public var firewall: Cloudflare.Path.Scope.Firewall { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Firewall {
    public struct AccessRules: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Firewall {
    public var accessRules: Cloudflare.Path.Scope.Firewall.AccessRules { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Firewall.AccessRules {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Firewall.AccessRules {
    public var rules: Cloudflare.Path.Scope.Firewall.AccessRules.Rules { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Firewall.AccessRules.Rules {
    public func list(
        mode: CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery.Mode? = nil,
        configurationTarget: CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery.ConfigurationTarget? = nil,
        configurationValue: String? = nil,
        notes: String? = nil,
        match: CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery.Match? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallResponseCollection {
        try await self.contract.firewall.accessRules.rules.list(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts45.Firewall.AccessRules.Rules.Request.ListQuery(
                mode: mode,
                configurationTarget: configurationTarget,
                configurationValue: configurationValue,
                notes: notes,
                match: match,
                page: page,
                perPage: perPage,
                order: order,
                direction: direction
            )
        )
    }

    public func create(
        configuration: Cloudflare.FirewallConfiguration,
        mode: CloudflareContracts45.Firewall.AccessRules.Rules.Request.Create.Mode,
        notes: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallResponseSingle {
        try await self.contract.firewall.accessRules.rules.create(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts45.Firewall.AccessRules.Rules.Request.Create(configuration: configuration, mode: mode, notes: notes)
        )
    }
}
