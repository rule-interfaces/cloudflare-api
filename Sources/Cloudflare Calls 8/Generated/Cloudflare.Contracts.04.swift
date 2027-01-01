public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_16
import Cloudflare_Contracts_18
public import Cloudflare_Contracts_19
public import Cloudflare_Contracts_22
public import Cloudflare_Contracts_23
public import Cloudflare_Contracts_24
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import Domain
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986

extension Cloudflare.Path.Account {
    public struct CustomNsStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let customNsId: Coder::Coder.Text<Domain::Domain>
    }
}

extension Cloudflare.Path.Account {
    public func customNs(_ customNsId: Coder::Coder.Text<Domain::Domain>) -> Cloudflare.Path.Account.CustomNsStep { .init(contract: contract, accountId: accountId, customNsId: customNsId) }
}

extension Cloudflare.Path.Account.CustomNsStep {
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DnsCustomNameserversEmptyResponse {
        try await self.contract.accounts.customNs.delete(accountId: self.accountId, customNsId: self.customNsId)
    }
}

extension Cloudflare.Path.Account {
    public struct CustomPage: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identifier: String
    }
}

extension Cloudflare.Path.Account {
    public func customPage(_ identifier: String) -> Cloudflare.Path.Account.CustomPage { .init(contract: contract, accountId: accountId, identifier: identifier) }
}

extension Cloudflare.Path.Account.CustomPage {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomPageResult {
        try await self.contract.accounts.customPages.get(accountId: self.accountId, identifier: self.identifier)
    }

    public func replace(
        state: CloudflareContracts16.Accounts.CustomPages.Request.Replace.State,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
    ) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomPageResult {
        try await self.contract.accounts.customPages.replace(accountId: self.accountId, identifier: self.identifier, CloudflareContracts16.Accounts.CustomPages.Request.Replace(state: state, url: url))
    }
}

extension Cloudflare.Path.Account {
    public struct Device: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let deviceId: String
    }
}

extension Cloudflare.Path.Account {
    public func device(_ deviceId: String) -> Cloudflare.Path.Account.Device { .init(contract: contract, accountId: accountId, deviceId: deviceId) }
}

extension Cloudflare.Path.Account.Device {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesDeviceResponse { try await self.contract.accounts.devices.get(accountId: self.accountId, deviceId: self.deviceId) }
}

extension Cloudflare.Path.Account.Device {
    public struct OverrideCodes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let deviceId: String
    }
}

extension Cloudflare.Path.Account.Device {
    public var overrideCodes: Cloudflare.Path.Account.Device.OverrideCodes { .init(contract: contract, accountId: accountId, deviceId: deviceId) }
}

extension Cloudflare.Path.Account.Device.OverrideCodes {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesOverrideCodesResponse {
        try await self.contract.accounts.devices.overrideCodes.get(accountId: self.accountId, deviceId: self.deviceId)
    }
}

extension Cloudflare.Path.Account {
    public struct DnsFirewallStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let dnsFirewallId: String
    }
}

extension Cloudflare.Path.Account {
    public func dnsFirewall(_ dnsFirewallId: String) -> Cloudflare.Path.Account.DnsFirewallStep { .init(contract: contract, accountId: accountId, dnsFirewallId: dnsFirewallId) }
}

extension Cloudflare.Path.Account.DnsFirewallStep {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.DnsFirewallDnsFirewallSingleResponse {
        try await self.contract.accounts.dnsFirewall.get(accountId: self.accountId, dnsFirewallId: self.dnsFirewallId)
    }

