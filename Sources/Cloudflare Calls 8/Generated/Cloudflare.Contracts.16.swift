public import Cloudflare_Calls_1
public import Cloudflare_Contracts_38
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import Cloudflare_Types_9

extension Cloudflare.Path.Zone.Firewall {
    public struct UaRules: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Firewall {
    public var uaRules: Cloudflare.Path.Zone.Firewall.UaRules { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Firewall.UaRules {
    public func list(
        page: Int64? = nil,
        description: String? = nil,
        perPage: Int64? = nil,
        userAgent: String? = nil,
        paused: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFirewalluablockResponseCollection {
        try await self.contract.zones.firewall.uaRules.list(
            zoneId: self.zoneId,
            CloudflareContracts38.Zones.Firewall.UaRules.Request.ListQuery(page: page, description: description, perPage: perPage, userAgent: userAgent, paused: paused)
        )
    }

    public func create(
        configuration: Cloudflare.FirewallUaConfiguration,
        mode: CloudflareContracts38.Zones.Firewall.UaRules.Request.Create.Mode,
        description: String? = nil,
        paused: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFirewalluablockResponseSingle {
        try await self.contract.zones.firewall.uaRules.create(
            zoneId: self.zoneId,
            CloudflareContracts38.Zones.Firewall.UaRules.Request.Create(configuration: configuration, mode: mode, description: description, paused: paused)
        )
    }
}

extension Cloudflare.Path.Zone.Firewall {
    public struct Waf: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Firewall {
    public var waf: Cloudflare.Path.Zone.Firewall.Waf { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Firewall.Waf {
    public struct Overrides: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Firewall.Waf {
    public var overrides: Cloudflare.Path.Zone.Firewall.Waf.Overrides { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Firewall.Waf.Overrides {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) {
        try await self.contract.zones.firewall.waf.overrides.get(zoneId: self.zoneId, CloudflareContracts38.Zones.Firewall.Waf.Overrides.Request.GetZoneIdQuery(page: page, perPage: perPage))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(urls: [String]) async throws(Cloudflare.Failure) {
        try await self.contract.zones.firewall.waf.overrides.create(zoneId: self.zoneId, CloudflareContracts38.Zones.Firewall.Waf.Overrides.Request.Create(urls: urls))
    }
}

extension Cloudflare.Path.Zone.Firewall.Waf {
    public struct Packages: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Firewall.Waf {
    public var packages: Cloudflare.Path.Zone.Firewall.Waf.Packages { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Firewall.Waf.Packages {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: String? = nil,
        direction: CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.GetZoneIdQuery.Direction? = nil,
        match: CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.GetZoneIdQuery.Match? = nil,
        name: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallPackageResponseCollection {
        try await self.contract.zones.firewall.waf.packages.get(
            zoneId: self.zoneId,
            CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.GetZoneIdQuery(page: page, perPage: perPage, order: order, direction: direction, match: match, name: name)
        )
    }
}

extension Cloudflare.Path.Zone.Firewall.Waf {
    public struct OverridesStep: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let overridesId: String
    }
}

extension Cloudflare.Path.Zone.Firewall.Waf {
    public func overrides(_ overridesId: String) -> Cloudflare.Path.Zone.Firewall.Waf.OverridesStep { .init(contract: contract, zoneId: zoneId, overridesId: overridesId) }
}

extension Cloudflare.Path.Zone.Firewall.Waf.OverridesStep {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) { try await self.contract.zones.firewall.waf.overrides.get(zoneId: self.zoneId, overridesId: self.overridesId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(
        id: String,
        rewriteAction: Cloudflare.FirewallRewriteAction,
        rules: [String: CloudflareContracts38.Zones.Firewall.Waf.Overrides.Request.Replace.Rules],
        urls: [String]
    ) async throws(Cloudflare.Failure) {
        try await self.contract.zones.firewall.waf.overrides.replace(
            zoneId: self.zoneId,
            overridesId: self.overridesId,
            CloudflareContracts38.Zones.Firewall.Waf.Overrides.Request.Replace(id: id, rewriteAction: rewriteAction, rules: rules, urls: urls)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Cloudflare.Failure) { try await self.contract.zones.firewall.waf.overrides.delete(zoneId: self.zoneId, overridesId: self.overridesId) }
}

extension Cloudflare.Path.Zone.Firewall.Waf {
    public struct Package: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let packageId: String
    }
}

extension Cloudflare.Path.Zone.Firewall.Waf {
    public func package(_ packageId: String) -> Cloudflare.Path.Zone.Firewall.Waf.Package { .init(contract: contract, zoneId: zoneId, packageId: packageId) }
}

extension Cloudflare.Path.Zone.Firewall.Waf.Package {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.FirewallPackageResponseSingle {
        try await self.contract.zones.firewall.waf.packages.get(zoneId: self.zoneId, packageId: self.packageId)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(
        actionMode: CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.Update.ActionMode? = nil,
        sensitivity: CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.Update.Sensitivity? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts38.Zones.Firewall.Waf.Packages.Reply.Update {
        try await self.contract.zones.firewall.waf.packages.update(
            zoneId: self.zoneId,
            packageId: self.packageId,
            CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.Update(actionMode: actionMode, sensitivity: sensitivity)
        )
    }
}

extension Cloudflare.Path.Zone.Firewall.Waf.Package {
    public struct Groups: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let packageId: String
    }
}

extension Cloudflare.Path.Zone.Firewall.Waf.Package {
    public var groups: Cloudflare.Path.Zone.Firewall.Waf.Package.Groups { .init(contract: contract, zoneId: zoneId, packageId: packageId) }
}

extension Cloudflare.Path.Zone.Firewall.Waf.Package.Groups {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        mode: CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.ListQuery.Mode? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.ListQuery.Direction? = nil,
        match: CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.ListQuery.Match? = nil,
        name: String? = nil,
        rulesCount: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.WafManagedRulesRuleGroupResponseCollection {
        try await self.contract.zones.firewall.waf.packages.groups.list(
            zoneId: self.zoneId,
            packageId: self.packageId,
            CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.ListQuery(
                mode: mode,
                page: page,
                perPage: perPage,
                order: order,
                direction: direction,
                match: match,
                name: name,
                rulesCount: rulesCount
            )
        )
    }
}

extension Cloudflare.Path.Zone.Firewall.Waf.Package {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let packageId: String
    }
}

extension Cloudflare.Path.Zone.Firewall.Waf.Package {
    public var rules: Cloudflare.Path.Zone.Firewall.Waf.Package.Rules { .init(contract: contract, zoneId: zoneId, packageId: packageId) }
}

extension Cloudflare.Path.Zone.Firewall.Waf.Package.Rules {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        mode: CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.ListQuery.Mode? = nil,
        groupId: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.ListQuery.Direction? = nil,
        match: CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.ListQuery.Match? = nil,
        description: String? = nil,
        priority: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.WafManagedRulesRuleResponseCollection {
        try await self.contract.zones.firewall.waf.packages.rules.list(
            zoneId: self.zoneId,
            packageId: self.packageId,
            CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.ListQuery(
                mode: mode,
                groupId: groupId,
                page: page,
                perPage: perPage,
                order: order,
                direction: direction,
                match: match,
                description: description,
                priority: priority
            )
        )
    }
}

extension Cloudflare.Path.Zone.Firewall.Waf.Package {
    public struct Group: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let packageId: String
        package let groupId: String
    }
}

extension Cloudflare.Path.Zone.Firewall.Waf.Package {
    public func group(_ groupId: String) -> Cloudflare.Path.Zone.Firewall.Waf.Package.Group { .init(contract: contract, zoneId: zoneId, packageId: packageId, groupId: groupId) }
}

extension Cloudflare.Path.Zone.Firewall.Waf.Package.Group {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.WafManagedRulesRuleGroupResponseSingle {
        try await self.contract.zones.firewall.waf.packages.groups.get(zoneId: self.zoneId, packageId: self.packageId, groupId: self.groupId)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(
        mode: CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.Update.Mode? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.WafManagedRulesRuleGroupResponseSingle {
        try await self.contract.zones.firewall.waf.packages.groups.update(
            zoneId: self.zoneId,
            packageId: self.packageId,
            groupId: self.groupId,
            CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups.Request.Update(mode: mode)
        )
    }
}

extension Cloudflare.Path.Zone.Firewall.Waf.Package {
    public struct Rule: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let packageId: String
        package let ruleId: String
    }
}

extension Cloudflare.Path.Zone.Firewall.Waf.Package {
    public func rule(_ ruleId: String) -> Cloudflare.Path.Zone.Firewall.Waf.Package.Rule { .init(contract: contract, zoneId: zoneId, packageId: packageId, ruleId: ruleId) }
}

extension Cloudflare.Path.Zone.Firewall.Waf.Package.Rule {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.WafManagedRulesRuleResponseSingle {
        try await self.contract.zones.firewall.waf.packages.rules.get(zoneId: self.zoneId, packageId: self.packageId, ruleId: self.ruleId)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(
        mode: CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.Update.Mode? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Reply.Update {
        try await self.contract.zones.firewall.waf.packages.rules.update(
            zoneId: self.zoneId,
            packageId: self.packageId,
            ruleId: self.ruleId,
            CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules.Request.Update(mode: mode)
        )
    }
}

extension Cloudflare.Path.Zone.Firewall {
    public struct LockDowns: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let lockDownsId: String
    }
}

extension Cloudflare.Path.Zone.Firewall {
    public func lockDowns(_ lockDownsId: String) -> Cloudflare.Path.Zone.Firewall.LockDowns { .init(contract: contract, zoneId: zoneId, lockDownsId: lockDownsId) }
}

extension Cloudflare.Path.Zone.Firewall.LockDowns {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.FirewallZonelockdownResponseSingle {
        try await self.contract.zones.firewall.lockdowns.get(zoneId: self.zoneId, lockDownsId: self.lockDownsId)
    }

    public func replace(
        configurations: [CloudflareContracts38.Zones.Firewall.Lockdowns.Request.Replace.Configurations],
        urls: [String]
    ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallZonelockdownResponseSingle {
        try await self.contract.zones.firewall.lockdowns.replace(
            zoneId: self.zoneId,
            lockDownsId: self.lockDownsId,
            CloudflareContracts38.Zones.Firewall.Lockdowns.Request.Replace(configurations: configurations, urls: urls)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts38.Zones.Firewall.Lockdowns.Reply.Delete {
        try await self.contract.zones.firewall.lockdowns.delete(zoneId: self.zoneId, lockDownsId: self.lockDownsId)
    }
}

extension Cloudflare.Path.Zone.Firewall {
    public struct Rule: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let ruleId: String
    }
}

extension Cloudflare.Path.Zone.Firewall {
    public func rule(_ ruleId: String) -> Cloudflare.Path.Zone.Firewall.Rule { .init(contract: contract, zoneId: zoneId, ruleId: ruleId) }
}

extension Cloudflare.Path.Zone.Firewall.Rule {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(id: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterRulesSingleResponse {
        try await self.contract.zones.firewall.rules.get(zoneId: self.zoneId, ruleId: self.ruleId, CloudflareContracts38.Zones.Firewall.Rules.Request.GetQuery(id: id))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(
        action: CloudflareContracts38.Zones.Firewall.Rules.Request.ReplaceZoneIdRuleId.Action,
        filter: Cloudflare.FirewallFilter,
        id: String
    ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterRulesSingleResponse {
        try await self.contract.zones.firewall.rules.replace(
            zoneId: self.zoneId,
            ruleId: self.ruleId,
            CloudflareContracts38.Zones.Firewall.Rules.Request.ReplaceZoneIdRuleId(action: action, filter: filter, id: id)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(id: String) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterRulesResponseCollection {
        try await self.contract.zones.firewall.rules.update(zoneId: self.zoneId, ruleId: self.ruleId, CloudflareContracts38.Zones.Firewall.Rules.Request.UpdateZoneIdRuleId(id: id))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(deleteFilterIfUnused: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFilterRulesSingleResponseDelete {
        try await self.contract.zones.firewall.rules.delete(
            zoneId: self.zoneId,
            ruleId: self.ruleId,
            CloudflareContracts38.Zones.Firewall.Rules.Request.DeleteZoneIdRuleId(deleteFilterIfUnused: deleteFilterIfUnused)
        )
    }
}

extension Cloudflare.Path.Zone.Firewall {
    public struct UaRule: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let uaRuleId: String
    }
}

extension Cloudflare.Path.Zone.Firewall {
    public func uaRule(_ uaRuleId: String) -> Cloudflare.Path.Zone.Firewall.UaRule { .init(contract: contract, zoneId: zoneId, uaRuleId: uaRuleId) }
}

extension Cloudflare.Path.Zone.Firewall.UaRule {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.FirewallFirewalluablockResponseSingle {
        try await self.contract.zones.firewall.uaRules.get(zoneId: self.zoneId, uaRuleId: self.uaRuleId)
    }

    public func replace(
        configuration: Cloudflare.FirewallConfiguration,
        id: String,
        mode: CloudflareContracts38.Zones.Firewall.UaRules.Request.Replace.Mode,
        description: String? = nil,
        paused: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallFirewalluablockResponseSingle {
        try await self.contract.zones.firewall.uaRules.replace(
            zoneId: self.zoneId,
            uaRuleId: self.uaRuleId,
            CloudflareContracts38.Zones.Firewall.UaRules.Request.Replace(configuration: configuration, id: id, mode: mode, description: description, paused: paused)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts38.Zones.Firewall.UaRules.Reply.Delete {
        try await self.contract.zones.firewall.uaRules.delete(zoneId: self.zoneId, uaRuleId: self.uaRuleId)
    }
}

extension Cloudflare.Path.Zone {
    public struct FraudDetection: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var fraudDetection: Cloudflare.Path.Zone.FraudDetection { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.FraudDetection {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.FraudDetection {
    public var settings: Cloudflare.Path.Zone.FraudDetection.Settings { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.FraudDetection.Settings {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.FraudFraudSettingsResponseBody { try await self.contract.zones.fraudDetection.settings.get(zoneId: self.zoneId) }

    public func replace(
        authenticationSettings: Cloudflare.FraudAuthenticationSettings? = nil,
        userProfiles: CloudflareContracts38.Zones.FraudDetection.Settings.Request.Replace.UserProfiles? = nil,
        usernameExpressions: [String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FraudFraudSettingsResponseBody {
        try await self.contract.zones.fraudDetection.settings.replace(
            zoneId: self.zoneId,
            CloudflareContracts38.Zones.FraudDetection.Settings.Request.Replace(authenticationSettings: authenticationSettings, userProfiles: userProfiles, usernameExpressions: usernameExpressions)
        )
    }
}

extension Cloudflare.Path.Zone {
    public struct Healthchecks: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var healthchecks: Cloudflare.Path.Zone.Healthchecks { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Healthchecks {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.HealthchecksResponseCollection {
        try await self.contract.zones.healthchecks.list(zoneId: self.zoneId, CloudflareContracts38.Zones.Healthchecks.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(
        address: String,
        name: String,
        checkRegions: [CloudflareContracts38.Zones.Healthchecks.Request.Create.CheckRegions]? = nil,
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
        try await self.contract.zones.healthchecks.create(
            zoneId: self.zoneId,
            CloudflareContracts38.Zones.Healthchecks.Request.Create(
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
}

extension Cloudflare.Path.Zone.Healthchecks {
    public struct Preview: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Healthchecks {
    public var preview: Cloudflare.Path.Zone.Healthchecks.Preview { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Healthchecks.Preview {
    public func create(
        address: String,
        name: String,
        checkRegions: [CloudflareContracts38.Zones.Healthchecks.Preview.Request.Create.CheckRegions]? = nil,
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
        try await self.contract.zones.healthchecks.preview.create(
            zoneId: self.zoneId,
            CloudflareContracts38.Zones.Healthchecks.Preview.Request.Create(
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
}

extension Cloudflare.Path.Zone.Healthchecks {
    public struct Healthcheck: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let healthcheckId: String
    }
}

extension Cloudflare.Path.Zone.Healthchecks {
    public func healthcheck(_ healthcheckId: String) -> Cloudflare.Path.Zone.Healthchecks.Healthcheck { .init(contract: contract, zoneId: zoneId, healthcheckId: healthcheckId) }
}

extension Cloudflare.Path.Zone.Healthchecks.Healthcheck {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.HealthchecksSingleResponse {
        try await self.contract.zones.healthchecks.preview.get(zoneId: self.zoneId, healthcheckId: self.healthcheckId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.HealthchecksIdResponse {
        try await self.contract.zones.healthchecks.preview.delete(zoneId: self.zoneId, healthcheckId: self.healthcheckId)
    }
}

extension Cloudflare.Path.Zone {
    public struct Hold: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var hold: Cloudflare.Path.Zone.Hold { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Hold {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts38.Zones.Hold.Reply.Get { try await self.contract.zones.hold.get(zoneId: self.zoneId) }

    public func create(includeSubdomains: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts38.Zones.Hold.Reply.Create {
        try await self.contract.zones.hold.create(zoneId: self.zoneId, CloudflareContracts38.Zones.Hold.Request.CreateQuery(includeSubdomains: includeSubdomains))
    }

    public func update(holdAfter: String? = nil, includeSubdomains: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts38.Zones.Hold.Reply.Update {
        try await self.contract.zones.hold.update(zoneId: self.zoneId, CloudflareContracts38.Zones.Hold.Request.Update(holdAfter: holdAfter, includeSubdomains: includeSubdomains))
    }

    public func delete(holdAfter: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts38.Zones.Hold.Reply.Delete {
        try await self.contract.zones.hold.delete(zoneId: self.zoneId, CloudflareContracts38.Zones.Hold.Request.DeleteQuery(holdAfter: holdAfter))
    }
}

extension Cloudflare.Path.Zone {
    public struct Hostnames: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var hostnames: Cloudflare.Path.Zone.Hostnames { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Hostnames {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Hostnames {
    public var settings: Cloudflare.Path.Zone.Hostnames.Settings { .init(contract: contract, zoneId: zoneId) }
}
