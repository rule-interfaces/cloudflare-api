public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Calls_5
public import Cloudflare_Contracts_21
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_3
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import HTTP_Router_Reply

extension Cloudflare.Path.Account.Intel.AttackSurfaceReport {
    public struct Issue: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let issueId: String
    }
}

extension Cloudflare.Path.Account.Intel.AttackSurfaceReport {
    public func issue(_ issueId: String) -> Cloudflare.Path.Account.Intel.AttackSurfaceReport.Issue { .init(contract: contract, accountId: accountId, issueId: issueId) }
}

extension Cloudflare.Path.Account.Intel.AttackSurfaceReport.Issue {
    public struct Dismiss: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let issueId: String
    }
}

extension Cloudflare.Path.Account.Intel.AttackSurfaceReport.Issue {
    public var dismiss: Cloudflare.Path.Account.Intel.AttackSurfaceReport.Issue.Dismiss { .init(contract: contract, accountId: accountId, issueId: issueId) }
}

extension Cloudflare.Path.Account.Intel.AttackSurfaceReport.Issue.Dismiss {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(dismiss: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterApiResponseSingle {
        try await self.contract.accounts.intel.attackSurfaceReport.issues.dismiss.replace(
            accountId: self.accountId,
            issueId: self.issueId,
            CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Dismiss.Request.Replace(dismiss: dismiss)
        )
    }
}

extension Cloudflare.Path.Account.Intel {
    public struct Dns: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Intel {
    public var dns: Cloudflare.Path.Account.Intel.Dns { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Intel.Dns {
    public func get(
        startEndParams: Cloudflare.IntelStartEndParamsForm? = nil,
        ipv4: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.IntelComponentsSchemasSingleResponse {
        try await self.contract.accounts.intel.dns.get(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Intel.Dns.Request.GetQuery(startEndParams: startEndParams, ipv4: ipv4, page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.Intel {
    public struct Domain: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Intel {
    public var domain: Cloudflare.Path.Account.Intel.Domain { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Intel.Domain {
    public func get(domain: String? = nil, skipDns: Bool? = nil, skipRanking: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.IntelSingleResponse {
        try await self.contract.accounts.intel.domain.get(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Intel.Domain.Request.GetQuery(domain: domain, skipDns: skipDns, skipRanking: skipRanking)
        )
    }
}

extension Cloudflare.Path.Account.Intel.Domain {
    public struct Bulk: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Intel.Domain {
    public var bulk: Cloudflare.Path.Account.Intel.Domain.Bulk { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Intel.Domain.Bulk {
    public func list(domain: [String]? = nil, includeRanking: Bool? = nil, skipDns: Bool? = nil, skipRanking: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.IntelCollectionResponse {
        try await self.contract.accounts.intel.domain.bulk.list(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Intel.Domain.Bulk.Request.ListQuery(domain: domain, includeRanking: includeRanking, skipDns: skipDns, skipRanking: skipRanking)
        )
    }
}

extension Cloudflare.Path.Account.Intel {
    public struct DomainHistory: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Intel {
    public var domainHistory: Cloudflare.Path.Account.Intel.DomainHistory { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Intel.DomainHistory {
    public func list(domain: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.IntelResponse {
        try await self.contract.accounts.intel.domainHistory.list(accountId: self.accountId, CloudflareContracts21.Accounts.Intel.DomainHistory.Request.ListQuery(domain: domain))
    }
}

extension Cloudflare.Path.Account.Intel {
    public struct IndicatorFeeds: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Intel {
    public var indicatorFeeds: Cloudflare.Path.Account.Intel.IndicatorFeeds { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Intel.IndicatorFeeds {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.CustomIndicatorFeedsIndicatorFeedResponse {
        try await self.contract.accounts.intel.indicatorFeeds.list(accountId: self.accountId)
    }

    public func create(description: String? = nil, name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CustomIndicatorFeedsCreateFeedResponse {
        try await self.contract.accounts.intel.indicatorFeeds.create(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Request.Create(description: description, name: name)
        )
    }
}

extension Cloudflare.Path.Account.Intel.IndicatorFeeds {
    public struct Permissions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Intel.IndicatorFeeds {
    public var permissions: Cloudflare.Path.Account.Intel.IndicatorFeeds.Permissions { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Intel.IndicatorFeeds.Permissions {
    public struct Add: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Intel.IndicatorFeeds.Permissions {
    public var add: Cloudflare.Path.Account.Intel.IndicatorFeeds.Permissions.Add { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Intel.IndicatorFeeds.Permissions.Add {
    public func replace(accountTag: String? = nil, feedId: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CustomIndicatorFeedsPermissionsResponse {
        try await self.contract.accounts.intel.indicatorFeeds.permissions.add.replace(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.Add.Request.Replace(accountTag: accountTag, feedId: feedId)
        )
    }
}

extension Cloudflare.Path.Account.Intel.IndicatorFeeds.Permissions {
    public struct CreateProvider: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Intel.IndicatorFeeds.Permissions {
    public var createProvider: Cloudflare.Path.Account.Intel.IndicatorFeeds.Permissions.CreateProvider { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Intel.IndicatorFeeds.Permissions.CreateProvider {
    public func replace(accountId: Int64, name: String) async throws(Cloudflare.Failure) -> Cloudflare.CustomIndicatorFeedsCreateProviderResponse {
        try await self.contract.accounts.intel.indicatorFeeds.permissions.createProvider.replace(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.CreateProvider.Request.Replace(accountId: accountId, name: name)
        )
    }
}

extension Cloudflare.Path.Account.Intel.IndicatorFeeds.Permissions {
    public struct Remove: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Intel.IndicatorFeeds.Permissions {
    public var remove: Cloudflare.Path.Account.Intel.IndicatorFeeds.Permissions.Remove { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Intel.IndicatorFeeds.Permissions.Remove {
    public func replace(accountTag: String? = nil, feedId: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CustomIndicatorFeedsPermissionsResponse {
        try await self.contract.accounts.intel.indicatorFeeds.permissions.remove.replace(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.Remove.Request.Replace(accountTag: accountTag, feedId: feedId)
        )
    }
}

extension Cloudflare.Path.Account.Intel.IndicatorFeeds.Permissions {
    public struct View: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Intel.IndicatorFeeds.Permissions {
    public var view: Cloudflare.Path.Account.Intel.IndicatorFeeds.Permissions.View { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Intel.IndicatorFeeds.Permissions.View {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.CustomIndicatorFeedsPermissionListItemResponse {
        try await self.contract.accounts.intel.indicatorFeeds.permissions.view.list(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Intel {
    public struct Ip: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Intel {
    public var ip: Cloudflare.Path.Account.Intel.Ip { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Intel.Ip {
    public func list(ipv4: String? = nil, ipv6: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.IntelSchemasResponse {
        try await self.contract.accounts.intel.ip.list(accountId: self.accountId, CloudflareContracts21.Accounts.Intel.Ip.Request.ListQuery(ipv4: ipv4, ipv6: ipv6))
    }
}

extension Cloudflare.Path.Account.Intel {
    public struct IpLists: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Intel {
    public var ipLists: Cloudflare.Path.Account.Intel.IpLists { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Intel.IpLists {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.IntelComponentsSchemasResponse { try await self.contract.accounts.intel.ipLists.list(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Intel {
    public struct Miscategorization: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Intel {
    public var miscategorization: Cloudflare.Path.Account.Intel.Miscategorization { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Intel.Miscategorization {
    public func create(
        contentAdds: [Int64]? = nil,
        contentRemoves: [Int64]? = nil,
        indicatorType: CloudflareContracts21.Accounts.Intel.Miscategorization.Request.Create.IndicatorType? = nil,
        ip: String? = nil,
        securityAdds: [Int64]? = nil,
        securityRemoves: [Int64]? = nil,
        url: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.IntelApiResponseSingle {
        try await self.contract.accounts.intel.miscategorization.create(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Intel.Miscategorization.Request.Create(
                contentAdds: contentAdds,
                contentRemoves: contentRemoves,
                indicatorType: indicatorType,
                ip: ip,
                securityAdds: securityAdds,
                securityRemoves: securityRemoves,
                url: url
            )
        )
    }
}

extension Cloudflare.Path.Account.Intel {
    public struct Sinkholes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Intel {
    public var sinkholes: Cloudflare.Path.Account.Intel.Sinkholes { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Intel.Sinkholes {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.IntelSinkholesSinkholeCollectionResponse { try await self.contract.accounts.intel.sinkholes.list(accountId: self.accountId) }

    public func create(name: String, r2Bucket: String? = nil, r2Id: String? = nil, r2Secret: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.IntelSinkholesSinkholeSingleResponse {
        try await self.contract.accounts.intel.sinkholes.create(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Intel.Sinkholes.Request.Create(name: name, r2Bucket: r2Bucket, r2Id: r2Id, r2Secret: r2Secret)
        ).body
    }

    public func createReply(
        name: String,
        r2Bucket: String? = nil,
        r2Id: String? = nil,
        r2Secret: String? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts21.Accounts.Intel.Sinkholes.Reply.CreateHeaders, Cloudflare.IntelSinkholesSinkholeSingleResponse> {
        try await self.contract.accounts.intel.sinkholes.create(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Intel.Sinkholes.Request.Create(name: name, r2Bucket: r2Bucket, r2Id: r2Id, r2Secret: r2Secret)
        )
    }
}

extension Cloudflare.Path.Account.Intel {
    public struct Url: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Intel {
    public var url: Cloudflare.Path.Account.Intel.Url { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Intel.Url {
    public func get(url: String) async throws(Cloudflare.Failure) -> Cloudflare.IntelUrlIntelligenceSingleResponse {
        try await self.contract.accounts.intel.url.get(accountId: self.accountId, CloudflareContracts21.Accounts.Intel.Url.Request.GetQuery(url: url))
    }
}

extension Cloudflare.Path.Account.Intel {
    public struct Whois: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Intel {
    public var whois: Cloudflare.Path.Account.Intel.Whois { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Intel.Whois {
    public func get(domain: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneWhoisSchemasSingleResponse {
        try await self.contract.accounts.intel.whois.get(accountId: self.accountId, CloudflareContracts21.Accounts.Intel.Whois.Request.GetQuery(domain: domain))
    }
}

extension Cloudflare.Path.Account.Intel {
    public struct AsnStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let asn: Int64
    }
}

extension Cloudflare.Path.Account.Intel {
    public func asn(_ asn: Int64) -> Cloudflare.Path.Account.Intel.AsnStep { .init(contract: contract, accountId: accountId, asn: asn) }
}

extension Cloudflare.Path.Account.Intel.AsnStep {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IntelAsnComponentsSchemasResponse { try await self.contract.accounts.intel.asn.get(accountId: self.accountId, asn: self.asn) }
}

extension Cloudflare.Path.Account.Intel.AsnStep {
    public struct Subnets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let asn: Int64
    }
}

extension Cloudflare.Path.Account.Intel.AsnStep {
    public var subnets: Cloudflare.Path.Account.Intel.AsnStep.Subnets { .init(contract: contract, accountId: accountId, asn: asn) }
}

extension Cloudflare.Path.Account.Intel.AsnStep.Subnets {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts21.Accounts.Intel.Asn.Subnets.Reply.List {
        try await self.contract.accounts.intel.asn.subnets.list(accountId: self.accountId, asn: self.asn)
    }
}

extension Cloudflare.Path.Account.Intel {
    public struct Feed: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let feedId: Int64
    }
}

extension Cloudflare.Path.Account.Intel {
    public func feed(_ feedId: Int64) -> Cloudflare.Path.Account.Intel.Feed { .init(contract: contract, accountId: accountId, feedId: feedId) }
}

extension Cloudflare.Path.Account.Intel.Feed {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CustomIndicatorFeedsIndicatorFeedMetadataResponse {
        try await self.contract.accounts.intel.indicatorFeeds.get(accountId: self.accountId, feedId: self.feedId)
    }

    public func replace(
        description: String? = nil,
        isAttributable: Bool? = nil,
        isDownloadable: Bool? = nil,
        isPublic: Bool? = nil,
        name: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CustomIndicatorFeedsUpdatePublicFieldResponse {
        try await self.contract.accounts.intel.indicatorFeeds.replace(
            accountId: self.accountId,
            feedId: self.feedId,
            CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Request.Replace(
                description: description,
                isAttributable: isAttributable,
                isDownloadable: isDownloadable,
                isPublic: isPublic,
                name: name
            )
        )
    }
}

extension Cloudflare.Path.Account.Intel.Feed {
    public struct Data: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let feedId: Int64
    }
}

extension Cloudflare.Path.Account.Intel.Feed {
    public var data: Cloudflare.Path.Account.Intel.Feed.Data { .init(contract: contract, accountId: accountId, feedId: feedId) }
}

extension Cloudflare.Path.Account.Intel.Feed.Data {
    public func get() async throws(Cloudflare.Failure) -> String { try await self.contract.accounts.intel.indicatorFeeds.data.get(accountId: self.accountId, feedId: self.feedId) }
}

extension Cloudflare.Path.Account.Intel.Feed {
    public struct Download: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let feedId: Int64
    }
}

extension Cloudflare.Path.Account.Intel.Feed {
    public var download: Cloudflare.Path.Account.Intel.Feed.Download { .init(contract: contract, accountId: accountId, feedId: feedId) }
}

extension Cloudflare.Path.Account.Intel.Feed.Download {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CustomIndicatorFeedsUpdateFeedResponse {
        try await self.contract.accounts.intel.indicatorFeeds.download.get(accountId: self.accountId, feedId: self.feedId)
    }
}

extension Cloudflare.Path.Account.Intel.Feed {
    public struct Snapshot: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let feedId: Int64
    }
}

extension Cloudflare.Path.Account.Intel.Feed {
    public var snapshot: Cloudflare.Path.Account.Intel.Feed.Snapshot { .init(contract: contract, accountId: accountId, feedId: feedId) }
}

extension Cloudflare.Path.Account.Intel.Feed.Snapshot {
    public func replace(
        source: HTTP.Body.Multipart.File? = nil,
        cfAsyncUpload: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Reply.ReplaceReply {
        try await self.contract.accounts.intel.indicatorFeeds.snapshot.replace(
            accountId: self.accountId,
            feedId: self.feedId,
            CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Request.ReplaceHeaders(cfAsyncUpload: cfAsyncUpload),
            CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Request.Replace(source: source)
        ).body
    }

    public func replaceReply(
        source: HTTP.Body.Multipart.File? = nil,
        cfAsyncUpload: String? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Reply.ReplaceReply> {
        try await self.contract.accounts.intel.indicatorFeeds.snapshot.replace(
            accountId: self.accountId,
            feedId: self.feedId,
            CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Request.ReplaceHeaders(cfAsyncUpload: cfAsyncUpload),
            CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Request.Replace(source: source)
        )
    }
}

extension Cloudflare.Path.Account.Intel.Feed {
    public struct Uploads: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let feedId: Int64
    }
}

extension Cloudflare.Path.Account.Intel.Feed {
    public var uploads: Cloudflare.Path.Account.Intel.Feed.Uploads { .init(contract: contract, accountId: accountId, feedId: feedId) }
}

extension Cloudflare.Path.Account.Intel.Feed {
    public struct Upload: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let feedId: Int64
        package let uploadId: Int64
    }
}

extension Cloudflare.Path.Account.Intel.Feed {
    public func upload(_ uploadId: Int64) -> Cloudflare.Path.Account.Intel.Feed.Upload { .init(contract: contract, accountId: accountId, feedId: feedId, uploadId: uploadId) }
}

extension Cloudflare.Path.Account.Intel.Feed.Upload {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CustomIndicatorFeedsUploadStatusResponse {
        try await self.contract.accounts.intel.indicatorFeeds.uploads.get(accountId: self.accountId, feedId: self.feedId, uploadId: self.uploadId)
    }
}

extension Cloudflare.Path.Account.Intel {
    public struct Sinkhole: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sinkholeId: String
    }
}

extension Cloudflare.Path.Account.Intel {
    public func sinkhole(_ sinkholeId: String) -> Cloudflare.Path.Account.Intel.Sinkhole { .init(contract: contract, accountId: accountId, sinkholeId: sinkholeId) }
}

extension Cloudflare.Path.Account.Intel.Sinkhole {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IntelSinkholesSinkholeSingleResponse {
        try await self.contract.accounts.intel.sinkholes.get(accountId: self.accountId, sinkholeId: self.sinkholeId)
    }

    public func replace(name: String, r2Bucket: String? = nil, r2Id: String? = nil, r2Secret: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.IntelSinkholesApiResponseSingleEmpty {
        try await self.contract.accounts.intel.sinkholes.replace(
            accountId: self.accountId,
            sinkholeId: self.sinkholeId,
            CloudflareContracts21.Accounts.Intel.Sinkholes.Request.Replace(name: name, r2Bucket: r2Bucket, r2Id: r2Id, r2Secret: r2Secret)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.IntelSinkholesApiResponseSingleEmpty {
        try await self.contract.accounts.intel.sinkholes.delete(accountId: self.accountId, sinkholeId: self.sinkholeId)
    }
}

extension Cloudflare.Path.Account.Intel.Sinkhole {
    public struct Ingresses: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sinkholeId: String
    }
}

extension Cloudflare.Path.Account.Intel.Sinkhole {
    public var ingresses: Cloudflare.Path.Account.Intel.Sinkhole.Ingresses { .init(contract: contract, accountId: accountId, sinkholeId: sinkholeId) }
}

extension Cloudflare.Path.Account.Intel.Sinkhole.Ingresses {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.IntelSinkholesIngressCollectionResponse {
        try await self.contract.accounts.intel.sinkholes.ingresses.list(accountId: self.accountId, sinkholeId: self.sinkholeId)
    }
}

extension Cloudflare.Path.Account {
    public struct Invoices: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var invoices: Cloudflare.Path.Account.Invoices { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Invoices {
    public func update(toggle: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsApiResponseSingle {
        try await self.contract.accounts.invoices.update(accountId: self.accountId, CloudflareContracts21.Accounts.Invoices.Request.Update(toggle: toggle))
    }
}

extension Cloudflare.Path.Account {
    public struct K2: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var k2: Cloudflare.Path.Account.K2 { .init(contract: contract, accountId: accountId) }
}
