public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_22
public import Cloudflare_Contracts_23
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Contracts_8
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Cloudflare.Path.Account.Magic.Site {
    public struct Wans: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let siteId: String
    }
}

extension Cloudflare.Path.Account.Magic.Site {
    public var wans: Cloudflare.Path.Account.Magic.Site.Wans { .init(contract: contract, accountId: accountId, siteId: siteId) }
}

extension Cloudflare.Path.Account.Magic.Site.Wans {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.MagicWansCollectionResponse {
        try await self.contract.accounts.magic.sites.wans.list(accountId: self.accountId, siteId: self.siteId)
    }

    public func create(
        physport: Int64,
        healthCheckRate: CloudflareContracts8.Accounts.Magic.Sites.Wans.Request.Create.HealthCheckRate? = nil,
        loadBalanceInnerFlows: Bool? = nil,
        name: String? = nil,
        priority: Int64? = nil,
        provisionedDownloadKbps: Int64? = nil,
        provisionedUploadKbps: Int64? = nil,
        staticAddressing: Cloudflare.MagicWanStaticAddressingCreateRequest? = nil,
        vlanTag: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicWansCollectionResponse {
        try await self.contract.accounts.magic.sites.wans.create(
            accountId: self.accountId,
            siteId: self.siteId,
            CloudflareContracts8.Accounts.Magic.Sites.Wans.Request.Create(
                physport: physport,
                healthCheckRate: healthCheckRate,
                loadBalanceInnerFlows: loadBalanceInnerFlows,
                name: name,
                priority: priority,
                provisionedDownloadKbps: provisionedDownloadKbps,
                provisionedUploadKbps: provisionedUploadKbps,
                staticAddressing: staticAddressing,
                vlanTag: vlanTag
            )
        )
    }
}

extension Cloudflare.Path.Account.Magic.Site {
    public struct Acl: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let siteId: String
        package let aclId: String
    }
}

extension Cloudflare.Path.Account.Magic.Site {
    public func acl(_ aclId: String) -> Cloudflare.Path.Account.Magic.Site.Acl { .init(contract: contract, accountId: accountId, siteId: siteId, aclId: aclId) }
}

extension Cloudflare.Path.Account.Magic.Site.Acl {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MagicAclSingleResponse {
        try await self.contract.accounts.magic.sites.acls.get(accountId: self.accountId, siteId: self.siteId, aclId: self.aclId)
    }

