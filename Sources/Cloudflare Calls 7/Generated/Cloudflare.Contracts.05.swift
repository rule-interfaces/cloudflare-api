public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_26
public import Cloudflare_Contracts_27
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_14
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import Email
public import IETF_RFC_3339

extension Cloudflare.Path.Account.Rulesets {
    public struct RulesetPhase: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let rulesetPhase: String
    }
}

extension Cloudflare.Path.Account.Rulesets {
    public func rulesetPhase(_ rulesetPhase: String) -> Cloudflare.Path.Account.Rulesets.RulesetPhase { .init(contract: contract, accountId: accountId, rulesetPhase: rulesetPhase) }
}

extension Cloudflare.Path.Account.Rulesets.RulesetPhase {
    public struct Entrypoint: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let rulesetPhase: String
    }
}

extension Cloudflare.Path.Account.Rulesets.RulesetPhase {
    public var entrypoint: Cloudflare.Path.Account.Rulesets.RulesetPhase.Entrypoint { .init(contract: contract, accountId: accountId, rulesetPhase: rulesetPhase) }
}

extension Cloudflare.Path.Account.Rulesets.RulesetPhase.Entrypoint {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Reply.Get {
        try await self.contract.accounts.rulesets.phases.entrypoint.get(accountId: self.accountId, rulesetPhase: self.rulesetPhase)
    }

    public func replace(
        id: String,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        version: String,
        dryRun: Bool? = nil,
        description: String? = nil,
        name: String? = nil,
        rules: [Cloudflare.RulesetsRequestRule]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Reply.Replace {
        try await self.contract.accounts.rulesets.phases.entrypoint.replace(
            accountId: self.accountId,
            rulesetPhase: self.rulesetPhase,
            CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Request.ReplaceQuery(dryRun: dryRun),
            CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Request.Replace(id: id, lastUpdated: lastUpdated, version: version, description: description, name: name, rules: rules)
        )
    }
}

extension Cloudflare.Path.Account.Rulesets.RulesetPhase.Entrypoint {
    public struct Versions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let rulesetPhase: String
    }
}

extension Cloudflare.Path.Account.Rulesets.RulesetPhase.Entrypoint {
    public var versions: Cloudflare.Path.Account.Rulesets.RulesetPhase.Entrypoint.Versions { .init(contract: contract, accountId: accountId, rulesetPhase: rulesetPhase) }
}

extension Cloudflare.Path.Account.Rulesets.RulesetPhase.Entrypoint.Versions {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.List {
        try await self.contract.accounts.rulesets.phases.entrypoint.versions.list(accountId: self.accountId, rulesetPhase: self.rulesetPhase)
    }
}

extension Cloudflare.Path.Account.Rulesets.RulesetPhase.Entrypoint {
    public struct RulesetVersion: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let rulesetPhase: String
        package let rulesetVersion: String
    }
}

extension Cloudflare.Path.Account.Rulesets.RulesetPhase.Entrypoint {
    public func rulesetVersion(_ rulesetVersion: String) -> Cloudflare.Path.Account.Rulesets.RulesetPhase.Entrypoint.RulesetVersion {
        .init(contract: contract, accountId: accountId, rulesetPhase: rulesetPhase, rulesetVersion: rulesetVersion)
    }
}

extension Cloudflare.Path.Account.Rulesets.RulesetPhase.Entrypoint.RulesetVersion {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts26.Accounts.Rulesets.Phases.Entrypoint.Versions.Reply.Get {
        try await self.contract.accounts.rulesets.phases.entrypoint.versions.get(accountId: self.accountId, rulesetPhase: self.rulesetPhase, rulesetVersion: self.rulesetVersion)
    }
}

