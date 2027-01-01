public import Cloudflare_Calls_1
public import Cloudflare_Calls_8
public import Cloudflare_Contracts_42
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_6
public import Cloudflare_Types_8
public import Cloudflare_Types_9
public import Coder
public import Domain
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_6570
public import IETF_RFC_9562

extension Cloudflare.Path.Zone.Ssl.CertificatePacks {
    public struct Quota: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Ssl.CertificatePacks {
    public var quota: Cloudflare.Path.Zone.Ssl.CertificatePacks.Quota { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Ssl.CertificatePacks.Quota {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificatePackQuotaResponse {
        try await self.contract.zones.ssl.certificatePacks.quota.get(zoneId: self.zoneId)
    }
}

extension Cloudflare.Path.Zone.Ssl.CertificatePacks {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let certificatePackId: String
    }
}

extension Cloudflare.Path.Zone.Ssl.CertificatePacks {
    public func callAsFunction(_ certificatePackId: String) -> Cloudflare.Path.Zone.Ssl.CertificatePacks.Item { .init(contract: contract, zoneId: zoneId, certificatePackId: certificatePackId) }
}

extension Cloudflare.Path.Zone.Ssl.CertificatePacks.Item {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificatePackResponseSingle {
        try await self.contract.zones.ssl.certificatePacks.get(zoneId: self.zoneId, certificatePackId: self.certificatePackId)
    }

