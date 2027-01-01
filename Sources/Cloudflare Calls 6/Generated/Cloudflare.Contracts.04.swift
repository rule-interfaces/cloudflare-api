public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_22
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
import Cloudflare_Contracts_7
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import Coder
public import Email
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Account.Logs {
    public struct Audit: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Logs {
    public var audit: Cloudflare.Path.Account.Logs.Audit { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Logs.Audit {
    public func list(
        since: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        before: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        accountName: [String]? = nil,
        actionResult: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActionResult]? = nil,
        actionType: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActionType]? = nil,
        actorContext: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActorContext]? = nil,
        actorEmail: [Coder::Coder.Text<Email::Email.Address>]? = nil,
        actorId: [String]? = nil,
        actorIpAddress: [String]? = nil,
        actorTokenId: [String]? = nil,
        actorTokenName: [String]? = nil,
        actorType: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActorType]? = nil,
        auditLogId: [String]? = nil,
        id: [String]? = nil,
        rawCfRayId: [String]? = nil,
        rawMethod: [String]? = nil,
        rawStatusCode: [Int64]? = nil,
        rawUri: [String]? = nil,
        resourceId: [String]? = nil,
        resourceProduct: [String]? = nil,
        resourceType: [String]? = nil,
        resourceScope: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ResourceScope]? = nil,
        productCategory: [String]? = nil,
        zoneId: [String]? = nil,
        zoneName: [String]? = nil,
        accountNameNot: [String]? = nil,
        actionResultNot: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActionResultNot]? = nil,
        actionTypeNot: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActionTypeNot]? = nil,
        actorContextNot: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActorContextNot]? = nil,
        actorEmailNot: [Coder::Coder.Text<Email::Email.Address>]? = nil,
        actorIdNot: [String]? = nil,
        actorIpAddressNot: [String]? = nil,
        actorTokenIdNot: [String]? = nil,
        actorTokenNameNot: [String]? = nil,
        actorTypeNot: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ActorTypeNot]? = nil,
        auditLogIdNot: [String]? = nil,
        idNot: [String]? = nil,
        rawCfRayIdNot: [String]? = nil,
        rawMethodNot: [String]? = nil,
        rawStatusCodeNot: [Int64]? = nil,
        rawUriNot: [String]? = nil,
        resourceIdNot: [String]? = nil,
        resourceProductNot: [String]? = nil,
        resourceTypeNot: [String]? = nil,
        resourceScopeNot: [CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.ResourceScopeNot]? = nil,
        zoneIdNot: [String]? = nil,
        zoneNameNot: [String]? = nil,
        direction: CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery.Direction? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AaaAuditLogsV2ResponseCollection {
        try await self.contract.accounts.logs.audit.list(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.Logs.Audit.Request.ListQuery(
                since: since,
                before: before,
                accountName: accountName,
                actionResult: actionResult,
                actionType: actionType,
                actorContext: actorContext,
                actorEmail: actorEmail,
                actorId: actorId,
                actorIpAddress: actorIpAddress,
                actorTokenId: actorTokenId,
                actorTokenName: actorTokenName,
                actorType: actorType,
                auditLogId: auditLogId,
                id: id,
                rawCfRayId: rawCfRayId,
                rawMethod: rawMethod,
                rawStatusCode: rawStatusCode,
                rawUri: rawUri,
                resourceId: resourceId,
                resourceProduct: resourceProduct,
                resourceType: resourceType,
                resourceScope: resourceScope,
                productCategory: productCategory,
                zoneId: zoneId,
                zoneName: zoneName,
                accountNameNot: accountNameNot,
                actionResultNot: actionResultNot,
                actionTypeNot: actionTypeNot,
                actorContextNot: actorContextNot,
                actorEmailNot: actorEmailNot,
                actorIdNot: actorIdNot,
                actorIpAddressNot: actorIpAddressNot,
                actorTokenIdNot: actorTokenIdNot,
                actorTokenNameNot: actorTokenNameNot,
                actorTypeNot: actorTypeNot,
                auditLogIdNot: auditLogIdNot,
                idNot: idNot,
                rawCfRayIdNot: rawCfRayIdNot,
                rawMethodNot: rawMethodNot,
                rawStatusCodeNot: rawStatusCodeNot,
                rawUriNot: rawUriNot,
                resourceIdNot: resourceIdNot,
                resourceProductNot: resourceProductNot,
                resourceTypeNot: resourceTypeNot,
                resourceScopeNot: resourceScopeNot,
                zoneIdNot: zoneIdNot,
                zoneNameNot: zoneNameNot,
                direction: direction,
                limit: limit,
                cursor: cursor
            )
        )
    }
}

