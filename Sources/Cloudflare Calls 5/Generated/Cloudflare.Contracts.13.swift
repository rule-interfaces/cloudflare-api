public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_19
public import Cloudflare_Contracts_20
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_5
public import Cloudflare_Types_9
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Cloudflare.Path.Account.Flagship.App.FlagKey {
    public struct Changelog: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let flagKey: String
    }
}

extension Cloudflare.Path.Account.Flagship.App.FlagKey {
    public var changelog: Cloudflare.Path.Account.Flagship.App.FlagKey.Changelog { .init(contract: contract, accountId: accountId, appId: appId, flagKey: flagKey) }
}

extension Cloudflare.Path.Account.Flagship.App.FlagKey.Changelog {
    public func list(limit: Int64? = nil, cursor: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.Flagship.Apps.Flags.Changelog.Reply.List {
        try await self.contract.accounts.flagship.apps.flags.changelog.list(
            accountId: self.accountId,
            appId: self.appId,
            flagKey: self.flagKey,
            CloudflareContracts19.Accounts.Flagship.Apps.Flags.Changelog.Request.ListQuery(limit: limit, cursor: cursor)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct Gateway: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var gateway: Cloudflare.Path.Account.Gateway { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Gateway {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayGatewayAccount { try await self.contract.accounts.gateway.get(accountId: self.accountId) }

    public func create() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayGatewayAccount { try await self.contract.accounts.gateway.create(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Gateway {
    public struct AppTypes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Gateway {
    public var appTypes: Cloudflare.Path.Account.Gateway.AppTypes { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Gateway.AppTypes {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection7 { try await self.contract.accounts.gateway.appTypes.list(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Gateway {
    public struct Apps: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Gateway {
    public var apps: Cloudflare.Path.Account.Gateway.Apps { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Gateway.Apps {
    public struct ReviewStatus: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Gateway.Apps {
    public var reviewStatus: Cloudflare.Path.Account.Gateway.Apps.ReviewStatus { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Gateway.Apps.ReviewStatus {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayApplicationsReviewStatusResponse {
        try await self.contract.accounts.gateway.apps.reviewStatus.get(accountId: self.accountId)
    }

    public func replace(approvedApps: [Int64], inReviewApps: [Int64], unapprovedApps: [Int64]) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayApplicationsReviewStatusResponse {
        try await self.contract.accounts.gateway.apps.reviewStatus.replace(
            accountId: self.accountId,
            CloudflareContracts20.Accounts.Gateway.Apps.ReviewStatus.Request.Replace(approvedApps: approvedApps, inReviewApps: inReviewApps, unapprovedApps: unapprovedApps)
        )
    }
}

extension Cloudflare.Path.Account.Gateway {
    public struct AuditSshSettings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Gateway {
    public var auditSshSettings: Cloudflare.Path.Account.Gateway.AuditSshSettings { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Gateway.AuditSshSettings {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse6 { try await self.contract.accounts.gateway.auditSshSettings.get(accountId: self.accountId) }

    public func replace(publicKey: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse6 {
        try await self.contract.accounts.gateway.auditSshSettings.replace(accountId: self.accountId, CloudflareContracts20.Accounts.Gateway.AuditSshSettings.Request.Replace(publicKey: publicKey))
    }
}

extension Cloudflare.Path.Account.Gateway.AuditSshSettings {
    public struct RotateSeed: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Gateway.AuditSshSettings {
    public var rotateSeed: Cloudflare.Path.Account.Gateway.AuditSshSettings.RotateSeed { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Gateway.AuditSshSettings.RotateSeed {
    public func create() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse6 {
        try await self.contract.accounts.gateway.auditSshSettings.rotateSeed.create(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Gateway {
    public struct Categories: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Gateway {
    public var categories: Cloudflare.Path.Account.Gateway.Categories { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Gateway.Categories {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection8 { try await self.contract.accounts.gateway.categories.list(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Gateway {
    public struct Certificates: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Gateway {
    public var certificates: Cloudflare.Path.Account.Gateway.Certificates { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Gateway.Certificates {
    public func list(
        keyType: CloudflareContracts20.Accounts.Gateway.Certificates.Request.ListQuery.KeyType? = nil,
        keyTypeNe: CloudflareContracts20.Accounts.Gateway.Certificates.Request.ListQuery.KeyTypeNe? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection {
        try await self.contract.accounts.gateway.certificates.list(
            accountId: self.accountId,
            CloudflareContracts20.Accounts.Gateway.Certificates.Request.ListQuery(keyType: keyType, keyTypeNe: keyTypeNe)
        )
    }

    public func create(region: String? = nil, validityPeriodDays: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse {
        try await self.contract.accounts.gateway.certificates.create(
            accountId: self.accountId,
            CloudflareContracts20.Accounts.Gateway.Certificates.Request.Create(region: region, validityPeriodDays: validityPeriodDays)
        )
    }
}

extension Cloudflare.Path.Account.Gateway {
    public struct Configuration: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Gateway {
    public var configuration: Cloudflare.Path.Account.Gateway.Configuration { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Gateway.Configuration {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayGatewayAccountConfig { try await self.contract.accounts.gateway.configuration.get(accountId: self.accountId) }

    public func replace(
        settings: CloudflareContracts20.Accounts.Gateway.Configuration.Request.Replace.Settings? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayGatewayAccountConfig {
        try await self.contract.accounts.gateway.configuration.replace(accountId: self.accountId, CloudflareContracts20.Accounts.Gateway.Configuration.Request.Replace(settings: settings))
    }

    public func update(
        settings: CloudflareContracts20.Accounts.Gateway.Configuration.Request.Update.Settings? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayGatewayAccountConfig {
        try await self.contract.accounts.gateway.configuration.update(accountId: self.accountId, CloudflareContracts20.Accounts.Gateway.Configuration.Request.Update(settings: settings))
    }
}

extension Cloudflare.Path.Account.Gateway.Configuration {
    public struct CustomCertificate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Gateway.Configuration {
    public var customCertificate: Cloudflare.Path.Account.Gateway.Configuration.CustomCertificate { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Gateway.Configuration.CustomCertificate {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayCustomCertificateSettings? {
        try await self.contract.accounts.gateway.configuration.customCertificate.get(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Gateway {
    public struct DnsDestinationIps: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Gateway {
    public var dnsDestinationIps: Cloudflare.Path.Account.Gateway.DnsDestinationIps { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Gateway.DnsDestinationIps {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection2 {
        try await self.contract.accounts.gateway.dnsDestinationIps.list(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Gateway {
    public struct EgressCidrPairs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Gateway {
    public var egressCidrPairs: Cloudflare.Path.Account.Gateway.EgressCidrPairs { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Gateway.EgressCidrPairs {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayGatewayAccountEgressCidrPairListResponse {
        try await self.contract.accounts.gateway.egressCidrPairs.list(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Gateway {
    public struct Lists: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Gateway {
    public var lists: Cloudflare.Path.Account.Gateway.Lists { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Gateway.Lists {
    public func list(
        type: CloudflareContracts20.Accounts.Gateway.Lists.Request.ListQuery.TypeValue? = nil,
        filter: [String]? = nil,
        search: String? = nil,
        orderBy: CloudflareContracts20.Accounts.Gateway.Lists.Request.ListQuery.OrderBy? = nil,
        direction: CloudflareContracts20.Accounts.Gateway.Lists.Request.ListQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection3 {
        try await self.contract.accounts.gateway.lists.list(
            accountId: self.accountId,
            CloudflareContracts20.Accounts.Gateway.Lists.Request.ListQuery(type: type, filter: filter, search: search, orderBy: orderBy, direction: direction)
        )
    }

    public func create(
        name: String,
        type: CloudflareContracts20.Accounts.Gateway.Lists.Request.Create.TypeValue,
        description: String? = nil,
        items: [CloudflareContracts20.Accounts.Gateway.Lists.Request.Create.Items]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponseWithListItems {
        try await self.contract.accounts.gateway.lists.create(
            accountId: self.accountId,
            CloudflareContracts20.Accounts.Gateway.Lists.Request.Create(name: name, type: type, description: description, items: items)
        )
    }
}

extension Cloudflare.Path.Account.Gateway.Lists {
    public struct Upload: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Gateway.Lists {
    public var upload: Cloudflare.Path.Account.Gateway.Lists.Upload { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Gateway.Lists.Upload {
    public func create(file: HTTP.Body.Multipart.File) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayCsvOperationSingleResponse {
        try await self.contract.accounts.gateway.lists.upload.create(accountId: self.accountId, CloudflareContracts20.Accounts.Gateway.Lists.Upload.Request.Create(file: file))
    }
}

extension Cloudflare.Path.Account.Gateway {
    public struct Locations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Gateway {
    public var locations: Cloudflare.Path.Account.Gateway.Locations { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Gateway.Locations {
    public func list(
        filter: [String]? = nil,
        search: String? = nil,
        orderBy: CloudflareContracts20.Accounts.Gateway.Locations.Request.ListQuery.OrderBy? = nil,
        direction: CloudflareContracts20.Accounts.Gateway.Locations.Request.ListQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection5 {
        try await self.contract.accounts.gateway.locations.list(
            accountId: self.accountId,
            CloudflareContracts20.Accounts.Gateway.Locations.Request.ListQuery(filter: filter, search: search, orderBy: orderBy, direction: direction)
        )
    }

    public func create(
        name: String,
        clientDefault: Bool? = nil,
        dns64Enabled: Bool? = nil,
        dnsDestinationIpsId: String? = nil,
        ecsSupport: Bool? = nil,
        endpoints: Cloudflare.ZeroTrustGatewayEndpoints? = nil,
        maxTtl: Cloudflare.ZeroTrustGatewayMaxTtl? = nil,
        networks: [Cloudflare.ZeroTrustGatewayIpv4Network]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse3 {
        try await self.contract.accounts.gateway.locations.create(
            accountId: self.accountId,
            CloudflareContracts20.Accounts.Gateway.Locations.Request.Create(
                name: name,
                clientDefault: clientDefault,
                dns64Enabled: dns64Enabled,
                dnsDestinationIpsId: dnsDestinationIpsId,
                ecsSupport: ecsSupport,
                endpoints: endpoints,
                maxTtl: maxTtl,
                networks: networks
            )
        )
    }
}

extension Cloudflare.Path.Account.Gateway {
    public struct Logging: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Gateway {
    public var logging: Cloudflare.Path.Account.Gateway.Logging { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Gateway.Logging {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayGatewayAccountLoggingSettingsResponse {
        try await self.contract.accounts.gateway.logging.get(accountId: self.accountId)
    }

    public func replace(
        redactPii: Bool? = nil,
        settingsByRuleType: CloudflareContracts20.Accounts.Gateway.Logging.Request.Replace.SettingsByRuleType? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayGatewayAccountLoggingSettingsResponse {
        try await self.contract.accounts.gateway.logging.replace(
            accountId: self.accountId,
            CloudflareContracts20.Accounts.Gateway.Logging.Request.Replace(redactPii: redactPii, settingsByRuleType: settingsByRuleType)
        )
    }
}

extension Cloudflare.Path.Account.Gateway {
    public struct Operations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Gateway {
    public var operations: Cloudflare.Path.Account.Gateway.Operations { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Gateway.Operations {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection4 { try await self.contract.accounts.gateway.operations.list(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Gateway {
    public struct Pacfiles: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Gateway {
    public var pacfiles: Cloudflare.Path.Account.Gateway.Pacfiles { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Gateway.Pacfiles {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection10 {
        try await self.contract.accounts.gateway.pacfiles.list(accountId: self.accountId, CloudflareContracts20.Accounts.Gateway.Pacfiles.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(contents: String, name: String, description: String? = nil, slug: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse7 {
        try await self.contract.accounts.gateway.pacfiles.create(
            accountId: self.accountId,
            CloudflareContracts20.Accounts.Gateway.Pacfiles.Request.Create(contents: contents, name: name, description: description, slug: slug)
        )
    }
}

extension Cloudflare.Path.Account.Gateway {
    public struct Profiles: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Gateway {
    public var profiles: Cloudflare.Path.Account.Gateway.Profiles { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Gateway.Profiles {
    public func list(
        filter: [String]? = nil,
        search: String? = nil,
        orderBy: CloudflareContracts20.Accounts.Gateway.Profiles.Request.ListQuery.OrderBy? = nil,
        direction: CloudflareContracts20.Accounts.Gateway.Profiles.Request.ListQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection11 {
        try await self.contract.accounts.gateway.profiles.list(
            accountId: self.accountId,
            CloudflareContracts20.Accounts.Gateway.Profiles.Request.ListQuery(filter: filter, search: search, orderBy: orderBy, direction: direction)
        )
    }

    public func create(expression: String, name: String, description: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse8 {
        try await self.contract.accounts.gateway.profiles.create(
            accountId: self.accountId,
            CloudflareContracts20.Accounts.Gateway.Profiles.Request.Create(expression: expression, name: name, description: description)
        )
    }
}

extension Cloudflare.Path.Account.Gateway {
    public struct ProxyEndpoints: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Gateway {
    public var proxyEndpoints: Cloudflare.Path.Account.Gateway.ProxyEndpoints { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Gateway.ProxyEndpoints {
    public func list(
        filter: [String]? = nil,
        search: String? = nil,
        orderBy: CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request.ListQuery.OrderBy? = nil,
        direction: CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request.ListQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection9 {
        try await self.contract.accounts.gateway.proxyEndpoints.list(
            accountId: self.accountId,
            CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request.ListQuery(filter: filter, search: search, orderBy: orderBy, direction: direction)
        )
    }

    public func create(
        name: String,
        kind: CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request.Create.Kind? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse5 {
        try await self.contract.accounts.gateway.proxyEndpoints.create(accountId: self.accountId, CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Request.Create(name: name, kind: kind))
    }
}

extension Cloudflare.Path.Account.Gateway {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Gateway {
    public var rules: Cloudflare.Path.Account.Gateway.Rules { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Gateway.Rules {
    public func list(
        filter: [String]? = nil,
        search: String? = nil,
        orderBy: CloudflareContracts20.Accounts.Gateway.Rules.Request.ListQuery.OrderBy? = nil,
        direction: CloudflareContracts20.Accounts.Gateway.Rules.Request.ListQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection6 {
        try await self.contract.accounts.gateway.rules.list(
            accountId: self.accountId,
            CloudflareContracts20.Accounts.Gateway.Rules.Request.ListQuery(filter: filter, search: search, orderBy: orderBy, direction: direction)
        )
    }

    public func create(
        action: CloudflareContracts20.Accounts.Gateway.Rules.Request.Create.Action,
        name: String,
        description: String? = nil,
        devicePosture: String? = nil,
        enabled: Bool? = nil,
        expiration: Cloudflare.ZeroTrustGatewayExpiration? = nil,
        filters: [CloudflareContracts20.Accounts.Gateway.Rules.Request.Create.Filters]? = nil,
        identity: String? = nil,
        precedence: Int64? = nil,
        ruleSettings: Cloudflare.ZeroTrustGatewayRuleSettings? = nil,
        schedule: Cloudflare.ZeroTrustGatewaySchedule? = nil,
        traffic: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse4 {
        try await self.contract.accounts.gateway.rules.create(
            accountId: self.accountId,
            CloudflareContracts20.Accounts.Gateway.Rules.Request.Create(
                action: action,
                name: name,
                description: description,
                devicePosture: devicePosture,
                enabled: enabled,
                expiration: expiration,
                filters: filters,
                identity: identity,
                precedence: precedence,
                ruleSettings: ruleSettings,
                schedule: schedule,
                traffic: traffic
            )
        )
    }

    public func update(
        _ request: [CloudflareContracts20.Accounts.Gateway.Rules.Request.UpdateAccountIdRequestBody]
    ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection6 {
        try await self.contract.accounts.gateway.rules.update(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account.Gateway.Rules {
    public struct Tenant: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Gateway.Rules {
    public var tenant: Cloudflare.Path.Account.Gateway.Rules.Tenant { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Gateway.Rules.Tenant {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection6 { try await self.contract.accounts.gateway.rules.tenant.list(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Gateway {
    public struct Certificate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let certificateId: String
    }
}

extension Cloudflare.Path.Account.Gateway {
    public func certificate(_ certificateId: String) -> Cloudflare.Path.Account.Gateway.Certificate { .init(contract: contract, accountId: accountId, certificateId: certificateId) }
}

extension Cloudflare.Path.Account.Gateway.Certificate {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse {
        try await self.contract.accounts.gateway.certificates.get(accountId: self.accountId, certificateId: self.certificateId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse {
        try await self.contract.accounts.gateway.certificates.delete(accountId: self.accountId, certificateId: self.certificateId)
    }

    public func activate() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse {
        try await self.contract.accounts.gateway.certificates.activate(accountId: self.accountId, certificateId: self.certificateId)
    }

    public func deactivate() async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse {
        try await self.contract.accounts.gateway.certificates.deactivate(accountId: self.accountId, certificateId: self.certificateId)
    }
}
