public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Contracts_7
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_3
public import Cloudflare_Types_7

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs {
    public struct Prefixes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs {
    public var prefixes: Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.Prefixes { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.Prefixes {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: String? = nil,
        direction: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionPrefixListResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.prefixes.list(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Request.ListQuery(page: page, perPage: perPage, order: order, direction: direction)
        )
    }

    public func create(comment: String, excluded: Bool, prefix: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionPrefixResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.prefixes.create(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Request.Create(comment: comment, excluded: excluded, prefix: prefix)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.prefixes.delete(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.Prefixes {
    public struct Bulk: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.Prefixes {
    public var bulk: Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.Prefixes.Bulk { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.Prefixes.Bulk {
    public func create(_ request: [Cloudflare.AdvancedDdosProtectionNewPrefix]) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionPrefixListResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.prefixes.bulk.create(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.Prefixes {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let prefixId: String
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.Prefixes {
    public func callAsFunction(_ prefixId: String) -> Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.Prefixes.Item { .init(contract: contract, accountId: accountId, prefixId: prefixId) }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.Prefixes.Item {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionPrefixResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.prefixes.get(accountId: self.accountId, prefixId: self.prefixId)
    }

    public func update(comment: String? = nil, excluded: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionPrefixResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.prefixes.update(
            accountId: self.accountId,
            prefixId: self.prefixId,
            CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Request.Update(comment: comment, excluded: excluded)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.prefixes.delete(accountId: self.accountId, prefixId: self.prefixId)
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs {
    public struct SynProtection: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs {
    public var synProtection: Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.SynProtection { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.SynProtection {
    public struct Filters: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.SynProtection {
    public var filters: Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters {
    public func list(
        mode: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: String? = nil,
        direction: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionExpressionFilterListResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.synProtection.filters.list(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.Request.ListQuery(mode: mode, page: page, perPage: perPage, order: order, direction: direction)
        )
    }

    public func create(expression: String, mode: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionExpressionFilterResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.synProtection.filters.create(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.Request.Create(expression: expression, mode: mode)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.synProtection.filters.delete(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.SynProtection {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.SynProtection {
    public var rules: Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: String? = nil,
        direction: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionSynProtectionRuleListResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.synProtection.rules.list(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.Request.ListQuery(page: page, perPage: perPage, order: order, direction: direction)
        )
    }

    public func create(
        burstSensitivity: String,
        mode: String,
        name: String,
        rateSensitivity: String,
        scope: String,
        mitigationType: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionSynProtectionRuleResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.synProtection.rules.create(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.Request.Create(
                burstSensitivity: burstSensitivity,
                mode: mode,
                name: name,
                rateSensitivity: rateSensitivity,
                scope: scope,
                mitigationType: mitigationType
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.synProtection.rules.delete(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.SynProtection {
    public struct Filter: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let filterId: String
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.SynProtection {
    public func filter(_ filterId: String) -> Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.SynProtection.Filter { .init(contract: contract, accountId: accountId, filterId: filterId) }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.SynProtection.Filter {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionExpressionFilterResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.synProtection.filters.get(accountId: self.accountId, filterId: self.filterId)
    }

    public func update(expression: String? = nil, mode: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionExpressionFilterResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.synProtection.filters.update(
            accountId: self.accountId,
            filterId: self.filterId,
            CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.Request.Update(expression: expression, mode: mode)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.synProtection.filters.delete(accountId: self.accountId, filterId: self.filterId)
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.SynProtection {
    public struct Rule: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let ruleId: String
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.SynProtection {
    public func rule(_ ruleId: String) -> Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.SynProtection.Rule { .init(contract: contract, accountId: accountId, ruleId: ruleId) }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.SynProtection.Rule {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionSynProtectionRuleResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.synProtection.rules.get(accountId: self.accountId, ruleId: self.ruleId)
    }

    public func update(
        burstSensitivity: String? = nil,
        mitigationType: String? = nil,
        mode: String? = nil,
        rateSensitivity: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionSynProtectionRuleResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.synProtection.rules.update(
            accountId: self.accountId,
            ruleId: self.ruleId,
            CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.Request.Update(
                burstSensitivity: burstSensitivity,
                mitigationType: mitigationType,
                mode: mode,
                rateSensitivity: rateSensitivity
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.synProtection.rules.delete(accountId: self.accountId, ruleId: self.ruleId)
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs {
    public struct TcpFlowProtection: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs {
    public var tcpFlowProtection: Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection {
    public struct Filters: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection {
    public var filters: Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters {
    public func list(
        mode: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: String? = nil,
        direction: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionExpressionFilterListResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.tcpFlowProtection.filters.list(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.Request.ListQuery(mode: mode, page: page, perPage: perPage, order: order, direction: direction)
        )
    }

    public func create(expression: String, mode: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionExpressionFilterResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.tcpFlowProtection.filters.create(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.Request.Create(expression: expression, mode: mode)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.tcpFlowProtection.filters.delete(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection {
    public var rules: Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: String? = nil,
        direction: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRuleListResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.tcpFlowProtection.rules.list(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.Request.ListQuery(page: page, perPage: perPage, order: order, direction: direction)
        )
    }

    public func create(
        burstSensitivity: String,
        mode: String,
        name: String,
        rateSensitivity: String,
        scope: String
    ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRuleResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.tcpFlowProtection.rules.create(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.Request.Create(
                burstSensitivity: burstSensitivity,
                mode: mode,
                name: name,
                rateSensitivity: rateSensitivity,
                scope: scope
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.tcpFlowProtection.rules.delete(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection {
    public struct Filter: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let filterId: String
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection {
    public func filter(_ filterId: String) -> Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filter {
        .init(contract: contract, accountId: accountId, filterId: filterId)
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filter {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionExpressionFilterResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.tcpFlowProtection.filters.get(accountId: self.accountId, filterId: self.filterId)
    }

    public func update(expression: String? = nil, mode: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionExpressionFilterResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.tcpFlowProtection.filters.update(
            accountId: self.accountId,
            filterId: self.filterId,
            CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.Request.Update(expression: expression, mode: mode)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.tcpFlowProtection.filters.delete(accountId: self.accountId, filterId: self.filterId)
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection {
    public struct Rule: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let ruleId: String
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection {
    public func rule(_ ruleId: String) -> Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rule { .init(contract: contract, accountId: accountId, ruleId: ruleId) }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rule {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRuleResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.tcpFlowProtection.rules.get(accountId: self.accountId, ruleId: self.ruleId)
    }

    public func update(
        burstSensitivity: String? = nil,
        mode: String? = nil,
        rateSensitivity: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRuleResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.tcpFlowProtection.rules.update(
            accountId: self.accountId,
            ruleId: self.ruleId,
            CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.Request.Update(burstSensitivity: burstSensitivity, mode: mode, rateSensitivity: rateSensitivity)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.tcpFlowProtection.rules.delete(accountId: self.accountId, ruleId: self.ruleId)
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs {
    public struct TcpProtectionStatus: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs {
    public var tcpProtectionStatus: Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.TcpProtectionStatus { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.TcpProtectionStatus {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionProtectionStatusResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.tcpProtectionStatus.get(accountId: self.accountId)
    }

    public func update(enabled: Bool) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionProtectionStatusResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.tcpProtectionStatus.update(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpProtectionStatus.Request.Update(enabled: enabled)
        )
    }
}

extension Cloudflare.Path.Account.Magic {
    public struct Apps: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic {
    public var apps: Cloudflare.Path.Account.Magic.Apps { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.Apps {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.MagicAppsCollectionResponse { try await self.contract.accounts.magic.apps.list(accountId: self.accountId) }

    public func create(
        name: String,
        type: String,
        hostnames: [String]? = nil,
        ipSubnets: [String]? = nil,
        sourceSubnets: [String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicAppSingleResponse {
        try await self.contract.accounts.magic.apps.create(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.Apps.Request.Create(name: name, type: type, hostnames: hostnames, ipSubnets: ipSubnets, sourceSubnets: sourceSubnets)
        )
    }
}

extension Cloudflare.Path.Account.Magic {
    public struct Bgp: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic {
    public var bgp: Cloudflare.Path.Account.Magic.Bgp { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.Bgp {
    public struct FilterProfiles: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic.Bgp {
    public var filterProfiles: Cloudflare.Path.Account.Magic.Bgp.FilterProfiles { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.Bgp.FilterProfiles {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.MagicMagicBgpFilterProfilesListResponse {
        try await self.contract.accounts.magic.bgp.filterProfiles.list(accountId: self.accountId)
    }

    public func create(
        matchAction: CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Request.Create.MatchAction,
        name: String,
        targets: [String],
        description: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicMagicBgpFilterProfileResponse {
        try await self.contract.accounts.magic.bgp.filterProfiles.create(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Request.Create(matchAction: matchAction, name: name, targets: targets, description: description)
        )
    }
}

extension Cloudflare.Path.Account.Magic.Bgp {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic.Bgp {
    public var settings: Cloudflare.Path.Account.Magic.Bgp.Settings { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.Bgp.Settings {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MagicMagicBgpSettingsResponse { try await self.contract.accounts.magic.bgp.settings.get(accountId: self.accountId) }

    public func replace(
        cloudflareAsn: UInt32? = nil,
        redistribute: Cloudflare.MagicUpdateBgpSettingsRedistributeSources? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicMagicBgpSettingsResponse {
        try await self.contract.accounts.magic.bgp.settings.replace(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.Bgp.Settings.Request.Replace(cloudflareAsn: cloudflareAsn, redistribute: redistribute)
        )
    }
}