extension Cloudflare.Path.Account.Logs.Audit {
    public struct ProductCategories: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Logs.Audit {
    public var productCategories: Cloudflare.Path.Account.Logs.Audit.ProductCategories { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Logs.Audit.ProductCategories {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AaaAuditLogsV2ProductCategoriesResponseCollection {
        try await self.contract.accounts.logs.audit.productCategories.list(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Logs.Audit {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Logs.Audit {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Logs.Audit.Item { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.Logs.Audit.Item {
    public struct History: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Logs.Audit.Item {
    public var history: Cloudflare.Path.Account.Logs.Audit.Item.History { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.Logs.Audit.Item.History {
    public func list(
        actionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        since: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        before: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        direction: CloudflareContracts22.Accounts.Logs.Audit.History.Request.ListQuery.Direction? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AaaAuditLogsV2HistoryResponseCollection {
        try await self.contract.accounts.logs.audit.history.list(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts22.Accounts.Logs.Audit.History.Request.ListQuery(actionTime: actionTime, since: since, before: before, direction: direction, limit: limit, cursor: cursor)
        )
    }
}

extension Cloudflare.Path.Account.Logs {
    public struct Control: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Logs {
    public var control: Cloudflare.Path.Account.Logs.Control { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Logs.Control {
    public struct Cmb: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Logs.Control {
    public var cmb: Cloudflare.Path.Account.Logs.Control.Cmb { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Logs.Control.Cmb {
    public struct Config: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Logs.Control.Cmb {
    public var config: Cloudflare.Path.Account.Logs.Control.Cmb.Config { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Logs.Control.Cmb.Config {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LogcontrolCmbConfigResponseSingle { try await self.contract.accounts.logs.control.cmb.config.get(accountId: self.accountId) }

    public func create(allowOutOfRegionAccess: Bool? = nil, regions: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.LogcontrolCmbConfigResponseSingle {
        try await self.contract.accounts.logs.control.cmb.config.create(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.Logs.Control.Cmb.Config.Request.Create(allowOutOfRegionAccess: allowOutOfRegionAccess, regions: regions)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts22.Accounts.Logs.Control.Cmb.Config.Reply.Delete {
        try await self.contract.accounts.logs.control.cmb.config.delete(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Logs {
    public struct Explorer: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Logs {
    public var explorer: Cloudflare.Path.Account.Logs.Explorer { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Logs.Explorer {
    public struct Datasets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Logs.Explorer {
    public var datasets: Cloudflare.Path.Account.Logs.Explorer.Datasets { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Logs.Explorer.Datasets {
    public func list(includeZones: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetSummaryListResponse {
        try await self.contract.accounts.logs.explorer.datasets.list(accountId: self.accountId, CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Request.ListQuery(includeZones: includeZones))
    }

    public func create(
        dataset: String,
        fields: [Cloudflare.LexLogField]? = nil,
        filter: String? = nil,
        filterAttackTraffic: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetDetailResponse {
        try await self.contract.accounts.logs.explorer.datasets.create(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Request.Create(dataset: dataset, fields: fields, filter: filter, filterAttackTraffic: filterAttackTraffic)
        )
    }
}

extension Cloudflare.Path.Account.Logs.Explorer.Datasets {
    public struct Available: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Logs.Explorer.Datasets {
    public var available: Cloudflare.Path.Account.Logs.Explorer.Datasets.Available { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Logs.Explorer.Datasets.Available {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.LexAvailableDestinationListResponse {
        try await self.contract.accounts.logs.explorer.datasets.available.list(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Logs.Explorer {
    public struct Query: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Logs.Explorer {
    public var query: Cloudflare.Path.Account.Logs.Explorer.Query { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Logs.Explorer.Query {
    public struct Sql: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Logs.Explorer.Query {
    public var sql: Cloudflare.Path.Account.Logs.Explorer.Query.Sql { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Logs.Explorer.Query.Sql {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(query: String) async throws(Cloudflare.Failure) -> Cloudflare.LexQueryResponse {
        try await self.contract.accounts.logs.explorer.query.sql.list(accountId: self.accountId, CloudflareContracts22.Accounts.Logs.Explorer.Query.Sql.Request.ListQuery(query: query))
    }

    public func create(_ request: String) async throws(Cloudflare.Failure) -> Cloudflare.LexQueryResponse {
        try await self.contract.accounts.logs.explorer.query.sql.create(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account.Logs.Explorer {
    public struct Dataset: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
    }
}

extension Cloudflare.Path.Account.Logs.Explorer {
    public func dataset(_ datasetId: String) -> Cloudflare.Path.Account.Logs.Explorer.Dataset { .init(contract: contract, accountId: accountId, datasetId: datasetId) }
}

extension Cloudflare.Path.Account.Logs.Explorer.Dataset {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetDetailResponse {
        try await self.contract.accounts.logs.explorer.datasets.get(accountId: self.accountId, datasetId: self.datasetId)
    }

    public func replace(
        enabled: Bool,
        deletionProtection: Bool? = nil,
        fields: [Cloudflare.LexLogField]? = nil,
        filter: String? = nil,
        filterAttackTraffic: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetDetailResponse {
        try await self.contract.accounts.logs.explorer.datasets.replace(
            accountId: self.accountId,
            datasetId: self.datasetId,
            CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Request.Replace(
                enabled: enabled,
                deletionProtection: deletionProtection,
                fields: fields,
                filter: filter,
                filterAttackTraffic: filterAttackTraffic
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetDetailResponse {
        try await self.contract.accounts.logs.explorer.datasets.delete(accountId: self.accountId, datasetId: self.datasetId)
    }
}

extension Cloudflare.Path.Account.Logs {
    public struct List: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Logs {
    public var list: Cloudflare.Path.Account.Logs.List { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Logs.List {
    public func get(
        start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        bucket: String,
        r2AccessKeyId: String,
        r2SecretAccessKey: String,
        prefix: String? = nil,
        limit: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts22.Accounts.Logs.List.Reply.Get {
        try await self.contract.accounts.logs.list.get(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.Logs.List.Request.GetQuery(start: start, end: end, bucket: bucket, prefix: prefix, limit: limit),
            CloudflareContracts22.Accounts.Logs.List.Request.GetHeaders(r2AccessKeyId: r2AccessKeyId, r2SecretAccessKey: r2SecretAccessKey)
        )
    }
}

extension Cloudflare.Path.Account.Logs {
    public struct Retrieve: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Logs {
    public var retrieve: Cloudflare.Path.Account.Logs.Retrieve { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Logs.Retrieve {
    public func get(
        start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        bucket: String,
        r2AccessKeyId: String,
        r2SecretAccessKey: String,
        prefix: String? = nil
    ) async throws(Cloudflare.Failure) -> JSON {
        try await self.contract.accounts.logs.retrieve.get(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.Logs.Retrieve.Request.GetQuery(start: start, end: end, bucket: bucket, prefix: prefix),
            CloudflareContracts22.Accounts.Logs.Retrieve.Request.GetHeaders(r2AccessKeyId: r2AccessKeyId, r2SecretAccessKey: r2SecretAccessKey)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct Magic: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var magic: Cloudflare.Path.Account.Magic { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic {
    public struct AdvancedDnsProtection: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic {
    public var advancedDnsProtection: Cloudflare.Path.Account.Magic.AdvancedDnsProtection { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.AdvancedDnsProtection {
    public struct Configs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedDnsProtection {
    public var configs: Cloudflare.Path.Account.Magic.AdvancedDnsProtection.Configs { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.AdvancedDnsProtection.Configs {
    public struct DnsProtection: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedDnsProtection.Configs {
    public var dnsProtection: Cloudflare.Path.Account.Magic.AdvancedDnsProtection.Configs.DnsProtection { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.AdvancedDnsProtection.Configs.DnsProtection {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedDnsProtection.Configs.DnsProtection {
    public var rules: Cloudflare.Path.Account.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: String? = nil,
        direction: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionDnsProtectionRuleListResponse {
        try await self.contract.accounts.magic.advancedDnsProtection.configs.dnsProtection.rules.list(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.Request.ListQuery(page: page, perPage: perPage, order: order, direction: direction)
        )
    }

    public func create(
        burstSensitivity: String,
        mode: String,
        name: String,
        profileSensitivity: String,
        rateSensitivity: String,
        scope: String,
        blockAnyQueries: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionDnsProtectionRuleResponse {
        try await self.contract.accounts.magic.advancedDnsProtection.configs.dnsProtection.rules.create(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.Request.Create(
                burstSensitivity: burstSensitivity,
                mode: mode,
                name: name,
                profileSensitivity: profileSensitivity,
                rateSensitivity: rateSensitivity,
                scope: scope,
                blockAnyQueries: blockAnyQueries
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon {
        try await self.contract.accounts.magic.advancedDnsProtection.configs.dnsProtection.rules.delete(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedDnsProtection.Configs.DnsProtection {
    public struct Rule: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let ruleId: String
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedDnsProtection.Configs.DnsProtection {
    public func rule(_ ruleId: String) -> Cloudflare.Path.Account.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rule { .init(contract: contract, accountId: accountId, ruleId: ruleId) }
}

extension Cloudflare.Path.Account.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rule {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionDnsProtectionRuleResponse {
        try await self.contract.accounts.magic.advancedDnsProtection.configs.dnsProtection.rules.get(accountId: self.accountId, ruleId: self.ruleId)
    }

    public func update(
        blockAnyQueries: Bool? = nil,
        burstSensitivity: String? = nil,
        mode: String? = nil,
        profileSensitivity: String? = nil,
        rateSensitivity: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionDnsProtectionRuleResponse {
        try await self.contract.accounts.magic.advancedDnsProtection.configs.dnsProtection.rules.update(
            accountId: self.accountId,
            ruleId: self.ruleId,
            CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.Request.Update(
                blockAnyQueries: blockAnyQueries,
                burstSensitivity: burstSensitivity,
                mode: mode,
                profileSensitivity: profileSensitivity,
                rateSensitivity: rateSensitivity
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon {
        try await self.contract.accounts.magic.advancedDnsProtection.configs.dnsProtection.rules.delete(accountId: self.accountId, ruleId: self.ruleId)
    }
}

extension Cloudflare.Path.Account.Magic {
    public struct AdvancedTcpProtection: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic {
    public var advancedTcpProtection: Cloudflare.Path.Account.Magic.AdvancedTcpProtection { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection {
    public struct Configs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection {
    public var configs: Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs {
    public struct Allowlist: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs {
    public var allowlist: Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.Allowlist { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.Allowlist {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: String? = nil,
        direction: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionInfraPrefixListResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.allowlist.list(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.Request.ListQuery(page: page, perPage: perPage, order: order, direction: direction)
        )
    }

    public func create(comment: String, enabled: Bool, prefix: String) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionInfraPrefixResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.allowlist.create(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.Request.Create(comment: comment, enabled: enabled, prefix: prefix)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.allowlist.delete(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.Allowlist {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let prefixId: String
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.Allowlist {
    public func callAsFunction(_ prefixId: String) -> Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.Allowlist.Item {
        .init(contract: contract, accountId: accountId, prefixId: prefixId)
    }
}

extension Cloudflare.Path.Account.Magic.AdvancedTcpProtection.Configs.Allowlist.Item {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionInfraPrefixResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.allowlist.get(accountId: self.accountId, prefixId: self.prefixId)
    }

    public func update(comment: String? = nil, enabled: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionInfraPrefixResponse {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.allowlist.update(
            accountId: self.accountId,
            prefixId: self.prefixId,
            CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.Request.Update(comment: comment, enabled: enabled)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AdvancedDdosProtectionApiResponseCommon {
        try await self.contract.accounts.magic.advancedTcpProtection.configs.allowlist.delete(accountId: self.accountId, prefixId: self.prefixId)
    }
}
