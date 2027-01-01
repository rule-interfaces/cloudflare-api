public import Byte
public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_19
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Contracts_5
public import Cloudflare_Contracts_6
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import Coder
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Cloudflare.Path.Account.Dlp.Dataset.Versions {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let version: Int64
    }
}

extension Cloudflare.Path.Account.Dlp.Dataset.Versions {
    public func callAsFunction(_ version: Int64) -> Cloudflare.Path.Account.Dlp.Dataset.Versions.Item { .init(contract: contract, accountId: accountId, datasetId: datasetId, version: version) }
}

extension Cloudflare.Path.Account.Dlp.Dataset.Versions.Item {
    public func update(_ request: [Cloudflare.DlpNewDatasetColumn]) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Datasets.Versions.Reply.Update {
        try await self.contract.accounts.dlp.datasets.versions.update(accountId: self.accountId, datasetId: self.datasetId, version: self.version, request)
    }
}

extension Cloudflare.Path.Account.Dlp.Dataset.Versions.Item {
    public struct Entries: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let version: Int64
    }
}

extension Cloudflare.Path.Account.Dlp.Dataset.Versions.Item {
    public var entries: Cloudflare.Path.Account.Dlp.Dataset.Versions.Item.Entries { .init(contract: contract, accountId: accountId, datasetId: datasetId, version: version) }
}

