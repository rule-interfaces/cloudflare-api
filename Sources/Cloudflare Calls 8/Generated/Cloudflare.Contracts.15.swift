public import Cloudflare_Calls_1
public import Cloudflare_Contracts_37
public import Cloudflare_Contracts_38
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Cloudflare.Path.Zone.Email.Routing.Rules {
    public struct CatchAll: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Email.Routing.Rules {
    public var catchAll: Cloudflare.Path.Zone.Email.Routing.Rules.CatchAll { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Email.Routing.Rules.CatchAll {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.EmailCatchAllRuleResponseSingle { try await self.contract.zones.email.routing.rules.catchAll.get(zoneId: self.zoneId) }

    public func replace(
        actions: [Cloudflare.EmailRuleCatchallAction],
        matchers: [Cloudflare.EmailRuleCatchallMatcher],
        enabled: Bool? = nil,
        name: String? = nil,
        ownerWorkerTag: String? = nil,
        source: CloudflareContracts37.Zones.Email.Routing.Rules.CatchAll.Request.Replace.Source? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.EmailCatchAllRuleResponseSingle {
        try await self.contract.zones.email.routing.rules.catchAll.replace(
            zoneId: self.zoneId,
            CloudflareContracts37.Zones.Email.Routing.Rules.CatchAll.Request.Replace(actions: actions, matchers: matchers, enabled: enabled, name: name, ownerWorkerTag: ownerWorkerTag, source: source)
        )
    }
}

extension Cloudflare.Path.Zone.Email.Routing {
    public struct Unlock: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Email.Routing {
    public var unlock: Cloudflare.Path.Zone.Email.Routing.Unlock { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Email.Routing.Unlock {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.EmailEmailSettingsResponseSingle {
        try await self.contract.zones.email.routing.unlock.create(zoneId: self.zoneId, CloudflareContracts37.Zones.Email.Routing.Unlock.Request.Create(name: name))
    }
}

extension Cloudflare.Path.Zone.Email.Routing {
    public struct Rule: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let ruleIdentifier: String
    }
}

extension Cloudflare.Path.Zone.Email.Routing {
    public func rule(_ ruleIdentifier: String) -> Cloudflare.Path.Zone.Email.Routing.Rule { .init(contract: contract, zoneId: zoneId, ruleIdentifier: ruleIdentifier) }
}

extension Cloudflare.Path.Zone.Email.Routing.Rule {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.EmailRuleResponseSingle {
        try await self.contract.zones.email.routing.rules.get(zoneId: self.zoneId, ruleIdentifier: self.ruleIdentifier)
    }

    public func replace(
        actions: [Cloudflare.EmailRuleAction],
        matchers: [Cloudflare.EmailRuleMatcher],
        enabled: Bool? = nil,
        name: String? = nil,
        ownerWorkerTag: String? = nil,
        priority: Int64? = nil,
        source: CloudflareContracts37.Zones.Email.Routing.Rules.Request.Replace.Source? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.EmailRuleResponseSingle {
        try await self.contract.zones.email.routing.rules.replace(
            zoneId: self.zoneId,
            ruleIdentifier: self.ruleIdentifier,
            CloudflareContracts37.Zones.Email.Routing.Rules.Request.Replace(
                actions: actions,
                matchers: matchers,
                enabled: enabled,
                name: name,
                ownerWorkerTag: ownerWorkerTag,
                priority: priority,
                source: source
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.EmailRuleResponseSingle {
        try await self.contract.zones.email.routing.rules.delete(zoneId: self.zoneId, ruleIdentifier: self.ruleIdentifier)
    }
}

extension Cloudflare.Path.Zone.Email {
    public struct Sending: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Email {
    public var sending: Cloudflare.Path.Zone.Email.Sending { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Email.Sending {
    public struct Subdomains: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Email.Sending {
    public var subdomains: Cloudflare.Path.Zone.Email.Sending.Subdomains { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Email.Sending.Subdomains {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.EmailSendingSubdomainsResponseCollection { try await self.contract.zones.email.sending.subdomains.list(zoneId: self.zoneId) }

    public func create(name: String) async throws(Cloudflare.Failure) -> Cloudflare.EmailSendingSubdomainResponseSingle {
        try await self.contract.zones.email.sending.subdomains.create(zoneId: self.zoneId, CloudflareContracts37.Zones.Email.Sending.Subdomains.Request.Create(name: name))
    }
}

extension Cloudflare.Path.Zone.Email.Sending.Subdomains {
    public struct Preview: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Email.Sending.Subdomains {
    public var preview: Cloudflare.Path.Zone.Email.Sending.Subdomains.Preview { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Email.Sending.Subdomains.Preview {
    public func create(name: String) async throws(Cloudflare.Failure) -> Cloudflare.EmailSendingSubdomainPreviewResponse {
        try await self.contract.zones.email.sending.subdomains.preview.create(zoneId: self.zoneId, CloudflareContracts37.Zones.Email.Sending.Subdomains.Preview.Request.Create(name: name))
    }
}

extension Cloudflare.Path.Zone.Email.Sending {
    public struct Subdomain: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let subdomainId: String
    }
}

extension Cloudflare.Path.Zone.Email.Sending {
    public func subdomain(_ subdomainId: String) -> Cloudflare.Path.Zone.Email.Sending.Subdomain { .init(contract: contract, zoneId: zoneId, subdomainId: subdomainId) }
}

extension Cloudflare.Path.Zone.Email.Sending.Subdomain {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.EmailSendingSubdomainResponseSingle {
        try await self.contract.zones.email.sending.subdomains.get(zoneId: self.zoneId, subdomainId: self.subdomainId)
    }

    public func update(dropSuppressedRecipients: Bool? = nil, previewEnabled: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.EmailSendingSubdomainResponseSingle {
        try await self.contract.zones.email.sending.subdomains.update(
            zoneId: self.zoneId,
            subdomainId: self.subdomainId,
            CloudflareContracts37.Zones.Email.Sending.Subdomains.Request.Update(dropSuppressedRecipients: dropSuppressedRecipients, previewEnabled: previewEnabled)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.EmailApiResponseSingle {
        try await self.contract.zones.email.sending.subdomains.delete(zoneId: self.zoneId, subdomainId: self.subdomainId)
    }
}

extension Cloudflare.Path.Zone.Email.Sending.Subdomain {
    public struct Dns: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let subdomainId: String
    }
}

extension Cloudflare.Path.Zone.Email.Sending.Subdomain {
    public var dns: Cloudflare.Path.Zone.Email.Sending.Subdomain.Dns { .init(contract: contract, zoneId: zoneId, subdomainId: subdomainId) }
}

extension Cloudflare.Path.Zone.Email.Sending.Subdomain.Dns {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.EmailDnsSettingsResponseCollection {
        try await self.contract.zones.email.sending.subdomains.dns.list(zoneId: self.zoneId, subdomainId: self.subdomainId)
    }

    public func create() async throws(Cloudflare.Failure) -> Cloudflare.EmailSendingSubdomainDnsStatusResponse {
        try await self.contract.zones.email.sending.subdomains.dns.create(zoneId: self.zoneId, subdomainId: self.subdomainId)
    }
}

extension Cloudflare.Path.Zone.Email.Sending.Subdomain.Dns {
    public struct Status: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let subdomainId: String
    }
}

extension Cloudflare.Path.Zone.Email.Sending.Subdomain.Dns {
    public var status: Cloudflare.Path.Zone.Email.Sending.Subdomain.Dns.Status { .init(contract: contract, zoneId: zoneId, subdomainId: subdomainId) }
}

extension Cloudflare.Path.Zone.Email.Sending.Subdomain.Dns.Status {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.EmailSendingSubdomainDnsStatusResponse {
        try await self.contract.zones.email.sending.subdomains.dns.status.get(zoneId: self.zoneId, subdomainId: self.subdomainId)
    }
}

extension Cloudflare.Path.Zone.Email.Sending.Subdomain {
    public struct Reputation: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let subdomainId: String
    }
}

extension Cloudflare.Path.Zone.Email.Sending.Subdomain {
    public var reputation: Cloudflare.Path.Zone.Email.Sending.Subdomain.Reputation { .init(contract: contract, zoneId: zoneId, subdomainId: subdomainId) }
}

extension Cloudflare.Path.Zone.Email.Sending.Subdomain.Reputation {
    public struct Complaints: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let subdomainId: String
    }
}

extension Cloudflare.Path.Zone.Email.Sending.Subdomain.Reputation {
    public var complaints: Cloudflare.Path.Zone.Email.Sending.Subdomain.Reputation.Complaints { .init(contract: contract, zoneId: zoneId, subdomainId: subdomainId) }
}

extension Cloudflare.Path.Zone.Email.Sending.Subdomain.Reputation.Complaints {
    public func get(
        startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
    ) async throws(Cloudflare.Failure) -> Cloudflare.EmailSendingSubdomainReputationComplaintsResponse {
        try await self.contract.zones.email.sending.subdomains.reputation.complaints.get(
            zoneId: self.zoneId,
            subdomainId: self.subdomainId,
            CloudflareContracts37.Zones.Email.Sending.Subdomains.Reputation.Complaints.Request.GetQuery(startAt: startAt, endAt: endAt)
        )
    }
}

extension Cloudflare.Path.Zone {
    public struct Entitlements: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var entitlements: Cloudflare.Path.Zone.Entitlements { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Entitlements {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.EntitlementsEntitlementsResponse? { try await self.contract.zones.entitlements.list(zoneId: self.zoneId).body }

    public func listReply() async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Cloudflare.EntitlementsEntitlementsResponse?> {
        try await self.contract.zones.entitlements.list(zoneId: self.zoneId)
    }
}

extension Cloudflare.Path.Zone {
    public struct Environments: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var environments: Cloudflare.Path.Zone.Environments { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Environments {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.KaminoEnvironmentsResponse { try await self.contract.zones.environments.get(zoneId: self.zoneId) }

    public func create(environments: [Cloudflare.KaminoEnvironment]) async throws(Cloudflare.Failure) -> Cloudflare.KaminoEnvironmentsResponse {
        try await self.contract.zones.environments.create(zoneId: self.zoneId, CloudflareContracts37.Zones.Environments.Request.Create(environments: environments))
    }

    public func replace(environments: [Cloudflare.KaminoEnvironment]) async throws(Cloudflare.Failure) -> Cloudflare.KaminoEnvironmentsResponse {
        try await self.contract.zones.environments.replace(zoneId: self.zoneId, CloudflareContracts37.Zones.Environments.Request.Replace(environments: environments))
    }

    public func update(environments: [Cloudflare.KaminoEnvironment]) async throws(Cloudflare.Failure) -> Cloudflare.KaminoEnvironmentsResponse {
        try await self.contract.zones.environments.update(zoneId: self.zoneId, CloudflareContracts37.Zones.Environments.Request.Update(environments: environments))
    }
}

extension Cloudflare.Path.Zone {
    public struct Filters: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var filters: Cloudflare.Path.Zone.Filters { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Filters {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        paused: Bool? = nil,
        expression: String? = nil,
        description: String? = nil,
        ref: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        id: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterResponseCollection {
        try await self.contract.zones.filters.list(
            zoneId: self.zoneId,
            CloudflareContracts38.Zones.Filters.Request.ListQuery(paused: paused, expression: expression, description: description, ref: ref, page: page, perPage: perPage, id: id)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(_ request: [Cloudflare.FirewallFilter]) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterResponseCollection {
        try await self.contract.zones.filters.create(zoneId: self.zoneId, request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(_ request: [Cloudflare.FirewallFilterRuleUpdateRequest]) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterResponseCollection {
        try await self.contract.zones.filters.replace(zoneId: self.zoneId, request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(id: [String]) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterDeleteResponseCollection {
        try await self.contract.zones.filters.delete(zoneId: self.zoneId, CloudflareContracts38.Zones.Filters.Request.DeleteZoneIdQuery(id: id))
    }
}

extension Cloudflare.Path.Zone {
    public struct Firewall: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var firewall: Cloudflare.Path.Zone.Firewall { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Firewall {
    public struct AccessRules: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Firewall {
    public var accessRules: Cloudflare.Path.Zone.Firewall.AccessRules { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Firewall.AccessRules {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Firewall.AccessRules {
    public var rules: Cloudflare.Path.Zone.Firewall.AccessRules.Rules { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Firewall.AccessRules.Rules {
    public func list(
        mode: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery.Mode? = nil,
        configurationTarget: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery.ConfigurationTarget? = nil,
        configurationValue: String? = nil,
        notes: String? = nil,
        match: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery.Match? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallRuleCollectionResponse {
        try await self.contract.zones.firewall.accessRules.rules.list(
            zoneId: self.zoneId,
            CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.ListQuery(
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
        mode: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.Create.Mode,
        notes: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallRuleSingleResponse {
        try await self.contract.zones.firewall.accessRules.rules.create(
            zoneId: self.zoneId,
            CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.Create(configuration: configuration, mode: mode, notes: notes)
        )
    }
}

extension Cloudflare.Path.Zone.Firewall.AccessRules {
    public struct Rule: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let ruleId: String
    }
}

extension Cloudflare.Path.Zone.Firewall.AccessRules {
    public func rule(_ ruleId: String) -> Cloudflare.Path.Zone.Firewall.AccessRules.Rule { .init(contract: contract, zoneId: zoneId, ruleId: ruleId) }
}

extension Cloudflare.Path.Zone.Firewall.AccessRules.Rule {
    public func update(
        mode: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.Update.Mode? = nil,
        notes: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallRuleSingleResponse {
        try await self.contract.zones.firewall.accessRules.rules.update(
            zoneId: self.zoneId,
            ruleId: self.ruleId,
            CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.Update(mode: mode, notes: notes)
        )
    }

    public func delete(cascade: CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.Delete.Cascade? = nil) async throws(Cloudflare.Failure) -> Cloudflare.FirewallRuleSingleIdResponse {
        try await self.contract.zones.firewall.accessRules.rules.delete(
            zoneId: self.zoneId,
            ruleId: self.ruleId,
            CloudflareContracts38.Zones.Firewall.AccessRules.Rules.Request.Delete(cascade: cascade)
        )
    }
}

extension Cloudflare.Path.Zone.Firewall {
    public struct Lockdowns: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Firewall {
    public var lockdowns: Cloudflare.Path.Zone.Firewall.Lockdowns { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Firewall.Lockdowns {
    public func list(
        page: Int64? = nil,
        description: String? = nil,
        modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        ip: String? = nil,
        priority: Int64? = nil,
        uriSearch: String? = nil,
        ipRangeSearch: String? = nil,
        perPage: Int64? = nil,
        createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        descriptionSearch: String? = nil,
        ipSearch: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallZonelockdownResponseCollection {
        try await self.contract.zones.firewall.lockdowns.list(
            zoneId: self.zoneId,
            CloudflareContracts38.Zones.Firewall.Lockdowns.Request.ListQuery(
                page: page,
                description: description,
                modifiedOn: modifiedOn,
                ip: ip,
                priority: priority,
                uriSearch: uriSearch,
                ipRangeSearch: ipRangeSearch,
                perPage: perPage,
                createdOn: createdOn,
                descriptionSearch: descriptionSearch,
                ipSearch: ipSearch
            )
        )
    }

    public func create(
        configurations: [CloudflareContracts38.Zones.Firewall.Lockdowns.Request.Create.Configurations],
        urls: [String],
        description: String? = nil,
        paused: Bool? = nil,
        priority: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallZonelockdownResponseSingle {
        try await self.contract.zones.firewall.lockdowns.create(
            zoneId: self.zoneId,
            CloudflareContracts38.Zones.Firewall.Lockdowns.Request.Create(configurations: configurations, urls: urls, description: description, paused: paused, priority: priority)
        )
    }
}

extension Cloudflare.Path.Zone.Firewall {
    public struct PayloadLogging: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Firewall {
    public var payloadLogging: Cloudflare.Path.Zone.Firewall.PayloadLogging { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Firewall.PayloadLogging {
    public struct Key: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Firewall.PayloadLogging {
    public var key: Cloudflare.Path.Zone.Firewall.PayloadLogging.Key { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Firewall.PayloadLogging.Key {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.FirewallPayloadLoggingKeyResponseSingle { try await self.contract.zones.firewall.payloadLogging.key.get(zoneId: self.zoneId) }

    public func replace(publicKey: String) async throws(Cloudflare.Failure) -> Cloudflare.FirewallPayloadLoggingKeyResponseSingle {
        try await self.contract.zones.firewall.payloadLogging.key.replace(zoneId: self.zoneId, CloudflareContracts38.Zones.Firewall.PayloadLogging.Key.Request.Replace(publicKey: publicKey))
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.FirewallPayloadLoggingKeyResponseSingle {
        try await self.contract.zones.firewall.payloadLogging.key.delete(zoneId: self.zoneId)
    }
}

extension Cloudflare.Path.Zone.Firewall {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Firewall {
    public var rules: Cloudflare.Path.Zone.Firewall.Rules { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Firewall.Rules {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        description: String? = nil,
        action: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        id: String? = nil,
        paused: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterRulesResponseCollection {
        try await self.contract.zones.firewall.rules.list(
            zoneId: self.zoneId,
            CloudflareContracts38.Zones.Firewall.Rules.Request.ListQuery(description: description, action: action, page: page, perPage: perPage, id: id, paused: paused)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        action: CloudflareContracts38.Zones.Firewall.Rules.Request.Create.Action,
        filter: Cloudflare.FirewallFilter
    ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterRulesResponseCollection {
        try await self.contract.zones.firewall.rules.create(zoneId: self.zoneId, CloudflareContracts38.Zones.Firewall.Rules.Request.Create(action: action, filter: filter))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(id: String) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterRulesResponseCollection {
        try await self.contract.zones.firewall.rules.replace(zoneId: self.zoneId, CloudflareContracts38.Zones.Firewall.Rules.Request.ReplaceZoneIdRequest(id: id))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(id: String) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterRulesResponseCollection {
        try await self.contract.zones.firewall.rules.update(zoneId: self.zoneId, CloudflareContracts38.Zones.Firewall.Rules.Request.UpdateZoneIdRequest(id: id))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(id: String) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterRulesResponseCollectionDelete {
        try await self.contract.zones.firewall.rules.delete(zoneId: self.zoneId, CloudflareContracts38.Zones.Firewall.Rules.Request.DeleteZoneIdRequest(id: id))
    }
}
