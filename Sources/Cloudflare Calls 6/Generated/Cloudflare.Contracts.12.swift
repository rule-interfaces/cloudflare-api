public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_24
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Coder
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Account.Pages {
    public struct Project: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectName: String
    }
}

extension Cloudflare.Path.Account.Pages {
    public func project(_ projectName: String) -> Cloudflare.Path.Account.Pages.Project { .init(contract: contract, accountId: accountId, projectName: projectName) }
}

extension Cloudflare.Path.Account.Pages.Project {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Reply.Get {
        try await self.contract.accounts.pages.projects.get(accountId: self.accountId, projectName: self.projectName)
    }

    public func update(
        buildConfig: Cloudflare.BuildConfig? = nil,
        deploymentConfigs: Cloudflare.DeploymentConfigs? = nil,
        name: String? = nil,
        productionBranch: String? = nil,
        source: Cloudflare.Source6? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Reply.Update {
        try await self.contract.accounts.pages.projects.update(
            accountId: self.accountId,
            projectName: self.projectName,
            CloudflareContracts24.Accounts.Pages.Projects.Request.Update(buildConfig: buildConfig, deploymentConfigs: deploymentConfigs, name: name, productionBranch: productionBranch, source: source)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Reply.Delete {
        try await self.contract.accounts.pages.projects.delete(accountId: self.accountId, projectName: self.projectName)
    }

    public func purgeBuildCache() async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Reply.PurgeBuildCache {
        try await self.contract.accounts.pages.projects.purgeBuildCache(accountId: self.accountId, projectName: self.projectName)
    }
}

extension Cloudflare.Path.Account.Pages.Project {
    public struct Deployments: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectName: String
    }
}

extension Cloudflare.Path.Account.Pages.Project {
    public var deployments: Cloudflare.Path.Account.Pages.Project.Deployments { .init(contract: contract, accountId: accountId, projectName: projectName) }
}

extension Cloudflare.Path.Account.Pages.Project.Deployments {
    public func list(
        env: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request.ListQuery.Env? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.List {
        try await self.contract.accounts.pages.projects.deployments.list(
            accountId: self.accountId,
            projectName: self.projectName,
            CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request.ListQuery(env: env, page: page, perPage: perPage)
        )
    }

    public func create(
        headers: HTTP.Body.Multipart.File? = nil,
        redirects: HTTP.Body.Multipart.File? = nil,
        routesJson: HTTP.Body.Multipart.File? = nil,
        workerBundle: HTTP.Body.Multipart.File? = nil,
        workerJs: HTTP.Body.Multipart.File? = nil,
        functionsFilepathRoutingConfigJson: HTTP.Body.Multipart.File? = nil,
        branch: String? = nil,
        commitDirty: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request.Create.Values.CommitDirty? = nil,
        commitHash: String? = nil,
        commitMessage: String? = nil,
        manifest: String? = nil,
        pagesBuildOutputDir: String? = nil,
        wranglerConfigHash: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Create {
        try await self.contract.accounts.pages.projects.deployments.create(
            accountId: self.accountId,
            projectName: self.projectName,
            CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request.Create(
                headers: headers,
                redirects: redirects,
                routesJson: routesJson,
                workerBundle: workerBundle,
                workerJs: workerJs,
                functionsFilepathRoutingConfigJson: functionsFilepathRoutingConfigJson,
                branch: branch,
                commitDirty: commitDirty,
                commitHash: commitHash,
                commitMessage: commitMessage,
                manifest: manifest,
                pagesBuildOutputDir: pagesBuildOutputDir,
                wranglerConfigHash: wranglerConfigHash
            )
        )
    }
}

extension Cloudflare.Path.Account.Pages.Project {
    public struct Domains: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectName: String
    }
}

extension Cloudflare.Path.Account.Pages.Project {
    public var domains: Cloudflare.Path.Account.Pages.Project.Domains { .init(contract: contract, accountId: accountId, projectName: projectName) }
}

extension Cloudflare.Path.Account.Pages.Project.Domains {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.List {
        try await self.contract.accounts.pages.projects.domains.list(
            accountId: self.accountId,
            projectName: self.projectName,
            CloudflareContracts24.Accounts.Pages.Projects.Domains.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func create(name: String) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Create {
        try await self.contract.accounts.pages.projects.domains.create(
            accountId: self.accountId,
            projectName: self.projectName,
            CloudflareContracts24.Accounts.Pages.Projects.Domains.Request.Create(name: name)
        )
    }
}

extension Cloudflare.Path.Account.Pages.Project {
    public struct Source: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectName: String
    }
}

extension Cloudflare.Path.Account.Pages.Project {
    public var source: Cloudflare.Path.Account.Pages.Project.Source { .init(contract: contract, accountId: accountId, projectName: projectName) }
}

extension Cloudflare.Path.Account.Pages.Project.Source {
    public func create(
        config: CloudflareContracts24.Accounts.Pages.Projects.Source.Request.Create.Config,
        type: CloudflareContracts24.Accounts.Pages.Projects.Source.Request.Create.TypeValue
    ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Source.Reply.Create {
        try await self.contract.accounts.pages.projects.source.create(
            accountId: self.accountId,
            projectName: self.projectName,
            CloudflareContracts24.Accounts.Pages.Projects.Source.Request.Create(config: config, type: type)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Source.Reply.Delete {
        try await self.contract.accounts.pages.projects.source.delete(accountId: self.accountId, projectName: self.projectName)
    }
}

extension Cloudflare.Path.Account.Pages.Project {
    public struct UploadToken: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectName: String
    }
}

extension Cloudflare.Path.Account.Pages.Project {
    public var uploadToken: Cloudflare.Path.Account.Pages.Project.UploadToken { .init(contract: contract, accountId: accountId, projectName: projectName) }
}

extension Cloudflare.Path.Account.Pages.Project.UploadToken {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.UploadToken.Reply.Get {
        try await self.contract.accounts.pages.projects.uploadToken.get(accountId: self.accountId, projectName: self.projectName)
    }
}

extension Cloudflare.Path.Account.Pages.Project {
    public struct Deployment: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectName: String
        package let deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Pages.Project {
    public func deployment(_ deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Pages.Project.Deployment {
        .init(contract: contract, accountId: accountId, projectName: projectName, deploymentId: deploymentId)
    }
}

extension Cloudflare.Path.Account.Pages.Project.Deployment {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Get {
        try await self.contract.accounts.pages.projects.deployments.get(accountId: self.accountId, projectName: self.projectName, deploymentId: self.deploymentId)
    }

    public func delete(force: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Delete {
        try await self.contract.accounts.pages.projects.deployments.delete(
            accountId: self.accountId,
            projectName: self.projectName,
            deploymentId: self.deploymentId,
            CloudflareContracts24.Accounts.Pages.Projects.Deployments.Request.DeleteQuery(force: force)
        )
    }

    public func retry() async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Retry {
        try await self.contract.accounts.pages.projects.deployments.retry(accountId: self.accountId, projectName: self.projectName, deploymentId: self.deploymentId)
    }

    public func rollback() async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Deployments.Reply.Rollback {
        try await self.contract.accounts.pages.projects.deployments.rollback(accountId: self.accountId, projectName: self.projectName, deploymentId: self.deploymentId)
    }
}

extension Cloudflare.Path.Account.Pages.Project.Deployment {
    public struct History: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectName: String
        package let deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Pages.Project.Deployment {
    public var history: Cloudflare.Path.Account.Pages.Project.Deployment.History { .init(contract: contract, accountId: accountId, projectName: projectName, deploymentId: deploymentId) }
}

extension Cloudflare.Path.Account.Pages.Project.Deployment.History {
    public struct Logs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectName: String
        package let deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Pages.Project.Deployment.History {
    public var logs: Cloudflare.Path.Account.Pages.Project.Deployment.History.Logs { .init(contract: contract, accountId: accountId, projectName: projectName, deploymentId: deploymentId) }
}

extension Cloudflare.Path.Account.Pages.Project.Deployment.History.Logs {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Deployments.History.Logs.Reply.Get {
        try await self.contract.accounts.pages.projects.deployments.history.logs.get(accountId: self.accountId, projectName: self.projectName, deploymentId: self.deploymentId)
    }
}

extension Cloudflare.Path.Account.Pages.Project.Deployment {
    public struct Tails: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectName: String
        package let deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Pages.Project.Deployment {
    public var tails: Cloudflare.Path.Account.Pages.Project.Deployment.Tails { .init(contract: contract, accountId: accountId, projectName: projectName, deploymentId: deploymentId) }
}

extension Cloudflare.Path.Account.Pages.Project.Deployment.Tails {
    public func create(filters: [JSON]? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Reply.Create {
        try await self.contract.accounts.pages.projects.deployments.tails.create(
            accountId: self.accountId,
            projectName: self.projectName,
            deploymentId: self.deploymentId,
            CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Request.Create(filters: filters)
        )
    }
}

extension Cloudflare.Path.Account.Pages.Project.Deployment {
    public struct Tail: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectName: String
        package let deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let tailId: String
    }
}

extension Cloudflare.Path.Account.Pages.Project.Deployment {
    public func tail(_ tailId: String) -> Cloudflare.Path.Account.Pages.Project.Deployment.Tail {
        .init(contract: contract, accountId: accountId, projectName: projectName, deploymentId: deploymentId, tailId: tailId)
    }
}

extension Cloudflare.Path.Account.Pages.Project.Deployment.Tail {
    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Reply.Delete {
        try await self.contract.accounts.pages.projects.deployments.tails.delete(accountId: self.accountId, projectName: self.projectName, deploymentId: self.deploymentId, tailId: self.tailId)
    }
}

extension Cloudflare.Path.Account.Pages.Project {
    public struct Domain: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectName: String
        package let domainName: String
    }
}

extension Cloudflare.Path.Account.Pages.Project {
    public func domain(_ domainName: String) -> Cloudflare.Path.Account.Pages.Project.Domain { .init(contract: contract, accountId: accountId, projectName: projectName, domainName: domainName) }
}

extension Cloudflare.Path.Account.Pages.Project.Domain {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Get {
        try await self.contract.accounts.pages.projects.domains.get(accountId: self.accountId, projectName: self.projectName, domainName: self.domainName)
    }

    public func update() async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Update {
        try await self.contract.accounts.pages.projects.domains.update(accountId: self.accountId, projectName: self.projectName, domainName: self.domainName)
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Delete {
        try await self.contract.accounts.pages.projects.domains.delete(accountId: self.accountId, projectName: self.projectName, domainName: self.domainName)
    }
}

extension Cloudflare.Path.Account {
    public struct PayPerCrawl: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var payPerCrawl: Cloudflare.Path.Account.PayPerCrawl { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.PayPerCrawl {
    public struct Crawler: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.PayPerCrawl {
    public var crawler: Cloudflare.Path.Account.PayPerCrawl.Crawler { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.PayPerCrawl.Crawler {
    public struct Stripe: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.PayPerCrawl.Crawler {
    public var stripe: Cloudflare.Path.Account.PayPerCrawl.Crawler.Stripe { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.PayPerCrawl.Crawler.Stripe {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlGetStripeConfigResponse { try await self.contract.accounts.payPerCrawl.crawler.stripe.get(accountId: self.accountId) }

    public func create() async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlCreateStripeConfigResponse {
        try await self.contract.accounts.payPerCrawl.crawler.stripe.create(accountId: self.accountId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlApiNoResultResponse {
        try await self.contract.accounts.payPerCrawl.crawler.stripe.delete(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.PayPerCrawl {
    public struct Crawlers: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.PayPerCrawl {
    public var crawlers: Cloudflare.Path.Account.PayPerCrawl.Crawlers { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.PayPerCrawl.Crawlers {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlListCrawlersResponse { try await self.contract.accounts.payPerCrawl.crawlers.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.PayPerCrawl {
    public struct Publisher: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.PayPerCrawl {
    public var publisher: Cloudflare.Path.Account.PayPerCrawl.Publisher { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.PayPerCrawl.Publisher {
    public struct Stripe: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.PayPerCrawl.Publisher {
    public var stripe: Cloudflare.Path.Account.PayPerCrawl.Publisher.Stripe { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.PayPerCrawl.Publisher.Stripe {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlGetStripeConfigResponse {
        try await self.contract.accounts.payPerCrawl.publisher.stripe.get(accountId: self.accountId)
    }

    public func create() async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlCreateStripeConfigResponse {
        try await self.contract.accounts.payPerCrawl.publisher.stripe.create(accountId: self.accountId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlApiNoResultResponse {
        try await self.contract.accounts.payPerCrawl.publisher.stripe.delete(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.PayPerCrawl {
    public struct SignatureLink: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.PayPerCrawl {
    public var signatureLink: Cloudflare.Path.Account.PayPerCrawl.SignatureLink { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.PayPerCrawl.SignatureLink {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlGetTermsSignatureLinkResponse {
        try await self.contract.accounts.payPerCrawl.signatureLink.get(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.PayPerCrawl {
    public struct Terms: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.PayPerCrawl {
    public var terms: Cloudflare.Path.Account.PayPerCrawl.Terms { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.PayPerCrawl.Terms {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlGetTermsResponse { try await self.contract.accounts.payPerCrawl.terms.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.PayPerCrawl.Terms {
    public struct Signature: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.PayPerCrawl.Terms {
    public var signature: Cloudflare.Path.Account.PayPerCrawl.Terms.Signature { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.PayPerCrawl.Terms.Signature {
    public func get(remote: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlGetTermsSignatureResponse {
        try await self.contract.accounts.payPerCrawl.terms.signature.get(accountId: self.accountId, CloudflareContracts24.Accounts.PayPerCrawl.Terms.Signature.Request.GetQuery(remote: remote))
    }

    public func create(
        eventType: CloudflareContracts24.Accounts.PayPerCrawl.Terms.Signature.Request.CreateQuery.EventType,
        vid: String
    ) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlApiNoResultResponse {
        try await self.contract.accounts.payPerCrawl.terms.signature.create(
            accountId: self.accountId,
            CloudflareContracts24.Accounts.PayPerCrawl.Terms.Signature.Request.CreateQuery(eventType: eventType, vid: vid)
        )
    }
}

extension Cloudflare.Path.Account.PayPerCrawl {
    public struct ZonesCanBeEnabled: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.PayPerCrawl {
    public var zonesCanBeEnabled: Cloudflare.Path.Account.PayPerCrawl.ZonesCanBeEnabled { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.PayPerCrawl.ZonesCanBeEnabled {
    public func update(zones: [Cloudflare.PayPerCrawlDaricZoneCanBeEnabledUpdate]) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlApiNoResultResponse {
        try await self.contract.accounts.payPerCrawl.zonesCanBeEnabled.update(accountId: self.accountId, CloudflareContracts24.Accounts.PayPerCrawl.ZonesCanBeEnabled.Request.Update(zones: zones))
    }
}

extension Cloudflare.Path.Account.PayPerCrawl.ZonesCanBeEnabled {
    public struct Query: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.PayPerCrawl.ZonesCanBeEnabled {
    public var query: Cloudflare.Path.Account.PayPerCrawl.ZonesCanBeEnabled.Query { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.PayPerCrawl.ZonesCanBeEnabled.Query {
    public func create(zones: [String]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlQueryZonesCanBeEnabledResponse {
        try await self.contract.accounts.payPerCrawl.zonesCanBeEnabled.query.create(
            accountId: self.accountId,
            CloudflareContracts24.Accounts.PayPerCrawl.ZonesCanBeEnabled.Query.Request.Create(zones: zones)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct PayPerUse: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var payPerUse: Cloudflare.Path.Account.PayPerUse { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.PayPerUse {
    public struct Buyer: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.PayPerUse {
    public var buyer: Cloudflare.Path.Account.PayPerUse.Buyer { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.PayPerUse.Buyer {
    public struct Configuration: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.PayPerUse.Buyer {
    public var configuration: Cloudflare.Path.Account.PayPerUse.Buyer.Configuration { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.PayPerUse.Buyer.Configuration {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUOperatorConfigurationResultResponse {
        try await self.contract.accounts.payPerUse.buyer.configuration.get(accountId: self.accountId)
    }

    public func replace(name: String) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUOperatorConfigurationResponse {
        try await self.contract.accounts.payPerUse.buyer.configuration.replace(accountId: self.accountId, CloudflareContracts24.Accounts.PayPerUse.Buyer.Configuration.Request.Replace(name: name))
    }

    public func update(name: String) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUOperatorConfigurationResponse {
        try await self.contract.accounts.payPerUse.buyer.configuration.update(accountId: self.accountId, CloudflareContracts24.Accounts.PayPerUse.Buyer.Configuration.Request.Update(name: name))
    }
}
