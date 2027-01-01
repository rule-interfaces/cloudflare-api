public import Cloudflare_Contracts_30
public import Cloudflare_Contracts_31
public import Cloudflare_Contracts_43
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Cws.Categories.ApplicationKey.Versions {
    public struct Latest: Sendable {
        package let contract: CloudflareContracts.API
        package let applicationKey: String
    }
}

extension Cloudflare.Path.Cws.Categories.ApplicationKey.Versions {
    public var latest: Cloudflare.Path.Cws.Categories.ApplicationKey.Versions.Latest { .init(contract: contract, applicationKey: applicationKey) }
}

extension Cloudflare.Path.Cws.Categories.ApplicationKey.Versions.Latest {
    public func get(ifNoneMatch: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseCategoryVersion {
        try await self.contract.cws.categories.applications.versions.latest.get(
            applicationKey: self.applicationKey,
            CloudflareContracts43.Cws.Categories.Applications.Versions.Latest.Request.GetHeaders(ifNoneMatch: ifNoneMatch)
        ).body
    }

    public func getReply(
        ifNoneMatch: String? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts43.Cws.Categories.Applications.Versions.Latest.Reply.GetHeaders, Cloudflare.CwsResponseCategoryVersion> {
        try await self.contract.cws.categories.applications.versions.latest.get(
            applicationKey: self.applicationKey,
            CloudflareContracts43.Cws.Categories.Applications.Versions.Latest.Request.GetHeaders(ifNoneMatch: ifNoneMatch)
        )
    }
}

extension Cloudflare.Path.Cws.Categories.ApplicationKey {
    public struct VersionTag: Sendable {
        package let contract: CloudflareContracts.API
        package let applicationKey: String
        package let versionTag: String
    }
}

extension Cloudflare.Path.Cws.Categories.ApplicationKey {
    public func versionTag(_ versionTag: String) -> Cloudflare.Path.Cws.Categories.ApplicationKey.VersionTag { .init(contract: contract, applicationKey: applicationKey, versionTag: versionTag) }
}

extension Cloudflare.Path.Cws.Categories.ApplicationKey.VersionTag {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseCategoryVersion {
        try await self.contract.cws.categories.applications.versions.get(applicationKey: self.applicationKey, versionTag: self.versionTag).body
    }

    public func getReply() async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts43.Cws.Categories.Applications.Versions.Reply.GetHeaders, Cloudflare.CwsResponseCategoryVersion> {
        try await self.contract.cws.categories.applications.versions.get(applicationKey: self.applicationKey, versionTag: self.versionTag)
    }
}

extension Cloudflare.Path.Cws {
    public struct FilterSchema: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Cws {
    public var filterSchema: Cloudflare.Path.Cws.FilterSchema { .init(contract: contract) }
}

extension Cloudflare.Path.Cws.FilterSchema {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseFilterSchema { try await self.contract.cws.filterSchema.get().body }

    public func getReply() async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts43.Cws.FilterSchema.Reply.GetHeaders, Cloudflare.CwsResponseFilterSchema> {
        try await self.contract.cws.filterSchema.get()
    }
}

extension Cloudflare.Path {
    public struct Dns: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path {
    public var dns: Cloudflare.Path.Dns { .init(contract: contract) }
}

extension Cloudflare.Path.Dns {
    public struct Domainconnect: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Dns {
    public var domainconnect: Cloudflare.Path.Dns.Domainconnect { .init(contract: contract) }
}

extension Cloudflare.Path.Dns.Domainconnect {
    public struct V2: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Dns.Domainconnect {
    public var v2: Cloudflare.Path.Dns.Domainconnect.V2 { .init(contract: contract) }
}

extension Cloudflare.Path.Dns.Domainconnect.V2 {
    public struct DomainTemplates: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Dns.Domainconnect.V2 {
    public var domainTemplates: Cloudflare.Path.Dns.Domainconnect.V2.DomainTemplates { .init(contract: contract) }
}

extension Cloudflare.Path.Dns.Domainconnect.V2.DomainTemplates {
    public struct Providers: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Dns.Domainconnect.V2.DomainTemplates {
    public var providers: Cloudflare.Path.Dns.Domainconnect.V2.DomainTemplates.Providers { .init(contract: contract) }
}

extension Cloudflare.Path.Dns.Domainconnect.V2.DomainTemplates {
    public struct Provider: Sendable {
        package let contract: CloudflareContracts.API
        package let provider: String
    }
}

extension Cloudflare.Path.Dns.Domainconnect.V2.DomainTemplates {
    public func provider(_ provider: String) -> Cloudflare.Path.Dns.Domainconnect.V2.DomainTemplates.Provider { .init(contract: contract, provider: provider) }
}

extension Cloudflare.Path.Dns.Domainconnect.V2.DomainTemplates.Provider {
    public struct Services: Sendable {
        package let contract: CloudflareContracts.API
        package let provider: String
    }
}

extension Cloudflare.Path.Dns.Domainconnect.V2.DomainTemplates.Provider {
    public var services: Cloudflare.Path.Dns.Domainconnect.V2.DomainTemplates.Provider.Services { .init(contract: contract, provider: provider) }
}

extension Cloudflare.Path.Dns.Domainconnect.V2.DomainTemplates.Provider {
    public struct Service: Sendable {
        package let contract: CloudflareContracts.API
        package let provider: String
        package let service: String
    }
}

extension Cloudflare.Path.Dns.Domainconnect.V2.DomainTemplates.Provider {
    public func service(_ service: String) -> Cloudflare.Path.Dns.Domainconnect.V2.DomainTemplates.Provider.Service { .init(contract: contract, provider: provider, service: service) }
}

extension Cloudflare.Path.Dns.Domainconnect.V2.DomainTemplates.Provider.Service {
    public func get(dump: String? = nil) async throws(Cloudflare.Failure) -> JSON {
        try await self.contract.dns.domainconnect.v2.domainTemplates.providers.services.get(
            provider: self.provider,
            service: self.service,
            CloudflareContracts43.Dns.Domainconnect.V2.DomainTemplates.Providers.Services.Request.GetQuery(dump: dump)
        )
    }
}

extension Cloudflare.Path.Dns.Domainconnect {
    public struct Domain: Sendable {
        package let contract: CloudflareContracts.API
        package let domain: String
    }
}

extension Cloudflare.Path.Dns.Domainconnect {
    public func domain(_ domain: String) -> Cloudflare.Path.Dns.Domainconnect.Domain { .init(contract: contract, domain: domain) }
}

extension Cloudflare.Path.Dns.Domainconnect.Domain {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let domain: String
    }
}

extension Cloudflare.Path.Dns.Domainconnect.Domain {
    public var settings: Cloudflare.Path.Dns.Domainconnect.Domain.Settings { .init(contract: contract, domain: domain) }
}

extension Cloudflare.Path.Dns.Domainconnect.Domain.Settings {
    public func get() async throws(Cloudflare.Failure) -> JSON { try await self.contract.dns.domainconnect.v2.settings.get(domain: self.domain) }
}

extension Cloudflare.Path {
    public struct Feedback: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path {
    public var feedback: Cloudflare.Path.Feedback { .init(contract: contract) }
}

extension Cloudflare.Path.Feedback {
    public struct Diagnosis: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Feedback {
    public var diagnosis: Cloudflare.Path.Feedback.Diagnosis { .init(contract: contract) }
}

extension Cloudflare.Path.Feedback.Diagnosis {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts43.Feedback.Diagnosis.Reply.Get { try await self.contract.feedback.diagnosis.get() }
}

extension Cloudflare.Path.Feedback {
    public struct Send: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Feedback {
    public var send: Cloudflare.Path.Feedback.Send { .init(contract: contract) }
}

extension Cloudflare.Path.Feedback.Send {
    public func create(
        schemaVersion: Int64,
        submissionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        actual: String? = nil,
        agent: Cloudflare.FeedbackFeedbackAgent? = nil,
        attempted: String? = nil,
        client: Cloudflare.FeedbackFeedbackClient? = nil,
        command: String? = nil,
        expected: String? = nil,
        fields: [String: String]? = nil,
        impact: CloudflareContracts43.Feedback.Send.Request.Create.Impact? = nil,
        message: String? = nil,
        product: String? = nil,
        rating: Int64? = nil,
        sentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sentiment: CloudflareContracts43.Feedback.Send.Request.Create.Sentiment? = nil,
        suggestion: String? = nil,
        task: String? = nil,
        type: CloudflareContracts43.Feedback.Send.Request.Create.TypeValue? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FeedbackFeedbackReceipt {
        try await self.contract.feedback.send.create(
            CloudflareContracts43.Feedback.Send.Request.Create(
                schemaVersion: schemaVersion,
                submissionId: submissionId,
                actual: actual,
                agent: agent,
                attempted: attempted,
                client: client,
                command: command,
                expected: expected,
                fields: fields,
                impact: impact,
                message: message,
                product: product,
                rating: rating,
                sentAt: sentAt,
                sentiment: sentiment,
                suggestion: suggestion,
                task: task,
                type: type
            )
        )
    }
}

extension Cloudflare.Path {
    public struct Internal: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path {
    public var `internal`: Cloudflare.Path.Internal { .init(contract: contract) }
}

extension Cloudflare.Path.Internal {
    public struct Submit: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Internal {
    public var submit: Cloudflare.Path.Internal.Submit { .init(contract: contract) }
}

extension Cloudflare.Path.Internal.Submit {
    public func create() async throws(Cloudflare.Failure) { try await self.contract.`internal`.submit.create() }
}

extension Cloudflare.Path {
    public struct Ips: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path {
    public var ips: Cloudflare.Path.Ips { .init(contract: contract) }
}

extension Cloudflare.Path.Ips {
    public func get(networks: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts43.Ips.Reply.Get {
        try await self.contract.ips.get(CloudflareContracts43.Ips.Request.GetQuery(networks: networks))
    }
}

extension Cloudflare.Path {
    public struct Live: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path {
    public var live: Cloudflare.Path.Live { .init(contract: contract) }
}

extension Cloudflare.Path.Live {
    public func get() async throws(Cloudflare.Failure) { try await self.contract.live.get() }
}

extension Cloudflare.Path {
    public struct Memberships: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path {
    public var memberships: Cloudflare.Path.Memberships { .init(contract: contract) }
}

extension Cloudflare.Path.Memberships {
    public func get(
        accountName: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts43.Memberships.Request.GetQuery.Order? = nil,
        direction: CloudflareContracts43.Memberships.Request.GetQuery.Direction? = nil,
        name: String? = nil,
        status: CloudflareContracts43.Memberships.Request.GetQuery.Status? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts43.Memberships.Reply.GetQuery {
        try await self.contract.memberships.get(
            CloudflareContracts43.Memberships.Request.GetQuery(accountName: accountName, page: page, perPage: perPage, order: order, direction: direction, name: name, status: status)
        )
    }
}

extension Cloudflare.Path {
    public struct Oauth: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path {
    public var oauth: Cloudflare.Path.Oauth { .init(contract: contract) }
}

extension Cloudflare.Path.Oauth {
    public struct Scopes: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Oauth {
    public var scopes: Cloudflare.Path.Oauth.Scopes { .init(contract: contract) }
}

extension Cloudflare.Path.Oauth.Scopes {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.IamCollectionOauthScopesResponse { try await self.contract.oauth.scopes.list() }
}

extension Cloudflare.Path {
    public struct Organizations: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path {
    public var organizations: Cloudflare.Path.Organizations { .init(contract: contract) }
}

extension Cloudflare.Path.Organizations {
    public func list(
        id: [String]? = nil,
        name: String? = nil,
        nameStartsWith: String? = nil,
        nameEndsWith: String? = nil,
        nameContains: String? = nil,
        containingAccount: String? = nil,
        containingUser: String? = nil,
        containingOrganization: String? = nil,
        parentId: String? = nil,
        memberEmail: String? = nil,
        orderBy: String? = nil,
        direction: CloudflareContracts43.Organizations.Request.ListQuery.Direction? = nil,
        pageToken: String? = nil,
        pageSize: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Reply.List {
        try await self.contract.organizations.list(
            CloudflareContracts43.Organizations.Request.ListQuery(
                id: id,
                name: name,
                nameStartsWith: nameStartsWith,
                nameEndsWith: nameEndsWith,
                nameContains: nameContains,
                containingAccount: containingAccount,
                containingUser: containingUser,
                containingOrganization: containingOrganization,
                parentId: parentId,
                memberEmail: memberEmail,
                orderBy: orderBy,
                direction: direction,
                pageToken: pageToken,
                pageSize: pageSize
            )
        )
    }

    public func create(
        name: String,
        parent: CloudflareContracts43.Organizations.Request.Create.Parent? = nil,
        profile: Cloudflare.OrganizationsCreateOrganizationProfileRequest? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Reply.Create {
        try await self.contract.organizations.create(CloudflareContracts43.Organizations.Request.Create(name: name, parent: parent, profile: profile))
    }
}

extension Cloudflare.Path {
    public struct Pages: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path {
    public var pages: Cloudflare.Path.Pages { .init(contract: contract) }
}

extension Cloudflare.Path.Pages {
    public struct Assets: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Pages {
    public var assets: Cloudflare.Path.Pages.Assets { .init(contract: contract) }
}

extension Cloudflare.Path.Pages.Assets {
    public struct CheckMissing: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Pages.Assets {
    public var checkMissing: Cloudflare.Path.Pages.Assets.CheckMissing { .init(contract: contract) }
}

extension Cloudflare.Path.Pages.Assets.CheckMissing {
    public func create(hashes: [String]) async throws(Cloudflare.Failure) -> Cloudflare.PagesPagesAssetsCheckMissingResponse {
        try await self.contract.pages.assets.checkMissing.create(CloudflareContracts43.Pages.Assets.CheckMissing.Request.Create(hashes: hashes))
    }
}

extension Cloudflare.Path.Pages.Assets {
    public struct Upload: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Pages.Assets {
    public var upload: Cloudflare.Path.Pages.Assets.Upload { .init(contract: contract) }
}

extension Cloudflare.Path.Pages.Assets.Upload {
    public func create(_ request: [CloudflareContracts43.Pages.Assets.Upload.Request.CreateBody]) async throws(Cloudflare.Failure) -> Cloudflare.PagesApiResponseCommon {
        try await self.contract.pages.assets.upload.create(request)
    }
}

extension Cloudflare.Path.Pages.Assets {
    public struct UpsertHashes: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Pages.Assets {
    public var upsertHashes: Cloudflare.Path.Pages.Assets.UpsertHashes { .init(contract: contract) }
}

extension Cloudflare.Path.Pages.Assets.UpsertHashes {
    public func create(hashes: [String]) async throws(Cloudflare.Failure) -> Cloudflare.PagesApiResponseCommon {
        try await self.contract.pages.assets.upsertHashes.create(CloudflareContracts43.Pages.Assets.UpsertHashes.Request.Create(hashes: hashes))
    }
}

extension Cloudflare.Path.Pages {
    public struct Webhooks: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Pages {
    public var webhooks: Cloudflare.Path.Pages.Webhooks { .init(contract: contract) }
}

extension Cloudflare.Path.Pages.Webhooks {
    public struct DeployHooks: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Pages.Webhooks {
    public var deployHooks: Cloudflare.Path.Pages.Webhooks.DeployHooks { .init(contract: contract) }
}

extension Cloudflare.Path.Pages.Webhooks {
    public struct DeployHook: Sendable {
        package let contract: CloudflareContracts.API
        package let deployHookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Pages.Webhooks {
    public func deployHook(_ deployHookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Pages.Webhooks.DeployHook { .init(contract: contract, deployHookId: deployHookId) }
}

extension Cloudflare.Path.Pages.Webhooks.DeployHook {
    public func update() async throws(Cloudflare.Failure) -> CloudflareContracts43.Pages.Webhooks.DeployHooks.Reply.Update {
        try await self.contract.pages.webhooks.deployHooks.update(deployHookId: self.deployHookId)
    }
}

extension Cloudflare.Path {
    public struct Produce: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path {
    public var produce: Cloudflare.Path.Produce { .init(contract: contract) }
}

extension Cloudflare.Path.Produce {
    public func create(records: [Cloudflare.CloudflareK2K2ProduceRecord]) async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2ProduceResponse {
        try await self.contract.produce.create(CloudflareContracts43.Produce.Request.Create(records: records))
    }
}

extension Cloudflare.Path {
    public struct Radar: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path {
    public var radar: Cloudflare.Path.Radar { .init(contract: contract) }
}

extension Cloudflare.Path.Radar {
    public struct AgentReadiness: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var agentReadiness: Cloudflare.Path.Radar.AgentReadiness { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.AgentReadiness {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.AgentReadiness {
    public var summary: Cloudflare.Path.Radar.AgentReadiness.Summary { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.AgentReadiness {
    public struct Dimension: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.AgentReadiness {
    public func dimension(_ dimension: String) -> Cloudflare.Path.Radar.AgentReadiness.Dimension { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.AgentReadiness.Dimension {
    public func get(
        date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        domainCategory: [String]? = nil,
        name: [String]? = nil,
        format: CloudflareContracts30.Radar.AgentReadiness.Summary.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Radar.AgentReadiness.Summary.Reply.Get {
        try await self.contract.radar.agentReadiness.summary.get(
            dimension: self.dimension,
            CloudflareContracts30.Radar.AgentReadiness.Summary.Request.GetQuery(date: date, domainCategory: domainCategory, name: name, format: format)
        )
    }
}

extension Cloudflare.Path.Radar {
    public struct Ai: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var ai: Cloudflare.Path.Radar.Ai { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ai {
    public struct Bots: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ai {
    public var bots: Cloudflare.Path.Radar.Ai.Bots { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ai.Bots {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ai.Bots {
    public var summary: Cloudflare.Path.Radar.Ai.Bots.Summary { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ai.Bots.Summary {
    public struct UserAgent: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ai.Bots.Summary {
    public var userAgent: Cloudflare.Path.Radar.Ai.Bots.Summary.UserAgent { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ai.Bots.Summary.UserAgent {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Ai.Bots.Summary.UserAgent.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply {
        try await self.contract.radar.ai.bots.summary.userAgent.get(
            CloudflareContracts31.Radar.Ai.Bots.Summary.UserAgent.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Ai.Bots.Summary {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Ai.Bots.Summary {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Ai.Bots.Summary.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Ai.Bots.Summary.Item {
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        crawlPurpose: [String]? = nil,
        userAgent: [String]? = nil,
        vertical: [String]? = nil,
        industry: [String]? = nil,
        contentType: [CloudflareContracts31.Radar.Ai.Bots.Summary.Request.GetQuery.ContentType]? = nil,
        responseStatus: [String]? = nil,
        responseStatusCategory: [CloudflareContracts31.Radar.Ai.Bots.Summary.Request.GetQuery.ResponseStatusCategory]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Ai.Bots.Summary.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply {
        try await self.contract.radar.ai.bots.summary.get(
            dimension: self.dimension,
            CloudflareContracts31.Radar.Ai.Bots.Summary.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                crawlPurpose: crawlPurpose,
                userAgent: userAgent,
                vertical: vertical,
                industry: industry,
                contentType: contentType,
                responseStatus: responseStatus,
                responseStatusCategory: responseStatusCategory,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}