    public func replace(
        description: String? = nil,
        forwardLocally: Bool? = nil,
        lan1: Cloudflare.MagicLanAclConfiguration? = nil,
        lan2: Cloudflare.MagicLanAclConfiguration? = nil,
        name: String? = nil,
        protocols: [CloudflareContracts8.Accounts.Magic.Sites.Acls.Request.Replace.Protocols]? = nil,
        unidirectional: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicAclModifiedResponse {
        try await self.contract.accounts.magic.sites.acls.replace(
            accountId: self.accountId,
            siteId: self.siteId,
            aclId: self.aclId,
            CloudflareContracts8.Accounts.Magic.Sites.Acls.Request.Replace(
                description: description,
                forwardLocally: forwardLocally,
                lan1: lan1,
                lan2: lan2,
                name: name,
                protocols: protocols,
                unidirectional: unidirectional
            )
        )
    }

    public func update(
        description: String? = nil,
        forwardLocally: Bool? = nil,
        lan1: Cloudflare.MagicLanAclConfiguration? = nil,
        lan2: Cloudflare.MagicLanAclConfiguration? = nil,
        name: String? = nil,
        protocols: [CloudflareContracts8.Accounts.Magic.Sites.Acls.Request.Update.Protocols]? = nil,
        unidirectional: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicAclModifiedResponse {
        try await self.contract.accounts.magic.sites.acls.update(
            accountId: self.accountId,
            siteId: self.siteId,
            aclId: self.aclId,
            CloudflareContracts8.Accounts.Magic.Sites.Acls.Request.Update(
                description: description,
                forwardLocally: forwardLocally,
                lan1: lan1,
                lan2: lan2,
                name: name,
                protocols: protocols,
                unidirectional: unidirectional
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.MagicAclDeletedResponse {
        try await self.contract.accounts.magic.sites.acls.delete(accountId: self.accountId, siteId: self.siteId, aclId: self.aclId)
    }
}

extension Cloudflare.Path.Account.Magic.Site {
    public struct AppConfig: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let siteId: String
        package let appConfigId: String
    }
}

extension Cloudflare.Path.Account.Magic.Site {
    public func appConfig(_ appConfigId: String) -> Cloudflare.Path.Account.Magic.Site.AppConfig { .init(contract: contract, accountId: accountId, siteId: siteId, appConfigId: appConfigId) }
}

extension Cloudflare.Path.Account.Magic.Site.AppConfig {
    public func replace(
        accountAppId: String? = nil,
        breakout: Bool? = nil,
        managedAppId: String? = nil,
        preferredWans: [String]? = nil,
        priority: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicAppConfigSingleResponse {
        try await self.contract.accounts.magic.sites.appConfigs.replace(
            accountId: self.accountId,
            siteId: self.siteId,
            appConfigId: self.appConfigId,
            CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.Request.Replace(
                accountAppId: accountAppId,
                breakout: breakout,
                managedAppId: managedAppId,
                preferredWans: preferredWans,
                priority: priority
            )
        )
    }

    public func update(
        accountAppId: String? = nil,
        breakout: Bool? = nil,
        managedAppId: String? = nil,
        preferredWans: [String]? = nil,
        priority: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicAppConfigSingleResponse {
        try await self.contract.accounts.magic.sites.appConfigs.update(
            accountId: self.accountId,
            siteId: self.siteId,
            appConfigId: self.appConfigId,
            CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.Request.Update(
                accountAppId: accountAppId,
                breakout: breakout,
                managedAppId: managedAppId,
                preferredWans: preferredWans,
                priority: priority
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.MagicAppConfigSingleResponse {
        try await self.contract.accounts.magic.sites.appConfigs.delete(accountId: self.accountId, siteId: self.siteId, appConfigId: self.appConfigId)
    }
}

extension Cloudflare.Path.Account.Magic.Site {
    public struct Lan: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let siteId: String
        package let lanId: String
    }
}

extension Cloudflare.Path.Account.Magic.Site {
    public func lan(_ lanId: String) -> Cloudflare.Path.Account.Magic.Site.Lan { .init(contract: contract, accountId: accountId, siteId: siteId, lanId: lanId) }
}

extension Cloudflare.Path.Account.Magic.Site.Lan {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MagicLanSingleResponse {
        try await self.contract.accounts.magic.sites.lans.get(accountId: self.accountId, siteId: self.siteId, lanId: self.lanId)
    }

    public func replace(
        bondId: Int64? = nil,
        haLink: Bool? = nil,
        isBreakout: Bool? = nil,
        isPrioritized: Bool? = nil,
        name: String? = nil,
        nat: Cloudflare.MagicNat? = nil,
        physport: Int64? = nil,
        remoteSubnets: [Cloudflare.MagicRemoteSubnet]? = nil,
        routedSubnets: [Cloudflare.MagicRoutedSubnet]? = nil,
        staticAddressing: Cloudflare.MagicLanStaticAddressing? = nil,
        vlanTag: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicLanModifiedResponse {
        try await self.contract.accounts.magic.sites.lans.replace(
            accountId: self.accountId,
            siteId: self.siteId,
            lanId: self.lanId,
            CloudflareContracts8.Accounts.Magic.Sites.Lans.Request.Replace(
                bondId: bondId,
                haLink: haLink,
                isBreakout: isBreakout,
                isPrioritized: isPrioritized,
                name: name,
                nat: nat,
                physport: physport,
                remoteSubnets: remoteSubnets,
                routedSubnets: routedSubnets,
                staticAddressing: staticAddressing,
                vlanTag: vlanTag
            )
        )
    }

    public func update(
        bondId: Int64? = nil,
        haLink: Bool? = nil,
        isBreakout: Bool? = nil,
        isPrioritized: Bool? = nil,
        name: String? = nil,
        nat: Cloudflare.MagicNat? = nil,
        physport: Int64? = nil,
        remoteSubnets: [Cloudflare.MagicRemoteSubnet]? = nil,
        routedSubnets: [Cloudflare.MagicRoutedSubnet]? = nil,
        staticAddressing: Cloudflare.MagicLanStaticAddressing? = nil,
        vlanTag: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicLanModifiedResponse {
        try await self.contract.accounts.magic.sites.lans.update(
            accountId: self.accountId,
            siteId: self.siteId,
            lanId: self.lanId,
            CloudflareContracts8.Accounts.Magic.Sites.Lans.Request.Update(
                bondId: bondId,
                haLink: haLink,
                isBreakout: isBreakout,
                isPrioritized: isPrioritized,
                name: name,
                nat: nat,
                physport: physport,
                remoteSubnets: remoteSubnets,
                routedSubnets: routedSubnets,
                staticAddressing: staticAddressing,
                vlanTag: vlanTag
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.MagicLanDeletedResponse {
        try await self.contract.accounts.magic.sites.lans.delete(accountId: self.accountId, siteId: self.siteId, lanId: self.lanId)
    }
}

extension Cloudflare.Path.Account.Magic.Site {
    public struct Wan: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let siteId: String
        package let wanId: String
    }
}

extension Cloudflare.Path.Account.Magic.Site {
    public func wan(_ wanId: String) -> Cloudflare.Path.Account.Magic.Site.Wan { .init(contract: contract, accountId: accountId, siteId: siteId, wanId: wanId) }
}

extension Cloudflare.Path.Account.Magic.Site.Wan {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MagicWanSingleResponse {
        try await self.contract.accounts.magic.sites.wans.get(accountId: self.accountId, siteId: self.siteId, wanId: self.wanId)
    }

    public func replace(
        healthCheckRate: CloudflareContracts8.Accounts.Magic.Sites.Wans.Request.Replace.HealthCheckRate? = nil,
        loadBalanceInnerFlows: Bool? = nil,
        name: String? = nil,
        physport: Int64? = nil,
        priority: Int64? = nil,
        provisionedDownloadKbps: Int64? = nil,
        provisionedUploadKbps: Int64? = nil,
        staticAddressing: Cloudflare.MagicWanStaticAddressingUpdate? = nil,
        vlanTag: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicWanModifiedResponse {
        try await self.contract.accounts.magic.sites.wans.replace(
            accountId: self.accountId,
            siteId: self.siteId,
            wanId: self.wanId,
            CloudflareContracts8.Accounts.Magic.Sites.Wans.Request.Replace(
                healthCheckRate: healthCheckRate,
                loadBalanceInnerFlows: loadBalanceInnerFlows,
                name: name,
                physport: physport,
                priority: priority,
                provisionedDownloadKbps: provisionedDownloadKbps,
                provisionedUploadKbps: provisionedUploadKbps,
                staticAddressing: staticAddressing,
                vlanTag: vlanTag
            )
        )
    }

    public func update(
        healthCheckRate: CloudflareContracts8.Accounts.Magic.Sites.Wans.Request.Update.HealthCheckRate? = nil,
        loadBalanceInnerFlows: Bool? = nil,
        name: String? = nil,
        physport: Int64? = nil,
        priority: Int64? = nil,
        provisionedDownloadKbps: Int64? = nil,
        provisionedUploadKbps: Int64? = nil,
        staticAddressing: Cloudflare.MagicWanStaticAddressingUpdate? = nil,
        vlanTag: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicWanModifiedResponse {
        try await self.contract.accounts.magic.sites.wans.update(
            accountId: self.accountId,
            siteId: self.siteId,
            wanId: self.wanId,
            CloudflareContracts8.Accounts.Magic.Sites.Wans.Request.Update(
                healthCheckRate: healthCheckRate,
                loadBalanceInnerFlows: loadBalanceInnerFlows,
                name: name,
                physport: physport,
                priority: priority,
                provisionedDownloadKbps: provisionedDownloadKbps,
                provisionedUploadKbps: provisionedUploadKbps,
                staticAddressing: staticAddressing,
                vlanTag: vlanTag
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.MagicWanDeletedResponse {
        try await self.contract.accounts.magic.sites.wans.delete(accountId: self.accountId, siteId: self.siteId, wanId: self.wanId)
    }
}

extension Cloudflare.Path.Account {
    public struct ManagedDefense: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var managedDefense: Cloudflare.Path.Account.ManagedDefense { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.ManagedDefense {
    public struct VulnerabilityDiscovery: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.ManagedDefense {
    public var vulnerabilityDiscovery: Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery {
    public struct Repos: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery {
    public var repos: Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery.Repos { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery.Repos {
    public func list(limit: Int64? = nil, cursor: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryListResponse {
        try await self.contract.accounts.managedDefense.vulnerabilityDiscovery.repos.list(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Request.ListQuery(limit: limit, cursor: cursor)
        )
    }

    public func create(
        name: String,
        workerScriptName: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreateRepositoryResponse {
        try await self.contract.accounts.managedDefense.vulnerabilityDiscovery.repos.create(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Request.Create(name: name, workerScriptName: workerScriptName)
        ).body
    }

    public func createReply(
        name: String,
        workerScriptName: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Cloudflare.ManagedDefenseVulnerabilityDiscoveryCreateRepositoryResponse> {
        try await self.contract.accounts.managedDefense.vulnerabilityDiscovery.repos.create(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Request.Create(name: name, workerScriptName: workerScriptName)
        )
    }
}

extension Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery {
    public struct Scans: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery {
    public var scans: Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery.Scans { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery.Scans {
    public func list(
        limit: Int64? = nil,
        cursor: String? = nil,
        status: CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.ListQuery.Status? = nil,
        repo: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanListResponse {
        try await self.contract.accounts.managedDefense.vulnerabilityDiscovery.scans.list(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.ListQuery(limit: limit, cursor: cursor, status: status, repo: repo)
        )
    }

    public func create(
        repos: [CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.Create.Repos],
        telemetryWindow: Cloudflare.ManagedDefenseVulnerabilityDiscoveryTelemetryWindow? = nil,
        idempotencyKey: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanResponse {
        try await self.contract.accounts.managedDefense.vulnerabilityDiscovery.scans.create(
            accountId: self.accountId,
            CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Scans.Request.Create(repos: repos, telemetryWindow: telemetryWindow)
        )
    }
}

extension Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery {
    public struct Repo: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let repoId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery {
    public func repo(_ repoId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery.Repo {
        .init(contract: contract, accountId: accountId, repoId: repoId)
    }
}

extension Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery.Repo {
    public func get(scanLimit: Int64? = nil, scanCursor: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryResponse {
        try await self.contract.accounts.managedDefense.vulnerabilityDiscovery.repos.get(
            accountId: self.accountId,
            repoId: self.repoId,
            CloudflareContracts22.Accounts.ManagedDefense.VulnerabilityDiscovery.Repos.Request.GetQuery(scanLimit: scanLimit, scanCursor: scanCursor)
        )
    }

    public func token() async throws(Cloudflare.Failure) -> Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepositoryTokenResponse {
        try await self.contract.accounts.managedDefense.vulnerabilityDiscovery.repos.token(accountId: self.accountId, repoId: self.repoId)
    }
}

extension Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery.Repo {
    public struct Scans: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let repoId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery.Repo {
    public var scans: Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery.Repo.Scans { .init(contract: contract, accountId: accountId, repoId: repoId) }
}

extension Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery.Repo {
    public struct Scan: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let repoId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery.Repo {
    public func scan(_ scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery.Repo.Scan {
        .init(contract: contract, accountId: accountId, repoId: repoId, scanId: scanId)
    }
}

extension Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery.Repo.Scan {
    public struct Report: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let repoId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery.Repo.Scan {
    public var report: Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery.Repo.Scan.Report { .init(contract: contract, accountId: accountId, repoId: repoId, scanId: scanId) }
}

extension Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery.Repo.Scan.Report {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ManagedDefenseVulnerabilityDiscoveryCuratedReportResponse {
        try await self.contract.accounts.managedDefense.vulnerabilityDiscovery.repos.scans.report.get(accountId: self.accountId, repoId: self.repoId, scanId: self.scanId)
    }
}

extension Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery {
    public struct Scan: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery {
    public func scan(_ scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery.Scan {
        .init(contract: contract, accountId: accountId, scanId: scanId)
    }
}

extension Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery.Scan {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanResponse {
        try await self.contract.accounts.managedDefense.vulnerabilityDiscovery.scans.get(accountId: self.accountId, scanId: self.scanId)
    }
}

extension Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery.Scan {
    public struct Report: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery.Scan {
    public var report: Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery.Scan.Report { .init(contract: contract, accountId: accountId, scanId: scanId) }
}

extension Cloudflare.Path.Account.ManagedDefense.VulnerabilityDiscovery.Scan.Report {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedCuratedReportResponse {
        try await self.contract.accounts.managedDefense.vulnerabilityDiscovery.scans.report.get(accountId: self.accountId, scanId: self.scanId)
    }
}

extension Cloudflare.Path.Account {
    public struct Media: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var media: Cloudflare.Path.Account.Media { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Media {
    public func list(
        status: CloudflareContracts23.Accounts.Media.Request.ListQuery.Status? = nil,
        creator: String? = nil,
        type: String? = nil,
        asc: Bool? = nil,
        videoName: String? = nil,
        search: String? = nil,
        start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        includeCounts: Bool? = nil,
        id: String? = nil,
        name: String? = nil,
        liveInputId: String? = nil,
        before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        limit: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.StreamVideoResponseCollection {
        try await self.contract.accounts.media.list(
            accountId: self.accountId,
            CloudflareContracts23.Accounts.Media.Request.ListQuery(
                status: status,
                creator: creator,
                type: type,
                asc: asc,
                videoName: videoName,
                search: search,
                start: start,
                end: end,
                includeCounts: includeCounts,
                id: id,
                name: name,
                liveInputId: liveInputId,
                before: before,
                after: after,
                limit: limit
            )
        )
    }

    public func create(uploadLength: Int64, directUser: Bool? = nil, uploadCreator: String? = nil, uploadMetadata: String? = nil) async throws(Cloudflare.Failure) {
        _ = try await self.contract.accounts.media.create(
            accountId: self.accountId,
            CloudflareContracts23.Accounts.Media.Request.CreateQuery(directUser: directUser),
            CloudflareContracts23.Accounts.Media.Request.CreateHeaders(uploadLength: uploadLength, uploadCreator: uploadCreator, uploadMetadata: uploadMetadata)
        )
    }

    public func createReply(
        uploadLength: Int64,
        directUser: Bool? = nil,
        uploadCreator: String? = nil,
        uploadMetadata: String? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts23.Accounts.Media.Reply.CreateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.accounts.media.create(
            accountId: self.accountId,
            CloudflareContracts23.Accounts.Media.Request.CreateQuery(directUser: directUser),
            CloudflareContracts23.Accounts.Media.Request.CreateHeaders(uploadLength: uploadLength, uploadCreator: uploadCreator, uploadMetadata: uploadMetadata)
        )
    }
}