    public func update(cloudflareBranding: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesAdvancedCertificatePackResponseSingle {
        try await self.contract.zones.ssl.certificatePacks.update(
            zoneId: self.zoneId,
            certificatePackId: self.certificatePackId,
            CloudflareContracts42.Zones.Ssl.CertificatePacks.Request.Update(cloudflareBranding: cloudflareBranding)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesDeleteAdvancedCertificatePackResponseSingle {
        try await self.contract.zones.ssl.certificatePacks.delete(zoneId: self.zoneId, certificatePackId: self.certificatePackId)
    }
}

extension Cloudflare.Path.Zone.Ssl {
    public struct Recommendation: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Ssl {
    public var recommendation: Cloudflare.Path.Zone.Ssl.Recommendation { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Ssl.Recommendation {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CacheApiResponseSingleId { try await self.contract.zones.ssl.recommendation.get(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.Ssl {
    public struct Universal: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Ssl {
    public var universal: Cloudflare.Path.Zone.Ssl.Universal { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Ssl.Universal {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Ssl.Universal {
    public var settings: Cloudflare.Path.Zone.Ssl.Universal.Settings { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Ssl.Universal.Settings {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesSslUniversalSettingsResponse {
        try await self.contract.zones.ssl.universal.settings.get(zoneId: self.zoneId)
    }

    public func update(enabled: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesSslUniversalSettingsResponse {
        try await self.contract.zones.ssl.universal.settings.update(zoneId: self.zoneId, CloudflareContracts42.Zones.Ssl.Universal.Settings.Request.Update(enabled: enabled))
    }
}

extension Cloudflare.Path.Zone.Ssl {
    public struct Verification: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Ssl {
    public var verification: Cloudflare.Path.Zone.Ssl.Verification { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Ssl.Verification {
    public func list(retry: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesSslVerificationResponseCollection {
        try await self.contract.zones.ssl.verification.list(zoneId: self.zoneId, CloudflareContracts42.Zones.Ssl.Verification.Request.ListQuery(retry: retry))
    }
}

extension Cloudflare.Path.Zone.Ssl.Verification {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let certificatePackId: String
    }
}

extension Cloudflare.Path.Zone.Ssl.Verification {
    public func callAsFunction(_ certificatePackId: String) -> Cloudflare.Path.Zone.Ssl.Verification.Item { .init(contract: contract, zoneId: zoneId, certificatePackId: certificatePackId) }
}

extension Cloudflare.Path.Zone.Ssl.Verification.Item {
    public func update(
        validationMethod: CloudflareContracts42.Zones.Ssl.Verification.Request.Update.ValidationMethod? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesSslValidationMethodResponseCollection {
        try await self.contract.zones.ssl.verification.update(
            zoneId: self.zoneId,
            certificatePackId: self.certificatePackId,
            CloudflareContracts42.Zones.Ssl.Verification.Request.Update(validationMethod: validationMethod)
        )
    }
}

extension Cloudflare.Path.Zone {
    public struct Stream: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var stream: Cloudflare.Path.Zone.Stream { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Stream {
    public struct Usage: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Stream {
    public var usage: Cloudflare.Path.Zone.Stream.Usage { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Stream.Usage {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        metrics: String? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        timeDelta: CloudflareContracts42.Zones.Stream.Usage.Request.ListQuery.TimeDelta? = nil,
        limit: Int64? = nil,
        filters: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.UsageAnalyticsStreamUsageResponse {
        try await self.contract.zones.stream.usage.list(
            zoneId: self.zoneId,
            CloudflareContracts42.Zones.Stream.Usage.Request.ListQuery(metrics: metrics, since: since, until: until, timeDelta: timeDelta, limit: limit, filters: filters)
        )
    }
}

extension Cloudflare.Path.Zone {
    public struct Subscription: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var subscription: Cloudflare.Path.Zone.Subscription { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Subscription {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.BillSubsZoneSubscriptionResponseSingle { try await self.contract.zones.subscription.get(zoneId: self.zoneId) }

    public func create(
        app: CloudflareContracts42.Zones.Subscription.Request.Create.App? = nil,
        componentValues: [Cloudflare.BillSubsComponentValue]? = nil,
        currency: String? = nil,
        currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        frequency: CloudflareContracts42.Zones.Subscription.Request.Create.Frequency? = nil,
        id: String? = nil,
        price: Double? = nil,
        ratePlan: Cloudflare.BillSubsRatePlan? = nil,
        state: CloudflareContracts42.Zones.Subscription.Request.Create.State? = nil,
        zone: CloudflareContracts42.Zones.Subscription.Request.Create.Zone? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsZoneSubscriptionResponseSingle {
        try await self.contract.zones.subscription.create(
            zoneId: self.zoneId,
            CloudflareContracts42.Zones.Subscription.Request.Create(
                app: app,
                componentValues: componentValues,
                currency: currency,
                currentPeriodEnd: currentPeriodEnd,
                currentPeriodStart: currentPeriodStart,
                frequency: frequency,
                id: id,
                price: price,
                ratePlan: ratePlan,
                state: state,
                zone: zone
            )
        )
    }

    public func replace(
        app: CloudflareContracts42.Zones.Subscription.Request.Replace.App? = nil,
        componentValues: [Cloudflare.BillSubsComponentValue]? = nil,
        currency: String? = nil,
        currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        frequency: CloudflareContracts42.Zones.Subscription.Request.Replace.Frequency? = nil,
        id: String? = nil,
        price: Double? = nil,
        ratePlan: Cloudflare.BillSubsRatePlan? = nil,
        state: CloudflareContracts42.Zones.Subscription.Request.Replace.State? = nil,
        zone: CloudflareContracts42.Zones.Subscription.Request.Replace.Zone? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsZoneSubscriptionResponseSingle {
        try await self.contract.zones.subscription.replace(
            zoneId: self.zoneId,
            CloudflareContracts42.Zones.Subscription.Request.Replace(
                app: app,
                componentValues: componentValues,
                currency: currency,
                currentPeriodEnd: currentPeriodEnd,
                currentPeriodStart: currentPeriodStart,
                frequency: frequency,
                id: id,
                price: price,
                ratePlan: ratePlan,
                state: state,
                zone: zone
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.Subscription.Reply.Delete { try await self.contract.zones.subscription.delete(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone {
    public struct Subscriptions: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var subscriptions: Cloudflare.Path.Zone.Subscriptions { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Subscriptions {
    public func create(
        app: CloudflareContracts42.Zones.Subscriptions.Request.Create.App? = nil,
        componentValues: [Cloudflare.BillSubsComponentValue]? = nil,
        currency: String? = nil,
        currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        frequency: CloudflareContracts42.Zones.Subscriptions.Request.Create.Frequency? = nil,
        id: String? = nil,
        price: Double? = nil,
        ratePlan: Cloudflare.BillSubsRatePlan? = nil,
        state: CloudflareContracts42.Zones.Subscriptions.Request.Create.State? = nil,
        zone: CloudflareContracts42.Zones.Subscriptions.Request.Create.Zone? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsZoneSubscriptionResponseSingle {
        try await self.contract.zones.subscriptions.create(
            zoneId: self.zoneId,
            CloudflareContracts42.Zones.Subscriptions.Request.Create(
                app: app,
                componentValues: componentValues,
                currency: currency,
                currentPeriodEnd: currentPeriodEnd,
                currentPeriodStart: currentPeriodStart,
                frequency: frequency,
                id: id,
                price: price,
                ratePlan: ratePlan,
                state: state,
                zone: zone
            )
        )
    }

    public func replace(
        app: CloudflareContracts42.Zones.Subscriptions.Request.Replace.App? = nil,
        componentValues: [Cloudflare.BillSubsComponentValue]? = nil,
        currency: String? = nil,
        currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        frequency: CloudflareContracts42.Zones.Subscriptions.Request.Replace.Frequency? = nil,
        id: String? = nil,
        price: Double? = nil,
        ratePlan: Cloudflare.BillSubsRatePlan? = nil,
        state: CloudflareContracts42.Zones.Subscriptions.Request.Replace.State? = nil,
        zone: CloudflareContracts42.Zones.Subscriptions.Request.Replace.Zone? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsZoneSubscriptionResponseSingle {
        try await self.contract.zones.subscriptions.replace(
            zoneId: self.zoneId,
            CloudflareContracts42.Zones.Subscriptions.Request.Replace(
                app: app,
                componentValues: componentValues,
                currency: currency,
                currentPeriodEnd: currentPeriodEnd,
                currentPeriodStart: currentPeriodStart,
                frequency: frequency,
                id: id,
                price: price,
                ratePlan: ratePlan,
                state: state,
                zone: zone
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.Subscriptions.Reply.Delete { try await self.contract.zones.subscriptions.delete(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone {
    public struct Tags: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var tags: Cloudflare.Path.Zone.Tags { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Tags {
    public func get(
        resourceId: String,
        resourceType: CloudflareContracts42.Zones.Tags.Request.GetQuery.ResourceType,
        accessApplicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceTaggingTaggedResourceResponseSingle {
        try await self.contract.zones.tags.get(
            zoneId: self.zoneId,
            CloudflareContracts42.Zones.Tags.Request.GetQuery(resourceId: resourceId, resourceType: resourceType, accessApplicationId: accessApplicationId)
        ).body
    }

    public func replace(
        _ headers: CloudflareContracts42.Zones.Tags.Request.ReplaceHeaders,
        _ request: Cloudflare.ResourceTaggingSetTagsRequestZoneLevel
    ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceTaggingTaggedResourceResponseSingle {
        try await self.contract.zones.tags.replace(zoneId: self.zoneId, headers, request).body
    }

    public func delete(
        resourceId: String,
        resourceType: CloudflareContracts42.Zones.Tags.Request.DeleteQuery.ResourceType,
        accessApplicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ifMatch: String? = nil
    ) async throws(Cloudflare.Failure) {
        try await self.contract.zones.tags.delete(
            zoneId: self.zoneId,
            CloudflareContracts42.Zones.Tags.Request.DeleteQuery(resourceId: resourceId, resourceType: resourceType, accessApplicationId: accessApplicationId),
            CloudflareContracts42.Zones.Tags.Request.DeleteHeaders(ifMatch: ifMatch)
        )
    }

    public func getReply(
        resourceId: String,
        resourceType: CloudflareContracts42.Zones.Tags.Request.GetQuery.ResourceType,
        accessApplicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts42.Zones.Tags.Reply.GetHeaders, Cloudflare.ResourceTaggingTaggedResourceResponseSingle> {
        try await self.contract.zones.tags.get(
            zoneId: self.zoneId,
            CloudflareContracts42.Zones.Tags.Request.GetQuery(resourceId: resourceId, resourceType: resourceType, accessApplicationId: accessApplicationId)
        )
    }

    public func replaceReply(
        _ headers: CloudflareContracts42.Zones.Tags.Request.ReplaceHeaders,
        _ request: Cloudflare.ResourceTaggingSetTagsRequestZoneLevel
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts42.Zones.Tags.Reply.ReplaceHeaders, Cloudflare.ResourceTaggingTaggedResourceResponseSingle> {
        try await self.contract.zones.tags.replace(zoneId: self.zoneId, headers, request)
    }
}

extension Cloudflare.Path.Zone {
    public struct TokenValidation: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var tokenValidation: Cloudflare.Path.Zone.TokenValidation { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.TokenValidation {
    public struct Config: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.TokenValidation {
    public var config: Cloudflare.Path.Zone.TokenValidation.Config { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.TokenValidation.Config {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Config.Reply.List {
        try await self.contract.zones.tokenValidation.config.list(zoneId: self.zoneId, CloudflareContracts42.Zones.TokenValidation.Config.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(
        credentials: Cloudflare.ApiShieldCredentialsRequest,
        description: String,
        title: String,
        tokenSources: [CloudflareContracts42.Zones.TokenValidation.Config.Request.Create.TokenSources]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Config.Reply.Create {
        try await self.contract.zones.tokenValidation.config.create(
            zoneId: self.zoneId,
            CloudflareContracts42.Zones.TokenValidation.Config.Request.Create(credentials: credentials, description: description, title: title, tokenSources: tokenSources)
        )
    }
}

extension Cloudflare.Path.Zone.TokenValidation {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.TokenValidation {
    public var rules: Cloudflare.Path.Zone.TokenValidation.Rules { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.TokenValidation.Rules {
    public func list(
        perPage: Int64? = nil,
        page: Int64? = nil,
        tokenConfiguration: [String]? = nil,
        action: CloudflareContracts42.Zones.TokenValidation.Rules.Request.ListQuery.Action? = nil,
        enabled: Bool? = nil,
        id: String? = nil,
        ruleId: String? = nil,
        host: Coder::Coder.Text<Domain::Domain>? = nil,
        hostname: Coder::Coder.Text<Domain::Domain>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Rules.Reply.List {
        try await self.contract.zones.tokenValidation.rules.list(
            zoneId: self.zoneId,
            CloudflareContracts42.Zones.TokenValidation.Rules.Request.ListQuery(
                perPage: perPage,
                page: page,
                tokenConfiguration: tokenConfiguration,
                action: action,
                enabled: enabled,
                id: id,
                ruleId: ruleId,
                host: host,
                hostname: hostname
            )
        )
    }

    public func create(
        action: CloudflareContracts42.Zones.TokenValidation.Rules.Request.Create.Action,
        description: String,
        enabled: Bool,
        expression: String,
        selector: Cloudflare.ApiShieldSelector,
        title: String
    ) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Rules.Reply.Create {
        try await self.contract.zones.tokenValidation.rules.create(
            zoneId: self.zoneId,
            CloudflareContracts42.Zones.TokenValidation.Rules.Request.Create(action: action, description: description, enabled: enabled, expression: expression, selector: selector, title: title)
        )
    }
}

extension Cloudflare.Path.Zone.TokenValidation.Rules {
    public struct Bulk: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.TokenValidation.Rules {
    public var bulk: Cloudflare.Path.Zone.TokenValidation.Rules.Bulk { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.TokenValidation.Rules.Bulk {
    public func create(_ request: [Cloudflare.ApiShieldCreateSingleRuleRequest]) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Reply.Create {
        try await self.contract.zones.tokenValidation.rules.bulk.create(zoneId: self.zoneId, request)
    }

    public func update(
        _ request: [CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Request.UpdateBody]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Rules.Bulk.Reply.Update {
        try await self.contract.zones.tokenValidation.rules.bulk.update(zoneId: self.zoneId, request)
    }
}

extension Cloudflare.Path.Zone.TokenValidation.Rules {
    public struct Preview: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.TokenValidation.Rules {
    public var preview: Cloudflare.Path.Zone.TokenValidation.Rules.Preview { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.TokenValidation.Rules.Preview {
    public func create(
        perPage: Int64? = nil,
        page: Int64? = nil,
        state: [CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Request.CreateQuery.State]? = nil,
        host: [Coder::Coder.Text<Domain::Domain>]? = nil,
        hostname: [Coder::Coder.Text<Domain::Domain>]? = nil,
        method: [CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Request.CreateQuery.Method]? = nil,
        endpoint: [Coder::Coder.Text<IETF.RFC.`6570`.Template>]? = nil,
        exclude: [Cloudflare.ApiShieldSelectorExclude]? = nil,
        include: [Cloudflare.ApiShieldSelectorInclude]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Reply.Create {
        try await self.contract.zones.tokenValidation.rules.preview.create(
            zoneId: self.zoneId,
            CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Request.CreateQuery(
                perPage: perPage,
                page: page,
                state: state,
                host: host,
                hostname: hostname,
                method: method,
                endpoint: endpoint
            ),
            CloudflareContracts42.Zones.TokenValidation.Rules.Preview.Request.Create(exclude: exclude, include: include)
        )
    }
}

extension Cloudflare.Path.Zone.TokenValidation {
    public struct ConfigStep: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let configId: String
    }
}

extension Cloudflare.Path.Zone.TokenValidation {
    public func config(_ configId: String) -> Cloudflare.Path.Zone.TokenValidation.ConfigStep { .init(contract: contract, zoneId: zoneId, configId: configId) }
}

extension Cloudflare.Path.Zone.TokenValidation.ConfigStep {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Config.Reply.Get {
        try await self.contract.zones.tokenValidation.config.get(zoneId: self.zoneId, configId: self.configId)
    }

    public func update(
        description: String? = nil,
        title: String? = nil,
        tokenSources: [CloudflareContracts42.Zones.TokenValidation.Config.Request.Update.TokenSources]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Config.Reply.Update {
        try await self.contract.zones.tokenValidation.config.update(
            zoneId: self.zoneId,
            configId: self.configId,
            CloudflareContracts42.Zones.TokenValidation.Config.Request.Update(description: description, title: title, tokenSources: tokenSources)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Config.Reply.Delete {
        try await self.contract.zones.tokenValidation.config.delete(zoneId: self.zoneId, configId: self.configId)
    }
}

extension Cloudflare.Path.Zone.TokenValidation.ConfigStep {
    public struct Credentials: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let configId: String
    }
}

extension Cloudflare.Path.Zone.TokenValidation.ConfigStep {
    public var credentials: Cloudflare.Path.Zone.TokenValidation.ConfigStep.Credentials { .init(contract: contract, zoneId: zoneId, configId: configId) }
}

extension Cloudflare.Path.Zone.TokenValidation.ConfigStep.Credentials {
    public func replace(keys: [Cloudflare.ApiShieldCredentialsJWTKeyRequest]) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Reply.Replace {
        try await self.contract.zones.tokenValidation.config.credentials.replace(
            zoneId: self.zoneId,
            configId: self.configId,
            CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Request.Replace(keys: keys)
        )
    }

    public func update(keys: [Cloudflare.ApiShieldCredentialsJWTKeyPatchRequest]) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Reply.Update {
        try await self.contract.zones.tokenValidation.config.credentials.update(
            zoneId: self.zoneId,
            configId: self.configId,
            CloudflareContracts42.Zones.TokenValidation.Config.Credentials.Request.Update(keys: keys)
        )
    }
}