extension Cloudflare.Path.Account {
    public struct Rum: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var rum: Cloudflare.Path.Account.Rum { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Rum {
    public struct SiteInfo: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Rum {
    public var siteInfo: Cloudflare.Path.Account.Rum.SiteInfo { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Rum.SiteInfo {
    public func create(autoInstall: Bool? = nil, host: String? = nil, zoneTag: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.RumSiteResponseSingle {
        try await self.contract.accounts.rum.siteInfo.create(
            accountId: self.accountId,
            CloudflareContracts27.Accounts.Rum.SiteInfo.Request.Create(autoInstall: autoInstall, host: host, zoneTag: zoneTag)
        )
    }
}

extension Cloudflare.Path.Account.Rum.SiteInfo {
    public struct List: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Rum.SiteInfo {
    public var list: Cloudflare.Path.Account.Rum.SiteInfo.List { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Rum.SiteInfo.List {
    public func list(
        perPage: Int64? = nil,
        page: Int64? = nil,
        orderBy: CloudflareContracts27.Accounts.Rum.SiteInfo.List.Request.ListQuery.OrderBy? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RumSitesResponseCollection {
        try await self.contract.accounts.rum.siteInfo.list.list(
            accountId: self.accountId,
            CloudflareContracts27.Accounts.Rum.SiteInfo.List.Request.ListQuery(perPage: perPage, page: page, orderBy: orderBy)
        )
    }
}

extension Cloudflare.Path.Account.Rum.SiteInfo {
    public struct SiteTag: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Rum.SiteInfo {
    public var siteTag: Cloudflare.Path.Account.Rum.SiteInfo.SiteTag { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Rum.SiteInfo.SiteTag {
    public struct List: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Rum.SiteInfo.SiteTag {
    public var list: Cloudflare.Path.Account.Rum.SiteInfo.SiteTag.List { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Rum.SiteInfo.SiteTag.List {
    public func list(all: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.RumSiteTagListResponse {
        try await self.contract.accounts.rum.siteInfo.siteTag.list.list(accountId: self.accountId, CloudflareContracts27.Accounts.Rum.SiteInfo.SiteTag.List.Request.ListQuery(all: all))
    }
}

extension Cloudflare.Path.Account.Rum.SiteInfo {
    public struct Validate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Rum.SiteInfo {
    public var validate: Cloudflare.Path.Account.Rum.SiteInfo.Validate { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Rum.SiteInfo {
    public struct ZoneTag: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Rum.SiteInfo {
    public var zoneTag: Cloudflare.Path.Account.Rum.SiteInfo.ZoneTag { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Rum.SiteInfo.ZoneTag {
    public struct List: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Rum.SiteInfo.ZoneTag {
    public var list: Cloudflare.Path.Account.Rum.SiteInfo.ZoneTag.List { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Rum.SiteInfo.ZoneTag.List {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.RumZoneTagListResponse { try await self.contract.accounts.rum.siteInfo.zoneTag.list.list(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Rum.SiteInfo {
    public struct Hostname: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let hostname: String
    }
}

extension Cloudflare.Path.Account.Rum.SiteInfo {
    public func hostname(_ hostname: String) -> Cloudflare.Path.Account.Rum.SiteInfo.Hostname { .init(contract: contract, accountId: accountId, hostname: hostname) }
}

extension Cloudflare.Path.Account.Rum.SiteInfo.Hostname {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.RumEmptyResponse {
        try await self.contract.accounts.rum.siteInfo.validate.get(accountId: self.accountId, hostname: self.hostname)
    }
}

extension Cloudflare.Path.Account.Rum {
    public struct V2: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Rum {
    public var v2: Cloudflare.Path.Account.Rum.V2 { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Rum {
    public struct Site: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let siteId: String
    }
}

extension Cloudflare.Path.Account.Rum {
    public func site(_ siteId: String) -> Cloudflare.Path.Account.Rum.Site { .init(contract: contract, accountId: accountId, siteId: siteId) }
}

extension Cloudflare.Path.Account.Rum.Site {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.RumSiteResponseSingle { try await self.contract.accounts.rum.siteInfo.get(accountId: self.accountId, siteId: self.siteId) }

    public func replace(
        autoInstall: Bool? = nil,
        enabled: Bool? = nil,
        host: String? = nil,
        lite: Bool? = nil,
        zoneTag: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RumSiteResponseSingle {
        try await self.contract.accounts.rum.siteInfo.replace(
            accountId: self.accountId,
            siteId: self.siteId,
            CloudflareContracts27.Accounts.Rum.SiteInfo.Request.Replace(autoInstall: autoInstall, enabled: enabled, host: host, lite: lite, zoneTag: zoneTag)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.RumSiteTagResponseSingle {
        try await self.contract.accounts.rum.siteInfo.delete(accountId: self.accountId, siteId: self.siteId)
    }
}

extension Cloudflare.Path.Account.Rum {
    public struct Ruleset: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let rulesetId: String
    }
}

extension Cloudflare.Path.Account.Rum {
    public func ruleset(_ rulesetId: String) -> Cloudflare.Path.Account.Rum.Ruleset { .init(contract: contract, accountId: accountId, rulesetId: rulesetId) }
}

extension Cloudflare.Path.Account.Rum.Ruleset {
    public struct Rule: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let rulesetId: String
    }
}

extension Cloudflare.Path.Account.Rum.Ruleset {
    public var rule: Cloudflare.Path.Account.Rum.Ruleset.Rule { .init(contract: contract, accountId: accountId, rulesetId: rulesetId) }
}

extension Cloudflare.Path.Account.Rum.Ruleset.Rule {
    public func create(host: String? = nil, inclusive: Bool? = nil, isPaused: Bool? = nil, paths: [String]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.RumRuleResponseSingle {
        try await self.contract.accounts.rum.v2.rule.create(
            accountId: self.accountId,
            rulesetId: self.rulesetId,
            CloudflareContracts27.Accounts.Rum.V2.Rule.Request.Create(host: host, inclusive: inclusive, isPaused: isPaused, paths: paths)
        )
    }
}

extension Cloudflare.Path.Account.Rum.Ruleset {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let rulesetId: String
    }
}

extension Cloudflare.Path.Account.Rum.Ruleset {
    public var rules: Cloudflare.Path.Account.Rum.Ruleset.Rules { .init(contract: contract, accountId: accountId, rulesetId: rulesetId) }
}

extension Cloudflare.Path.Account.Rum.Ruleset.Rules {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.RumRulesResponseCollection {
        try await self.contract.accounts.rum.v2.rules.get(accountId: self.accountId, rulesetId: self.rulesetId)
    }

    public func create(
        deleteRules: [String]? = nil,
        rules: [CloudflareContracts27.Accounts.Rum.V2.Rules.Request.Create.Rules]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RumRulesResponseCollection {
        try await self.contract.accounts.rum.v2.rules.create(
            accountId: self.accountId,
            rulesetId: self.rulesetId,
            CloudflareContracts27.Accounts.Rum.V2.Rules.Request.Create(deleteRules: deleteRules, rules: rules)
        )
    }
}

extension Cloudflare.Path.Account.Rum.Ruleset {
    public struct RuleStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let rulesetId: String
        package let ruleId: String
    }
}

extension Cloudflare.Path.Account.Rum.Ruleset {
    public func rule(_ ruleId: String) -> Cloudflare.Path.Account.Rum.Ruleset.RuleStep { .init(contract: contract, accountId: accountId, rulesetId: rulesetId, ruleId: ruleId) }
}

extension Cloudflare.Path.Account.Rum.Ruleset.RuleStep {
    public func replace(host: String? = nil, inclusive: Bool? = nil, isPaused: Bool? = nil, paths: [String]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.RumRuleResponseSingle {
        try await self.contract.accounts.rum.v2.rule.replace(
            accountId: self.accountId,
            rulesetId: self.rulesetId,
            ruleId: self.ruleId,
            CloudflareContracts27.Accounts.Rum.V2.Rule.Request.Replace(host: host, inclusive: inclusive, isPaused: isPaused, paths: paths)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.RumRuleIdResponseSingle {
        try await self.contract.accounts.rum.v2.rule.delete(accountId: self.accountId, rulesetId: self.rulesetId, ruleId: self.ruleId)
    }
}

extension Cloudflare.Path.Account {
    public struct Scim: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var scim: Cloudflare.Path.Account.Scim { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Scim {
    public struct V2: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Scim {
    public var v2: Cloudflare.Path.Account.Scim.V2 { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Scim.V2 {
    public struct Groups: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Scim.V2 {
    public var groups: Cloudflare.Path.Account.Scim.V2.Groups { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Scim.V2.Groups {
    public func get(startIndex: Int64? = nil, count: Int64? = nil, filter: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.IamScimGroupListResponse {
        try await self.contract.accounts.scim.v2.groups.get(
            accountId: self.accountId,
            CloudflareContracts27.Accounts.Scim.V2.Groups.Request.GetAccountIdQuery(startIndex: startIndex, count: count, filter: filter)
        )
    }

    public func create(displayName: String, externalId: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.IamScimGroup {
        try await self.contract.accounts.scim.v2.groups.create(
            accountId: self.accountId,
            CloudflareContracts27.Accounts.Scim.V2.Groups.Request.Create(displayName: displayName, externalId: externalId)
        )
    }
}

extension Cloudflare.Path.Account.Scim.V2 {
    public struct ResourceTypes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Scim.V2 {
    public var resourceTypes: Cloudflare.Path.Account.Scim.V2.ResourceTypes { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Scim.V2.ResourceTypes {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IamScimResourceTypeListResponse { try await self.contract.accounts.scim.v2.resourceTypes.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Scim.V2 {
    public struct Schemas: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Scim.V2 {
    public var schemas: Cloudflare.Path.Account.Scim.V2.Schemas { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Scim.V2.Schemas {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IamScimSchemaListResponse { try await self.contract.accounts.scim.v2.schemas.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Scim.V2 {
    public struct ServiceProviderConfig: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Scim.V2 {
    public var serviceProviderConfig: Cloudflare.Path.Account.Scim.V2.ServiceProviderConfig { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Scim.V2.ServiceProviderConfig {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IamScimServiceProviderConfig { try await self.contract.accounts.scim.v2.serviceProviderConfig.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Scim.V2 {
    public struct Users: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Scim.V2 {
    public var users: Cloudflare.Path.Account.Scim.V2.Users { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Scim.V2.Users {
    public func get(startIndex: Int64? = nil, count: Int64? = nil, filter: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.IamScimUserListResponse {
        try await self.contract.accounts.scim.v2.users.get(
            accountId: self.accountId,
            CloudflareContracts27.Accounts.Scim.V2.Users.Request.GetAccountIdQuery(startIndex: startIndex, count: count, filter: filter)
        )
    }

    public func create(
        active: Bool,
        emails: [Cloudflare.IamScimUserEmailObject],
        schemas: [String],
        userName: Coder::Coder.Text<Email::Email.Address>,
        displayName: String? = nil,
        externalId: String? = nil,
        name: Cloudflare.IamScimUserNameObject? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.IamScimUser {
        try await self.contract.accounts.scim.v2.users.create(
            accountId: self.accountId,
            CloudflareContracts27.Accounts.Scim.V2.Users.Request.Create(
                active: active,
                emails: emails,
                schemas: schemas,
                userName: userName,
                displayName: displayName,
                externalId: externalId,
                name: name
            )
        )
    }
}

extension Cloudflare.Path.Account.Scim.V2 {
    public struct Group: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let groupId: String
    }
}

extension Cloudflare.Path.Account.Scim.V2 {
    public func group(_ groupId: String) -> Cloudflare.Path.Account.Scim.V2.Group { .init(contract: contract, accountId: accountId, groupId: groupId) }
}

extension Cloudflare.Path.Account.Scim.V2.Group {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IamScimGroup { try await self.contract.accounts.scim.v2.groups.get(accountId: self.accountId, groupId: self.groupId) }

    public func replace(
        displayName: String,
        schemas: [String],
        externalId: String? = nil,
        members: [Cloudflare.IamScimGroupPatchMemberValue]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.IamScimGroup {
        try await self.contract.accounts.scim.v2.groups.replace(
            accountId: self.accountId,
            groupId: self.groupId,
            CloudflareContracts27.Accounts.Scim.V2.Groups.Request.Replace(displayName: displayName, schemas: schemas, externalId: externalId, members: members)
        )
    }

    public func update(operations: [Cloudflare.IamScimGroupPatchOperation], schemas: [String]) async throws(Cloudflare.Failure) -> Cloudflare.IamScimGroup {
        try await self.contract.accounts.scim.v2.groups.update(
            accountId: self.accountId,
            groupId: self.groupId,
            CloudflareContracts27.Accounts.Scim.V2.Groups.Request.Update(operations: operations, schemas: schemas)
        )
    }

    public func delete() async throws(Cloudflare.Failure) { try await self.contract.accounts.scim.v2.groups.delete(accountId: self.accountId, groupId: self.groupId) }
}

extension Cloudflare.Path.Account.Scim.V2 {
    public struct ResourceType: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let resourceTypeId: String
    }
}

extension Cloudflare.Path.Account.Scim.V2 {
    public func resourceType(_ resourceTypeId: String) -> Cloudflare.Path.Account.Scim.V2.ResourceType { .init(contract: contract, accountId: accountId, resourceTypeId: resourceTypeId) }
}

extension Cloudflare.Path.Account.Scim.V2.ResourceType {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IamScimResourceType {
        try await self.contract.accounts.scim.v2.resourceTypes.get(accountId: self.accountId, resourceTypeId: self.resourceTypeId)
    }
}

extension Cloudflare.Path.Account.Scim.V2 {
    public struct Schema: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let schemaId: String
    }
}

extension Cloudflare.Path.Account.Scim.V2 {
    public func schema(_ schemaId: String) -> Cloudflare.Path.Account.Scim.V2.Schema { .init(contract: contract, accountId: accountId, schemaId: schemaId) }
}

extension Cloudflare.Path.Account.Scim.V2.Schema {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IamScimSchema { try await self.contract.accounts.scim.v2.schemas.get(accountId: self.accountId, schemaId: self.schemaId) }
}

extension Cloudflare.Path.Account.Scim.V2 {
    public struct User: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let userId: String
    }
}

extension Cloudflare.Path.Account.Scim.V2 {
    public func user(_ userId: String) -> Cloudflare.Path.Account.Scim.V2.User { .init(contract: contract, accountId: accountId, userId: userId) }
}

extension Cloudflare.Path.Account.Scim.V2.User {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IamScimUser { try await self.contract.accounts.scim.v2.users.get(accountId: self.accountId, userId: self.userId) }

    public func replace(
        schemas: [String],
        userName: Coder::Coder.Text<Email::Email.Address>,
        active: Bool? = nil,
        displayName: String? = nil,
        emails: [Cloudflare.IamScimUserEmailObject]? = nil,
        externalId: String? = nil,
        name: Cloudflare.IamScimUserNameObject? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.IamScimUser {
        try await self.contract.accounts.scim.v2.users.replace(
            accountId: self.accountId,
            userId: self.userId,
            CloudflareContracts27.Accounts.Scim.V2.Users.Request.Replace(
                schemas: schemas,
                userName: userName,
                active: active,
                displayName: displayName,
                emails: emails,
                externalId: externalId,
                name: name
            )
        )
    }

    public func update(operations: [Cloudflare.IamScimPatchOperation], schemas: [String]) async throws(Cloudflare.Failure) -> Cloudflare.IamScimUser {
        try await self.contract.accounts.scim.v2.users.update(
            accountId: self.accountId,
            userId: self.userId,
            CloudflareContracts27.Accounts.Scim.V2.Users.Request.Update(operations: operations, schemas: schemas)
        )
    }

    public func delete() async throws(Cloudflare.Failure) { try await self.contract.accounts.scim.v2.users.delete(accountId: self.accountId, userId: self.userId) }
}

extension Cloudflare.Path.Account {
    public struct SecondaryDns: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var secondaryDns: Cloudflare.Path.Account.SecondaryDns { .init(contract: contract, accountId: accountId) }
}
