public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_14
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Account.Billing.Policy {
    public struct Audit: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Billing.Policy {
    public var audit: Cloudflare.Path.Account.Billing.Policy.Audit { .init(contract: contract, accountId: accountId, policyId: policyId) }
}

extension Cloudflare.Path.Account.Billing.Policy.Audit {
    public func list(
        limit: Int64? = nil,
        period: CloudflareContracts14.Accounts.Billing.SpendPolicies.Audit.Request.ListQuery.Period? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillingSpendPoliciesPolicyAuditResponse {
        try await self.contract.accounts.billing.spendPolicies.audit.list(
            accountId: self.accountId,
            policyId: self.policyId,
            CloudflareContracts14.Accounts.Billing.SpendPolicies.Audit.Request.ListQuery(limit: limit, period: period)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct BotnetFeed: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var botnetFeed: Cloudflare.Path.Account.BotnetFeed { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BotnetFeed {
    public struct Asn: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BotnetFeed {
    public var asn: Cloudflare.Path.Account.BotnetFeed.Asn { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BotnetFeed {
    public struct Configs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BotnetFeed {
    public var configs: Cloudflare.Path.Account.BotnetFeed.Configs { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BotnetFeed.Configs {
    public struct Asn: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BotnetFeed.Configs {
    public var asn: Cloudflare.Path.Account.BotnetFeed.Configs.Asn { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BotnetFeed.Configs.Asn {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn.Reply.Get {
        try await self.contract.accounts.botnetFeed.configs.asn.get(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.BotnetFeed.Configs {
    public struct AsnStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let asnId: Int64
    }
}

extension Cloudflare.Path.Account.BotnetFeed.Configs {
    public func asn(_ asnId: Int64) -> Cloudflare.Path.Account.BotnetFeed.Configs.AsnStep { .init(contract: contract, accountId: accountId, asnId: asnId) }
}

extension Cloudflare.Path.Account.BotnetFeed.Configs.AsnStep {
    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts14.Accounts.BotnetFeed.Configs.Asn.Reply.Delete {
        try await self.contract.accounts.botnetFeed.configs.asn.delete(accountId: self.accountId, asnId: self.asnId)
    }
}

extension Cloudflare.Path.Account.BotnetFeed {
    public struct AsnStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let asnId: Int64
    }
}

extension Cloudflare.Path.Account.BotnetFeed {
    public func asn(_ asnId: Int64) -> Cloudflare.Path.Account.BotnetFeed.AsnStep { .init(contract: contract, accountId: accountId, asnId: asnId) }
}

extension Cloudflare.Path.Account.BotnetFeed.AsnStep {
    public struct DayReport: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let asnId: Int64
    }
}

extension Cloudflare.Path.Account.BotnetFeed.AsnStep {
    public var dayReport: Cloudflare.Path.Account.BotnetFeed.AsnStep.DayReport { .init(contract: contract, accountId: accountId, asnId: asnId) }
}

extension Cloudflare.Path.Account.BotnetFeed.AsnStep.DayReport {
    public func get(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts14.Accounts.BotnetFeed.Asn.DayReport.Reply.Get {
        try await self.contract.accounts.botnetFeed.asn.dayReport.get(
            accountId: self.accountId,
            asnId: self.asnId,
            CloudflareContracts14.Accounts.BotnetFeed.Asn.DayReport.Request.GetQuery(date: date)
        )
    }
}

extension Cloudflare.Path.Account.BotnetFeed.AsnStep {
    public struct FullReport: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let asnId: Int64
    }
}

extension Cloudflare.Path.Account.BotnetFeed.AsnStep {
    public var fullReport: Cloudflare.Path.Account.BotnetFeed.AsnStep.FullReport { .init(contract: contract, accountId: accountId, asnId: asnId) }
}

extension Cloudflare.Path.Account.BotnetFeed.AsnStep.FullReport {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts14.Accounts.BotnetFeed.Asn.FullReport.Reply.Get {
        try await self.contract.accounts.botnetFeed.asn.fullReport.get(accountId: self.accountId, asnId: self.asnId)
    }
}

extension Cloudflare.Path.Account {
    public struct BrandProtection: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var brandProtection: Cloudflare.Path.Account.BrandProtection { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection {
    public struct Alerts: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection {
    public var alerts: Cloudflare.Path.Account.BrandProtection.Alerts { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.Alerts {
    public func get() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.alerts.get(accountId: self.accountId) }

    public func update() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.alerts.update(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.Alerts {
    public struct Clear: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection.Alerts {
    public var clear: Cloudflare.Path.Account.BrandProtection.Alerts.Clear { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.Alerts.Clear {
    public func update() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.alerts.clear.update(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.Alerts {
    public struct Refute: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection.Alerts {
    public var refute: Cloudflare.Path.Account.BrandProtection.Alerts.Refute { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.Alerts.Refute {
    public func update() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.alerts.refute.update(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.Alerts {
    public struct Verify: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection.Alerts {
    public var verify: Cloudflare.Path.Account.BrandProtection.Alerts.Verify { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.Alerts.Verify {
    public func update() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.alerts.verify.update(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.BrandProtection {
    public struct Brands: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection {
    public var brands: Cloudflare.Path.Account.BrandProtection.Brands { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.Brands {
    public func get() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.brands.get(accountId: self.accountId) }

    public func create() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.brands.create(accountId: self.accountId) }

    public func delete() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.brands.delete(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.Brands {
    public struct Patterns: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection.Brands {
    public var patterns: Cloudflare.Path.Account.BrandProtection.Brands.Patterns { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.Brands.Patterns {
    public func get() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.brands.patterns.get(accountId: self.accountId) }

    public func create() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.brands.patterns.create(accountId: self.accountId) }

    public func delete() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.brands.patterns.delete(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.BrandProtection {
    public struct Clear: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection {
    public var clear: Cloudflare.Path.Account.BrandProtection.Clear { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.Clear {
    public func update() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.clear.update(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.BrandProtection {
    public struct DomainInfo: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection {
    public var domainInfo: Cloudflare.Path.Account.BrandProtection.DomainInfo { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.DomainInfo {
    public func get() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.domainInfo.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.BrandProtection {
    public struct LogoMatches: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection {
    public var logoMatches: Cloudflare.Path.Account.BrandProtection.LogoMatches { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.LogoMatches {
    public func list(logoId: [String]? = nil, offset: String? = nil, limit: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.BrandProtectionApiLogoMatch {
        try await self.contract.accounts.brandProtection.logoMatches.list(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrandProtection.LogoMatches.Request.ListQuery(logoId: logoId, offset: offset, limit: limit)
        )
    }
}

extension Cloudflare.Path.Account.BrandProtection.LogoMatches {
    public struct Download: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection.LogoMatches {
    public var download: Cloudflare.Path.Account.BrandProtection.LogoMatches.Download { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.LogoMatches.Download {
    public func get(logoId: [String]? = nil, offset: String? = nil, limit: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.BrandProtectionApiLogoMatch {
        try await self.contract.accounts.brandProtection.logoMatches.download.get(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrandProtection.LogoMatches.Download.Request.GetQuery(logoId: logoId, offset: offset, limit: limit)
        )
    }
}

extension Cloudflare.Path.Account.BrandProtection {
    public struct Logos: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection {
    public var logos: Cloudflare.Path.Account.BrandProtection.Logos { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.Logos {
    public func get() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.logos.get(accountId: self.accountId) }

    public func create(tag: String? = nil, matchType: String? = nil, threshold: Double? = nil, image: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.BrandProtectionApiLogo {
        try await self.contract.accounts.brandProtection.logos.create(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrandProtection.Logos.Request.CreateQuery(tag: tag, matchType: matchType, threshold: threshold),
            CloudflareContracts14.Accounts.BrandProtection.Logos.Request.Create(image: image)
        )
    }
}

extension Cloudflare.Path.Account.BrandProtection {
    public struct Matches: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection {
    public var matches: Cloudflare.Path.Account.BrandProtection.Matches { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.Matches {
    public func list(
        id: String? = nil,
        offset: Int64? = nil,
        limit: Int64? = nil,
        includeDomainId: Bool? = nil,
        includeDismissed: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrandProtectionApiQueryMatch {
        try await self.contract.accounts.brandProtection.matches.list(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrandProtection.Matches.Request.ListQuery(id: id, offset: offset, limit: limit, includeDomainId: includeDomainId, includeDismissed: includeDismissed)
        )
    }
}

extension Cloudflare.Path.Account.BrandProtection.Matches {
    public struct Download: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection.Matches {
    public var download: Cloudflare.Path.Account.BrandProtection.Matches.Download { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.Matches.Download {
    public func get(
        id: String? = nil,
        offset: Int64? = nil,
        limit: Int64? = nil,
        includeDomainId: Bool? = nil,
        includeDismissed: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BrandProtectionApiQueryMatch {
        try await self.contract.accounts.brandProtection.matches.download.get(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrandProtection.Matches.Download.Request.GetQuery(id: id, offset: offset, limit: limit, includeDomainId: includeDomainId, includeDismissed: includeDismissed)
        )
    }
}

extension Cloudflare.Path.Account.BrandProtection {
    public struct Queries: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection {
    public var queries: Cloudflare.Path.Account.BrandProtection.Queries { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.Queries {
    public func get() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.queries.get(accountId: self.accountId) }

    public func create(
        _ query: CloudflareContracts14.Accounts.BrandProtection.Queries.Request.CreateQuery,
        _ request: CloudflareContracts14.Accounts.BrandProtection.Queries.Request.Create
    ) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.brandProtection.queries.create(accountId: self.accountId, query, request)
    }

    public func update(id: Int64? = nil, scan: Bool? = nil, stringMatches: [Cloudflare.StringMatches]? = nil, tag: String? = nil) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.brandProtection.queries.update(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrandProtection.Queries.Request.Update(id: id, scan: scan, stringMatches: stringMatches, tag: tag)
        )
    }

    public func delete(id: String? = nil, tag: String? = nil, scan: Bool? = nil) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.brandProtection.queries.delete(
            accountId: self.accountId,
            CloudflareContracts14.Accounts.BrandProtection.Queries.Request.DeleteQuery(id: id, tag: tag, scan: scan)
        )
    }
}

extension Cloudflare.Path.Account.BrandProtection.Queries {
    public struct Bulk: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection.Queries {
    public var bulk: Cloudflare.Path.Account.BrandProtection.Queries.Bulk { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.Queries.Bulk {
    public func create(queries: [[String: JSON]]? = nil) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.brandProtection.queries.bulk.create(accountId: self.accountId, CloudflareContracts14.Accounts.BrandProtection.Queries.Bulk.Request.Create(queries: queries))
    }
}

extension Cloudflare.Path.Account.BrandProtection {
    public struct RecentSubmissions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection {
    public var recentSubmissions: Cloudflare.Path.Account.BrandProtection.RecentSubmissions { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.RecentSubmissions {
    public func get() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.recentSubmissions.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.BrandProtection {
    public struct Refute: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection {
    public var refute: Cloudflare.Path.Account.BrandProtection.Refute { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.Refute {
    public func update() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.refute.update(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.BrandProtection {
    public struct ScanLogo: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection {
    public var scanLogo: Cloudflare.Path.Account.BrandProtection.ScanLogo { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.ScanLogo {
    public func create() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.scanLogo.create(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.BrandProtection {
    public struct ScanPage: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection {
    public var scanPage: Cloudflare.Path.Account.BrandProtection.ScanPage { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.ScanPage {
    public func create() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.scanPage.create(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.BrandProtection {
    public struct Search: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection {
    public var search: Cloudflare.Path.Account.BrandProtection.Search { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.Search {
    public func create() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.search.create(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.BrandProtection {
    public struct SubmissionInfo: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection {
    public var submissionInfo: Cloudflare.Path.Account.BrandProtection.SubmissionInfo { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.SubmissionInfo {
    public func get() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.submissionInfo.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.BrandProtection {
    public struct Submit: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection {
    public var submit: Cloudflare.Path.Account.BrandProtection.Submit { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.Submit {
    public func create() async throws(Cloudflare.Failure) -> Cloudflare.BrandProtectionApiURLSubmit { try await self.contract.accounts.brandProtection.submit.create(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.BrandProtection {
    public struct TotalQueries: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection {
    public var totalQueries: Cloudflare.Path.Account.BrandProtection.TotalQueries { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.TotalQueries {
    public func get() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.totalQueries.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.BrandProtection {
    public struct TrackedDomains: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.BrandProtection {
    public var trackedDomains: Cloudflare.Path.Account.BrandProtection.TrackedDomains { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.BrandProtection.TrackedDomains {
    public func get() async throws(Cloudflare.Failure) { try await self.contract.accounts.brandProtection.trackedDomains.get(accountId: self.accountId) }
}