extension Cloudflare.Path.Account.Dlp.Dataset.Versions.Item {
    public struct Entry: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let version: Int64
        package let entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp.Dataset.Versions.Item {
    public func entry(_ entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Dlp.Dataset.Versions.Item.Entry {
        .init(contract: contract, accountId: accountId, datasetId: datasetId, version: version, entryId: entryId)
    }
}

extension Cloudflare.Path.Account.Dlp.Dataset.Versions.Item.Entry {
    public func update(_ request: [Byte]) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Datasets.Versions.Entries.Reply.Update {
        try await self.contract.accounts.dlp.datasets.versions.entries.update(accountId: self.accountId, datasetId: self.datasetId, version: self.version, entryId: self.entryId, request)
    }
}

extension Cloudflare.Path.Account.Dlp {
    public struct DocumentFingerprint: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let documentFingerprintId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp {
    public func documentFingerprint(_ documentFingerprintId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Dlp.DocumentFingerprint {
        .init(contract: contract, accountId: accountId, documentFingerprintId: documentFingerprintId)
    }
}

extension Cloudflare.Path.Account.Dlp.DocumentFingerprint {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Get {
        try await self.contract.accounts.dlp.documentFingerprints.get(accountId: self.accountId, documentFingerprintId: self.documentFingerprintId)
    }

    public func update(
        description: String? = nil,
        matchPercent: Int32? = nil,
        name: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Update {
        try await self.contract.accounts.dlp.documentFingerprints.update(
            accountId: self.accountId,
            documentFingerprintId: self.documentFingerprintId,
            CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Request.Update(description: description, matchPercent: matchPercent, name: name)
        )
    }

    public func replace(file: HTTP.Body.Multipart.File) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Reply.Replace {
        try await self.contract.accounts.dlp.documentFingerprints.replace(
            accountId: self.accountId,
            documentFingerprintId: self.documentFingerprintId,
            CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Request.Replace(file: file)
        )
    }

    public func delete() async throws(Cloudflare.Failure) {
        try await self.contract.accounts.dlp.documentFingerprints.delete(accountId: self.accountId, documentFingerprintId: self.documentFingerprintId)
    }
}

extension Cloudflare.Path.Account.Dlp {
    public struct Profile: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp {
    public func profile(_ profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Dlp.Profile { .init(contract: contract, accountId: accountId, profileId: profileId) }
}

extension Cloudflare.Path.Account.Dlp.Profile {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Reply.Get {
        try await self.contract.accounts.dlp.profiles.get(accountId: self.accountId, profileId: self.profileId)
    }
}

extension Cloudflare.Path.Account.Dlp {
    public struct SensitivityGroup: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sensitivityGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp {
    public func sensitivityGroup(_ sensitivityGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Dlp.SensitivityGroup {
        .init(contract: contract, accountId: accountId, sensitivityGroupId: sensitivityGroupId)
    }
}

extension Cloudflare.Path.Account.Dlp.SensitivityGroup {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Reply.Get {
        try await self.contract.accounts.dlp.sensitivityGroups.get(accountId: self.accountId, sensitivityGroupId: self.sensitivityGroupId)
    }

    public func replace(
        description: String? = nil,
        levels: [Cloudflare.DlpSensitivityGroupLevelUpdate]? = nil,
        name: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Reply.Replace {
        try await self.contract.accounts.dlp.sensitivityGroups.replace(
            accountId: self.accountId,
            sensitivityGroupId: self.sensitivityGroupId,
            CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Request.Replace(description: description, levels: levels, name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Reply.Delete {
        try await self.contract.accounts.dlp.sensitivityGroups.delete(accountId: self.accountId, sensitivityGroupId: self.sensitivityGroupId)
    }
}

extension Cloudflare.Path.Account.Dlp.SensitivityGroup {
    public struct LevelOrder: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sensitivityGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp.SensitivityGroup {
    public var levelOrder: Cloudflare.Path.Account.Dlp.SensitivityGroup.LevelOrder { .init(contract: contract, accountId: accountId, sensitivityGroupId: sensitivityGroupId) }
}

extension Cloudflare.Path.Account.Dlp.SensitivityGroup.LevelOrder {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.SensitivityGroups.LevelOrder.Reply.Get {
        try await self.contract.accounts.dlp.sensitivityGroups.levelOrder.get(accountId: self.accountId, sensitivityGroupId: self.sensitivityGroupId)
    }

    public func replace(levelIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.SensitivityGroups.LevelOrder.Reply.Replace {
        try await self.contract.accounts.dlp.sensitivityGroups.levelOrder.replace(
            accountId: self.accountId,
            sensitivityGroupId: self.sensitivityGroupId,
            CloudflareContracts5.Accounts.Dlp.SensitivityGroups.LevelOrder.Request.Replace(levelIds: levelIds)
        )
    }
}

extension Cloudflare.Path.Account.Dlp.SensitivityGroup {
    public struct Levels: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sensitivityGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp.SensitivityGroup {
    public var levels: Cloudflare.Path.Account.Dlp.SensitivityGroup.Levels { .init(contract: contract, accountId: accountId, sensitivityGroupId: sensitivityGroupId) }
}

extension Cloudflare.Path.Account.Dlp.SensitivityGroup.Levels {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Levels.Reply.List {
        try await self.contract.accounts.dlp.sensitivityGroups.levels.list(accountId: self.accountId, sensitivityGroupId: self.sensitivityGroupId)
    }

    public func create(name: String, description: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Levels.Reply.Create {
        try await self.contract.accounts.dlp.sensitivityGroups.levels.create(
            accountId: self.accountId,
            sensitivityGroupId: self.sensitivityGroupId,
            CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Levels.Request.Create(name: name, description: description)
        )
    }
}

extension Cloudflare.Path.Account.Dlp.SensitivityGroup {
    public struct SensitivityLevel: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sensitivityGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let sensitivityLevelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp.SensitivityGroup {
    public func sensitivityLevel(_ sensitivityLevelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Dlp.SensitivityGroup.SensitivityLevel {
        .init(contract: contract, accountId: accountId, sensitivityGroupId: sensitivityGroupId, sensitivityLevelId: sensitivityLevelId)
    }
}

extension Cloudflare.Path.Account.Dlp.SensitivityGroup.SensitivityLevel {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Levels.Reply.Get {
        try await self.contract.accounts.dlp.sensitivityGroups.levels.get(accountId: self.accountId, sensitivityGroupId: self.sensitivityGroupId, sensitivityLevelId: self.sensitivityLevelId)
    }

    public func replace(description: String? = nil, name: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Levels.Reply.Replace {
        try await self.contract.accounts.dlp.sensitivityGroups.levels.replace(
            accountId: self.accountId,
            sensitivityGroupId: self.sensitivityGroupId,
            sensitivityLevelId: self.sensitivityLevelId,
            CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Levels.Request.Replace(description: description, name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Levels.Reply.Delete {
        try await self.contract.accounts.dlp.sensitivityGroups.levels.delete(accountId: self.accountId, sensitivityGroupId: self.sensitivityGroupId, sensitivityLevelId: self.sensitivityLevelId)
    }
}

extension Cloudflare.Path.Account.Dlp {
    public struct Validator: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let validatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp {
    public func validator(_ validatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Dlp.Validator {
        .init(contract: contract, accountId: accountId, validatorId: validatorId)
    }
}

extension Cloudflare.Path.Account.Dlp.Validator {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Validators.Reply.Get {
        try await self.contract.accounts.dlp.validators.get(accountId: self.accountId, validatorId: self.validatorId)
    }
}

extension Cloudflare.Path.Account {
    public struct Dls: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var dls: Cloudflare.Path.Account.Dls { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dls {
    public struct RegionalServices: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dls {
    public var regionalServices: Cloudflare.Path.Account.Dls.RegionalServices { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dls.RegionalServices {
    public struct PrefixBindings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dls.RegionalServices {
    public var prefixBindings: Cloudflare.Path.Account.Dls.RegionalServices.PrefixBindings { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dls.RegionalServices.PrefixBindings {
    public func list(cursor: String? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.DlsPrefixBindingPaginatedListResponse {
        try await self.contract.accounts.dls.regionalServices.prefixBindings.list(
            accountId: self.accountId,
            CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.Request.ListQuery(cursor: cursor, perPage: perPage)
        )
    }

    public func create(cidr: String, prefixId: String, regionKey: String) async throws(Cloudflare.Failure) -> Cloudflare.DlsPrefixBindingResponse {
        try await self.contract.accounts.dls.regionalServices.prefixBindings.create(
            accountId: self.accountId,
            CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.Request.Create(cidr: cidr, prefixId: prefixId, regionKey: regionKey)
        )
    }
}

extension Cloudflare.Path.Account.Dls.RegionalServices {
    public struct Binding: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bindingId: String
    }
}

extension Cloudflare.Path.Account.Dls.RegionalServices {
    public func binding(_ bindingId: String) -> Cloudflare.Path.Account.Dls.RegionalServices.Binding { .init(contract: contract, accountId: accountId, bindingId: bindingId) }
}

extension Cloudflare.Path.Account.Dls.RegionalServices.Binding {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.DlsPrefixBindingResponse {
        try await self.contract.accounts.dls.regionalServices.prefixBindings.get(accountId: self.accountId, bindingId: self.bindingId)
    }

    public func update(regionKey: String) async throws(Cloudflare.Failure) -> Cloudflare.DlsPrefixBindingResponse {
        try await self.contract.accounts.dls.regionalServices.prefixBindings.update(
            accountId: self.accountId,
            bindingId: self.bindingId,
            CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.Request.Update(regionKey: regionKey)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DlsGoodResponse {
        try await self.contract.accounts.dls.regionalServices.prefixBindings.delete(accountId: self.accountId, bindingId: self.bindingId)
    }
}

extension Cloudflare.Path.Account.Dls {
    public struct Regions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dls {
    public var regions: Cloudflare.Path.Account.Dls.Regions { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dls.Regions {
    public func list(
        cursor: String? = nil,
        perPage: Int64? = nil,
        type: CloudflareContracts19.Accounts.Dls.Regions.Request.ListQuery.TypeValue? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.DlsRegionPublicPaginatedListResponse {
        try await self.contract.accounts.dls.regions.list(accountId: self.accountId, CloudflareContracts19.Accounts.Dls.Regions.Request.ListQuery(cursor: cursor, perPage: perPage, type: type))
    }
}

extension Cloudflare.Path.Account.Dls {
    public struct Region: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let regionId: String
    }
}

extension Cloudflare.Path.Account.Dls {
    public func region(_ regionId: String) -> Cloudflare.Path.Account.Dls.Region { .init(contract: contract, accountId: accountId, regionId: regionId) }
}

extension Cloudflare.Path.Account.Dls.Region {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.DlsFetchPublicRegionResponse {
        try await self.contract.accounts.dls.regions.get(accountId: self.accountId, regionId: self.regionId)
    }
}

extension Cloudflare.Path.Account {
    public struct DnsFirewall: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var dnsFirewall: Cloudflare.Path.Account.DnsFirewall { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DnsFirewall {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.DnsFirewallDnsFirewallResponseCollection {
        try await self.contract.accounts.dnsFirewall.list(accountId: self.accountId, CloudflareContracts19.Accounts.DnsFirewall.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(
        name: String,
        upstreamIps: [CloudflareContracts19.Accounts.DnsFirewall.Request.Create.UpstreamIps],
        attackMitigation: Cloudflare.DnsFirewallAttackMitigation? = nil,
        deprecateAnyRequests: Bool? = nil,
        ecsFallback: Bool? = nil,
        maximumCacheTtl: Int64? = nil,
        minimumCacheTtl: Int64? = nil,
        negativeCacheTtl: Int64? = nil,
        ratelimit: Int64? = nil,
        retries: Int64? = nil,
        dnsFirewallIpCount: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.DnsFirewallDnsFirewallSingleResponse {
        try await self.contract.accounts.dnsFirewall.create(
            accountId: self.accountId,
            CloudflareContracts19.Accounts.DnsFirewall.Request.Create(
                name: name,
                upstreamIps: upstreamIps,
                attackMitigation: attackMitigation,
                deprecateAnyRequests: deprecateAnyRequests,
                ecsFallback: ecsFallback,
                maximumCacheTtl: maximumCacheTtl,
                minimumCacheTtl: minimumCacheTtl,
                negativeCacheTtl: negativeCacheTtl,
                ratelimit: ratelimit,
                retries: retries,
                dnsFirewallIpCount: dnsFirewallIpCount
            )
        )
    }
}

extension Cloudflare.Path.Account {
    public struct DnsRecords: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var dnsRecords: Cloudflare.Path.Account.DnsRecords { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DnsRecords {
    public struct Usage: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.DnsRecords {
    public var usage: Cloudflare.Path.Account.DnsRecords.Usage { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DnsRecords.Usage {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseAccountUsage { try await self.contract.accounts.dnsRecords.usage.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account {
    public struct DnsSettings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var dnsSettings: Cloudflare.Path.Account.DnsSettings { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DnsSettings {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsDnsResponseSingle { try await self.contract.accounts.dnsSettings.get(accountId: self.accountId) }

    public func update(enforceDnsOnly: Bool? = nil, zoneDefaults: Cloudflare.DnsSettingsDnsSettingsAccountPatch? = nil) async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsDnsResponseSingle {
        try await self.contract.accounts.dnsSettings.update(
            accountId: self.accountId,
            CloudflareContracts19.Accounts.DnsSettings.Request.Update(enforceDnsOnly: enforceDnsOnly, zoneDefaults: zoneDefaults)
        )
    }
}

extension Cloudflare.Path.Account.DnsSettings {
    public struct NameserverSets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.DnsSettings {
    public var nameserverSets: Cloudflare.Path.Account.DnsSettings.NameserverSets { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DnsSettings.NameserverSets {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsNameserverSetResponseCollection {
        try await self.contract.accounts.dnsSettings.nameserverSets.list(
            accountId: self.accountId,
            CloudflareContracts19.Accounts.DnsSettings.NameserverSets.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func create(
        name: String,
        nameservers: [Cloudflare.DnsSettingsNameserverSetCreateMember],
        advanced: Bool? = nil,
        ipSet: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsNameserverSetResponseSingle {
        try await self.contract.accounts.dnsSettings.nameserverSets.create(
            accountId: self.accountId,
            CloudflareContracts19.Accounts.DnsSettings.NameserverSets.Request.Create(name: name, nameservers: nameservers, advanced: advanced, ipSet: ipSet)
        )
    }
}

extension Cloudflare.Path.Account.DnsSettings {
    public struct Views: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.DnsSettings {
    public var views: Cloudflare.Path.Account.DnsSettings.Views { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DnsSettings.Views {
    public func list(
        name: String? = nil,
        nameExact: String? = nil,
        nameContains: String? = nil,
        nameStartswith: String? = nil,
        nameEndswith: String? = nil,
        zoneId: String? = nil,
        zoneName: String? = nil,
        match: CloudflareContracts19.Accounts.DnsSettings.Views.Request.ListQuery.Match? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts19.Accounts.DnsSettings.Views.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts19.Accounts.DnsSettings.Views.Request.ListQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsDnsViewResponseCollection {
        try await self.contract.accounts.dnsSettings.views.list(
            accountId: self.accountId,
            CloudflareContracts19.Accounts.DnsSettings.Views.Request.ListQuery(
                name: name,
                nameExact: nameExact,
                nameContains: nameContains,
                nameStartswith: nameStartswith,
                nameEndswith: nameEndswith,
                zoneId: zoneId,
                zoneName: zoneName,
                match: match,
                page: page,
                perPage: perPage,
                order: order,
                direction: direction
            )
        )
    }

    public func create(
        name: String,
        zones: [String],
        createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.DnsSettingsDnsViewResponseSingle {
        try await self.contract.accounts.dnsSettings.views.create(
            accountId: self.accountId,
            CloudflareContracts19.Accounts.DnsSettings.Views.Request.Create(name: name, zones: zones, createdTime: createdTime, modifiedTime: modifiedTime)
        )
    }
}