    public func update(
        attackMitigation: Cloudflare.DnsFirewallAttackMitigation? = nil,
        deprecateAnyRequests: Bool? = nil,
        ecsFallback: Bool? = nil,
        maximumCacheTtl: Int64? = nil,
        minimumCacheTtl: Int64? = nil,
        name: String? = nil,
        negativeCacheTtl: Int64? = nil,
        ratelimit: Int64? = nil,
        retries: Int64? = nil,
        upstreamIps: [CloudflareContracts19.Accounts.DnsFirewall.Request.Update.UpstreamIps]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.DnsFirewallDnsFirewallSingleResponse {
        try await self.contract.accounts.dnsFirewall.update(
            accountId: self.accountId,
            dnsFirewallId: self.dnsFirewallId,
            CloudflareContracts19.Accounts.DnsFirewall.Request.Update(
                attackMitigation: attackMitigation,
                deprecateAnyRequests: deprecateAnyRequests,
                ecsFallback: ecsFallback,
                maximumCacheTtl: maximumCacheTtl,
                minimumCacheTtl: minimumCacheTtl,
                name: name,
                negativeCacheTtl: negativeCacheTtl,
                ratelimit: ratelimit,
                retries: retries,
                upstreamIps: upstreamIps
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.DnsFirewall.Reply.Delete {
        try await self.contract.accounts.dnsFirewall.delete(accountId: self.accountId, dnsFirewallId: self.dnsFirewallId)
    }
}

extension Cloudflare.Path.Account.DnsFirewallStep {
    public struct DnsAnalytics: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let dnsFirewallId: String
    }
}

extension Cloudflare.Path.Account.DnsFirewallStep {
    public var dnsAnalytics: Cloudflare.Path.Account.DnsFirewallStep.DnsAnalytics { .init(contract: contract, accountId: accountId, dnsFirewallId: dnsFirewallId) }
}

extension Cloudflare.Path.Account.DnsFirewallStep.DnsAnalytics {
    public struct Report: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let dnsFirewallId: String
    }
}

extension Cloudflare.Path.Account.DnsFirewallStep.DnsAnalytics {
    public var report: Cloudflare.Path.Account.DnsFirewallStep.DnsAnalytics.Report { .init(contract: contract, accountId: accountId, dnsFirewallId: dnsFirewallId) }
}

extension Cloudflare.Path.Account.DnsFirewallStep.DnsAnalytics.Report {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        metrics: String? = nil,
        dimensions: String? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        limit: Int64? = nil,
        sort: String? = nil,
        filters: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Reply.Get {
        try await self.contract.accounts.dnsFirewall.dnsAnalytics.report.get(
            accountId: self.accountId,
            dnsFirewallId: self.dnsFirewallId,
            CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Request.GetQuery(
                metrics: metrics,
                dimensions: dimensions,
                since: since,
                until: until,
                limit: limit,
                sort: sort,
                filters: filters
            )
        )
    }
}

extension Cloudflare.Path.Account.DnsFirewallStep.DnsAnalytics.Report {
    public struct Bytime: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let dnsFirewallId: String
    }
}

extension Cloudflare.Path.Account.DnsFirewallStep.DnsAnalytics.Report {
    public var bytime: Cloudflare.Path.Account.DnsFirewallStep.DnsAnalytics.Report.Bytime { .init(contract: contract, accountId: accountId, dnsFirewallId: dnsFirewallId) }
}

extension Cloudflare.Path.Account.DnsFirewallStep.DnsAnalytics.Report.Bytime {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        metrics: String? = nil,
        dimensions: String? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        limit: Int64? = nil,
        sort: String? = nil,
        filters: String? = nil,
        timeDelta: CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Bytime.Request.GetQuery.TimeDelta? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Bytime.Reply.Get {
        try await self.contract.accounts.dnsFirewall.dnsAnalytics.report.bytime.get(
            accountId: self.accountId,
            dnsFirewallId: self.dnsFirewallId,
            CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Bytime.Request.GetQuery(
                metrics: metrics,
                dimensions: dimensions,
                since: since,
                until: until,
                limit: limit,
                sort: sort,
                filters: filters,
                timeDelta: timeDelta
            )
        )
    }
}

extension Cloudflare.Path.Account.DnsFirewallStep {
    public struct ReverseDns: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let dnsFirewallId: String
    }
}

extension Cloudflare.Path.Account.DnsFirewallStep {
    public var reverseDns: Cloudflare.Path.Account.DnsFirewallStep.ReverseDns { .init(contract: contract, accountId: accountId, dnsFirewallId: dnsFirewallId) }
}

extension Cloudflare.Path.Account.DnsFirewallStep.ReverseDns {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.DnsFirewallDnsFirewallReverseDnsResponse {
        try await self.contract.accounts.dnsFirewall.reverseDns.get(accountId: self.accountId, dnsFirewallId: self.dnsFirewallId)
    }

    public func update(ptr: [String: String]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.DnsFirewallDnsFirewallReverseDnsResponse {
        try await self.contract.accounts.dnsFirewall.reverseDns.update(
            accountId: self.accountId,
            dnsFirewallId: self.dnsFirewallId,
            CloudflareContracts19.Accounts.DnsFirewall.ReverseDns.Request.Update(ptr: ptr)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct Extractor: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let extractor: String
    }
}

extension Cloudflare.Path.Account {
    public func extractor(_ extractor: String) -> Cloudflare.Path.Account.Extractor { .init(contract: contract, accountId: accountId, extractor: extractor) }
}

extension Cloudflare.Path.Account.Extractor {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.FieldExtractorsSuccessResponse {
        try await self.contract.accounts.fieldExtractors.get(accountId: self.accountId, extractor: self.extractor)
    }

    public func replace(rules: [CloudflareContracts19.Accounts.FieldExtractors.Request.Replace.Rules]) async throws(Cloudflare.Failure) -> Cloudflare.FieldExtractorsSuccessResponse {
        try await self.contract.accounts.fieldExtractors.replace(accountId: self.accountId, extractor: self.extractor, CloudflareContracts19.Accounts.FieldExtractors.Request.Replace(rules: rules))
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.FieldExtractorsDeleteResponse {
        try await self.contract.accounts.fieldExtractors.delete(accountId: self.accountId, extractor: self.extractor)
    }
}

extension Cloudflare.Path.Account {
    public struct LoadBalancer: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let loadBalancerId: String
    }
}

extension Cloudflare.Path.Account {
    public func loadBalancer(_ loadBalancerId: String) -> Cloudflare.Path.Account.LoadBalancer { .init(contract: contract, accountId: accountId, loadBalancerId: loadBalancerId) }
}

extension Cloudflare.Path.Account.LoadBalancer {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingLoadBalancerComponentsSchemasSingleResponse {
        try await self.contract.accounts.loadBalancers.get(accountId: self.accountId, loadBalancerId: self.loadBalancerId)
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
        rules: [CloudflareContracts22.Accounts.LoadBalancers.Request.Replace.Rules]? = nil,
        sessionAffinity: CloudflareContracts22.Accounts.LoadBalancers.Request.Replace.SessionAffinity? = nil,
        sessionAffinityAttributes: Cloudflare.LoadBalancingSessionAffinityAttributes? = nil,
        sessionAffinityTtl: Int64? = nil,
        steeringPolicy: CloudflareContracts22.Accounts.LoadBalancers.Request.Replace.SteeringPolicy? = nil,
        ttl: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingLoadBalancerComponentsSchemasSingleResponse {
        try await self.contract.accounts.loadBalancers.replace(
            accountId: self.accountId,
            loadBalancerId: self.loadBalancerId,
            CloudflareContracts22.Accounts.LoadBalancers.Request.Replace(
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
        rules: [CloudflareContracts22.Accounts.LoadBalancers.Request.Update.Rules]? = nil,
        sessionAffinity: CloudflareContracts22.Accounts.LoadBalancers.Request.Update.SessionAffinity? = nil,
        sessionAffinityAttributes: Cloudflare.LoadBalancingSessionAffinityAttributes? = nil,
        sessionAffinityTtl: Int64? = nil,
        steeringPolicy: CloudflareContracts22.Accounts.LoadBalancers.Request.Update.SteeringPolicy? = nil,
        ttl: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingLoadBalancerComponentsSchemasSingleResponse {
        try await self.contract.accounts.loadBalancers.update(
            accountId: self.accountId,
            loadBalancerId: self.loadBalancerId,
            CloudflareContracts22.Accounts.LoadBalancers.Request.Update(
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
        try await self.contract.accounts.loadBalancers.delete(accountId: self.accountId, loadBalancerId: self.loadBalancerId)
    }
}

extension Cloudflare.Path.Account {
    public struct Member: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let memberId: String
    }
}

extension Cloudflare.Path.Account {
    public func member(_ memberId: String) -> Cloudflare.Path.Account.Member { .init(contract: contract, accountId: accountId, memberId: memberId) }
}

extension Cloudflare.Path.Account.Member {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IamSingleMemberResponseWithPolicies {
        try await self.contract.accounts.members.get(accountId: self.accountId, memberId: self.memberId)
    }

    public func replace(_ request: CloudflareContracts23.Accounts.Members.Request.ReplaceBody) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleMemberResponseWithPolicies {
        try await self.contract.accounts.members.replace(accountId: self.accountId, memberId: self.memberId, request)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.IamApiResponseSingleId { try await self.contract.accounts.members.delete(accountId: self.accountId, memberId: self.memberId) }
}

extension Cloudflare.Path.Account {
    public struct MtlsCertificate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let mtlsCertificateId: String
    }
}

extension Cloudflare.Path.Account {
    public func mtlsCertificate(_ mtlsCertificateId: String) -> Cloudflare.Path.Account.MtlsCertificate { .init(contract: contract, accountId: accountId, mtlsCertificateId: mtlsCertificateId) }
}

extension Cloudflare.Path.Account.MtlsCertificate {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle5 {
        try await self.contract.accounts.mtlsCertificates.get(accountId: self.accountId, mtlsCertificateId: self.mtlsCertificateId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle5 {
        try await self.contract.accounts.mtlsCertificates.delete(accountId: self.accountId, mtlsCertificateId: self.mtlsCertificateId)
    }
}

extension Cloudflare.Path.Account.MtlsCertificate {
    public struct Associations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let mtlsCertificateId: String
    }
}

extension Cloudflare.Path.Account.MtlsCertificate {
    public var associations: Cloudflare.Path.Account.MtlsCertificate.Associations { .init(contract: contract, accountId: accountId, mtlsCertificateId: mtlsCertificateId) }
}

extension Cloudflare.Path.Account.MtlsCertificate.Associations {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesAssociationResponseCollection {
        try await self.contract.accounts.mtlsCertificates.associations.list(accountId: self.accountId, mtlsCertificateId: self.mtlsCertificateId)
    }
}

extension Cloudflare.Path.Account {
    public struct OauthClient: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let oauthClientId: String
    }
}

extension Cloudflare.Path.Account {
    public func oauthClient(_ oauthClientId: String) -> Cloudflare.Path.Account.OauthClient { .init(contract: contract, accountId: accountId, oauthClientId: oauthClientId) }
}

extension Cloudflare.Path.Account.OauthClient {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IamSingleOauthClientResponse {
        try await self.contract.accounts.oauthClients.get(accountId: self.accountId, oauthClientId: self.oauthClientId)
    }

    public func update(
        allowedCorsOrigins: [String]? = nil,
        clientName: String? = nil,
        clientUri: String? = nil,
        grantTypes: [CloudflareContracts23.Accounts.OauthClients.Request.Update.GrantTypes]? = nil,
        logoUri: String? = nil,
        optionalScopes: [String]? = nil,
        policyUri: String? = nil,
        postLogoutRedirectUris: [String]? = nil,
        redirectUris: [String]? = nil,
        responseTypes: [CloudflareContracts23.Accounts.OauthClients.Request.Update.ResponseTypes]? = nil,
        scopes: [String]? = nil,
        tokenEndpointAuthMethod: CloudflareContracts23.Accounts.OauthClients.Request.Update.TokenEndpointAuthMethod? = nil,
        tosUri: String? = nil,
        visibility: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleOauthClientResponse {
        try await self.contract.accounts.oauthClients.update(
            accountId: self.accountId,
            oauthClientId: self.oauthClientId,
            CloudflareContracts23.Accounts.OauthClients.Request.Update(
                allowedCorsOrigins: allowedCorsOrigins,
                clientName: clientName,
                clientUri: clientUri,
                grantTypes: grantTypes,
                logoUri: logoUri,
                optionalScopes: optionalScopes,
                policyUri: policyUri,
                postLogoutRedirectUris: postLogoutRedirectUris,
                redirectUris: redirectUris,
                responseTypes: responseTypes,
                scopes: scopes,
                tokenEndpointAuthMethod: tokenEndpointAuthMethod,
                tosUri: tosUri,
                visibility: visibility
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.IamApiResponseSingleId {
        try await self.contract.accounts.oauthClients.delete(accountId: self.accountId, oauthClientId: self.oauthClientId)
    }
}

extension Cloudflare.Path.Account.OauthClient {
    public struct RotateSecret: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let oauthClientId: String
    }
}

extension Cloudflare.Path.Account.OauthClient {
    public var rotateSecret: Cloudflare.Path.Account.OauthClient.RotateSecret { .init(contract: contract, accountId: accountId, oauthClientId: oauthClientId) }
}

extension Cloudflare.Path.Account.OauthClient.RotateSecret {
    public func create() async throws(Cloudflare.Failure) -> Cloudflare.IamOauthClientRotateSecretResponse {
        try await self.contract.accounts.oauthClients.rotateSecret.create(accountId: self.accountId, oauthClientId: self.oauthClientId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.IamApiResponseSingleId {
        try await self.contract.accounts.oauthClients.rotateSecret.delete(accountId: self.accountId, oauthClientId: self.oauthClientId)
    }
}

extension Cloudflare.Path.Account {
    public struct PaymentMethod: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let paymentMethodId: String
    }
}

extension Cloudflare.Path.Account {
    public func paymentMethod(_ paymentMethodId: String) -> Cloudflare.Path.Account.PaymentMethod { .init(contract: contract, accountId: accountId, paymentMethodId: paymentMethodId) }
}

extension Cloudflare.Path.Account.PaymentMethod {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.BillSubsPaymentMethodResponseSingle {
        try await self.contract.accounts.paymentMethods.get(accountId: self.accountId, paymentMethodId: self.paymentMethodId)
    }

    public func replace(
        address: String? = nil,
        address2: String? = nil,
        bankAccountType: String? = nil,
        bankCode: String? = nil,
        bankCountry: String? = nil,
        bankName: String? = nil,
        bankRoutingNumber: String? = nil,
        cashappCashTag: String? = nil,
        city: String? = nil,
        country: String? = nil,
        default: Bool? = nil,
        deviceData: String? = nil,
        expirationDate: String? = nil,
        firstName: String? = nil,
        id: String? = nil,
        lastFour: String? = nil,
        lastName: String? = nil,
        nickName: String? = nil,
        paymentAccountEmail: String? = nil,
        paymentEmail: String? = nil,
        paymentGateway: String? = nil,
        paymentNonce: String? = nil,
        state: String? = nil,
        type: CloudflareContracts24.Accounts.PaymentMethods.Request.Replace.TypeValue? = nil,
        zipcode: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsPaymentMethodResponseSingle {
        try await self.contract.accounts.paymentMethods.replace(
            accountId: self.accountId,
            paymentMethodId: self.paymentMethodId,
            CloudflareContracts24.Accounts.PaymentMethods.Request.Replace(
                address: address,
                address2: address2,
                bankAccountType: bankAccountType,
                bankCode: bankCode,
                bankCountry: bankCountry,
                bankName: bankName,
                bankRoutingNumber: bankRoutingNumber,
                cashappCashTag: cashappCashTag,
                city: city,
                country: country,
                default: `default`,
                deviceData: deviceData,
                expirationDate: expirationDate,
                firstName: firstName,
                id: id,
                lastFour: lastFour,
                lastName: lastName,
                nickName: nickName,
                paymentAccountEmail: paymentAccountEmail,
                paymentEmail: paymentEmail,
                paymentGateway: paymentGateway,
                paymentNonce: paymentNonce,
                state: state,
                type: type,
                zipcode: zipcode
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.BillSubsApiResponseSingle? {
        try await self.contract.accounts.paymentMethods.delete(accountId: self.accountId, paymentMethodId: self.paymentMethodId).body
    }

    public func setAsDefault() async throws(Cloudflare.Failure) -> Cloudflare.BillSubsApiResponseSingle? {
        try await self.contract.accounts.paymentMethods.setAsDefault(accountId: self.accountId, paymentMethodId: self.paymentMethodId).body
    }

    public func deleteReply() async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Cloudflare.BillSubsApiResponseSingle?> {
        try await self.contract.accounts.paymentMethods.delete(accountId: self.accountId, paymentMethodId: self.paymentMethodId)
    }

    public func setAsDefaultReply() async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Cloudflare.BillSubsApiResponseSingle?> {
        try await self.contract.accounts.paymentMethods.setAsDefault(accountId: self.accountId, paymentMethodId: self.paymentMethodId)
    }
}
