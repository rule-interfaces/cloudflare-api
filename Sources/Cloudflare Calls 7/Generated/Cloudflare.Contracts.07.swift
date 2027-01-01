public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_27
public import Cloudflare_Contracts_28
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Cloudflare.Path.Account.SecurityCenter {
    public struct Partners: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.SecurityCenter {
    public var partners: Cloudflare.Path.Account.SecurityCenter.Partners { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.SecurityCenter {
    public struct State: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.SecurityCenter {
    public var state: Cloudflare.Path.Account.SecurityCenter.State { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.SecurityCenter.State {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts27.Accounts.SecurityCenter.State.Reply.Get {
        try await self.contract.accounts.securityCenter.state.get(accountId: self.accountId)
    }

    public func replace(scansEnabled: Bool) async throws(Cloudflare.Failure) -> CloudflareContracts27.Accounts.SecurityCenter.State.Reply.Replace {
        try await self.contract.accounts.securityCenter.state.replace(accountId: self.accountId, CloudflareContracts27.Accounts.SecurityCenter.State.Request.Replace(scansEnabled: scansEnabled))
    }
}

extension Cloudflare.Path.Account.SecurityCenter {
    public struct Issue: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let issueId: String
    }
}

extension Cloudflare.Path.Account.SecurityCenter {
    public func issue(_ issueId: String) -> Cloudflare.Path.Account.SecurityCenter.Issue { .init(contract: contract, accountId: accountId, issueId: issueId) }
}

extension Cloudflare.Path.Account.SecurityCenter.Issue {
    public struct AuditLog: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let issueId: String
    }
}

extension Cloudflare.Path.Account.SecurityCenter.Issue {
    public var auditLog: Cloudflare.Path.Account.SecurityCenter.Issue.AuditLog { .init(contract: contract, accountId: accountId, issueId: issueId) }
}

extension Cloudflare.Path.Account.SecurityCenter.Issue.AuditLog {
    public func list(
        perPage: Int64? = nil,
        cursor: String? = nil,
        fieldChanged: CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdIssueIdQuery.FieldChanged? = nil,
        changedBy: String? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        order: CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdIssueIdQuery.Order? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterAuditLogResponse {
        try await self.contract.accounts.securityCenter.insights.auditLog.list(
            accountId: self.accountId,
            issueId: self.issueId,
            CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdIssueIdQuery(
                perPage: perPage,
                cursor: cursor,
                fieldChanged: fieldChanged,
                changedBy: changedBy,
                since: since,
                before: before,
                order: order
            )
        )
    }
}

extension Cloudflare.Path.Account.SecurityCenter.Issue {
    public struct Classification: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let issueId: String
    }
}

extension Cloudflare.Path.Account.SecurityCenter.Issue {
    public var classification: Cloudflare.Path.Account.SecurityCenter.Issue.Classification { .init(contract: contract, accountId: accountId, issueId: issueId) }
}

extension Cloudflare.Path.Account.SecurityCenter.Issue.Classification {
    public func update(
        classification: CloudflareContracts27.Accounts.SecurityCenter.Insights.Classification.Request.Update.Classification? = nil,
        rationale: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterApiResponseSingle {
        try await self.contract.accounts.securityCenter.insights.classification.update(
            accountId: self.accountId,
            issueId: self.issueId,
            CloudflareContracts27.Accounts.SecurityCenter.Insights.Classification.Request.Update(classification: classification, rationale: rationale)
        )
    }
}

extension Cloudflare.Path.Account.SecurityCenter.Issue {
    public struct Context: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let issueId: String
    }
}

extension Cloudflare.Path.Account.SecurityCenter.Issue {
    public var context: Cloudflare.Path.Account.SecurityCenter.Issue.Context { .init(contract: contract, accountId: accountId, issueId: issueId) }
}

extension Cloudflare.Path.Account.SecurityCenter.Issue.Context {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts27.Accounts.SecurityCenter.Insights.Context.Reply.Get {
        try await self.contract.accounts.securityCenter.insights.context.get(accountId: self.accountId, issueId: self.issueId)
    }
}

extension Cloudflare.Path.Account.SecurityCenter.Issue {
    public struct Dismiss: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let issueId: String
    }
}

extension Cloudflare.Path.Account.SecurityCenter.Issue {
    public var dismiss: Cloudflare.Path.Account.SecurityCenter.Issue.Dismiss { .init(contract: contract, accountId: accountId, issueId: issueId) }
}

extension Cloudflare.Path.Account.SecurityCenter.Issue.Dismiss {
    public func replace(dismiss: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterApiResponseSingle {
        try await self.contract.accounts.securityCenter.insights.dismiss.replace(
            accountId: self.accountId,
            issueId: self.issueId,
            CloudflareContracts27.Accounts.SecurityCenter.Insights.Dismiss.Request.Replace(dismiss: dismiss)
        )
    }
}

extension Cloudflare.Path.Account.SecurityCenter {
    public struct Partner: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let partner: String
    }
}

extension Cloudflare.Path.Account.SecurityCenter {
    public func partner(_ partner: String) -> Cloudflare.Path.Account.SecurityCenter.Partner { .init(contract: contract, accountId: accountId, partner: partner) }
}

extension Cloudflare.Path.Account.SecurityCenter.Partner {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let partner: String
    }
}

extension Cloudflare.Path.Account.SecurityCenter.Partner {
    public var settings: Cloudflare.Path.Account.SecurityCenter.Partner.Settings { .init(contract: contract, accountId: accountId, partner: partner) }
}

extension Cloudflare.Path.Account.SecurityCenter.Partner.Settings {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterPartnerSettingsGetResponse {
        try await self.contract.accounts.securityCenter.partners.settings.get(accountId: self.accountId, partner: self.partner)
    }

    public func create(enabled: Bool) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterPartnerSettingsPostResponse {
        try await self.contract.accounts.securityCenter.partners.settings.create(
            accountId: self.accountId,
            partner: self.partner,
            CloudflareContracts27.Accounts.SecurityCenter.Partners.Settings.Request.Create(enabled: enabled)
        )
    }
}

extension Cloudflare.Path.Account.SecurityCenter.Partner {
    public struct ShadowZones: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let partner: String
    }
}

extension Cloudflare.Path.Account.SecurityCenter.Partner {
    public var shadowZones: Cloudflare.Path.Account.SecurityCenter.Partner.ShadowZones { .init(contract: contract, accountId: accountId, partner: partner) }
}

extension Cloudflare.Path.Account.SecurityCenter.Partner.ShadowZones {
    public func get(cursor: String? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterShadowZonesResponse {
        try await self.contract.accounts.securityCenter.partners.shadowZones.get(
            accountId: self.accountId,
            partner: self.partner,
            CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Request.GetQuery(cursor: cursor, perPage: perPage)
        ).body
    }

    public func getReply(
        cursor: String? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Reply.GetHeaders, Cloudflare.SecurityCenterShadowZonesResponse> {
        try await self.contract.accounts.securityCenter.partners.shadowZones.get(
            accountId: self.accountId,
            partner: self.partner,
            CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Request.GetQuery(cursor: cursor, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.SecurityCenter.Partner {
    public struct Domain: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let partner: String
        package let domain: String
    }
}

extension Cloudflare.Path.Account.SecurityCenter.Partner {
    public func domain(_ domain: String) -> Cloudflare.Path.Account.SecurityCenter.Partner.Domain { .init(contract: contract, accountId: accountId, partner: partner, domain: domain) }
}

extension Cloudflare.Path.Account.SecurityCenter.Partner.Domain {
    public struct Hosts: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let partner: String
        package let domain: String
    }
}

extension Cloudflare.Path.Account.SecurityCenter.Partner.Domain {
    public var hosts: Cloudflare.Path.Account.SecurityCenter.Partner.Domain.Hosts { .init(contract: contract, accountId: accountId, partner: partner, domain: domain) }
}

extension Cloudflare.Path.Account.SecurityCenter.Partner.Domain.Hosts {
    public func get(cursor: String? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterShadowHostsResponse {
        try await self.contract.accounts.securityCenter.partners.shadowZones.hosts.get(
            accountId: self.accountId,
            partner: self.partner,
            domain: self.domain,
            CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Hosts.Request.GetQuery(cursor: cursor, perPage: perPage)
        ).body
    }

    public func getReply(
        cursor: String? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Hosts.Reply.GetHeaders, Cloudflare.SecurityCenterShadowHostsResponse> {
        try await self.contract.accounts.securityCenter.partners.shadowZones.hosts.get(
            accountId: self.accountId,
            partner: self.partner,
            domain: self.domain,
            CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Hosts.Request.GetQuery(cursor: cursor, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var settings: Cloudflare.Path.Account.Settings { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Settings {
    public struct Transformations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Settings {
    public var transformations: Cloudflare.Path.Account.Settings.Transformations { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Settings.Transformations {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts27.Accounts.Settings.Transformations.Reply.List {
        try await self.contract.accounts.settings.transformations.list(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Settings.Transformations {
    public struct Workers: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Settings.Transformations {
    public var workers: Cloudflare.Path.Account.Settings.Transformations.Workers { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Settings.Transformations {
    public struct Script: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptName: String
    }
}

extension Cloudflare.Path.Account.Settings.Transformations {
    public func script(_ scriptName: String) -> Cloudflare.Path.Account.Settings.Transformations.Script { .init(contract: contract, accountId: accountId, scriptName: scriptName) }
}

extension Cloudflare.Path.Account.Settings.Transformations.Script {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts27.Accounts.Settings.Transformations.Workers.Reply.Get {
        try await self.contract.accounts.settings.transformations.workers.get(accountId: self.accountId, scriptName: self.scriptName)
    }

    public func replace(enabled: Bool, allowedOrigins: [String]? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts27.Accounts.Settings.Transformations.Workers.Reply.Replace {
        try await self.contract.accounts.settings.transformations.workers.replace(
            accountId: self.accountId,
            scriptName: self.scriptName,
            CloudflareContracts27.Accounts.Settings.Transformations.Workers.Request.Replace(enabled: enabled, allowedOrigins: allowedOrigins)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts27.Accounts.Settings.Transformations.Workers.Reply.Delete {
        try await self.contract.accounts.settings.transformations.workers.delete(accountId: self.accountId, scriptName: self.scriptName)
    }
}

extension Cloudflare.Path.Account.Settings {
    public struct UtBilling: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Settings {
    public var utBilling: Cloudflare.Path.Account.Settings.UtBilling { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Settings.UtBilling {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts27.Accounts.Settings.UtBilling.Reply.Get {
        try await self.contract.accounts.settings.utBilling.get(accountId: self.accountId)
    }

    public func update() async throws(Cloudflare.Failure) -> CloudflareContracts27.Accounts.Settings.UtBilling.Reply.Update {
        try await self.contract.accounts.settings.utBilling.update(accountId: self.accountId, CloudflareContracts27.Accounts.Settings.UtBilling.Request.Update())
    }
}

extension Cloudflare.Path.Account {
    public struct Shares: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var shares: Cloudflare.Path.Account.Shares { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Shares {
    public func list(
        status: CloudflareContracts27.Accounts.Shares.Request.ListQuery.Status? = nil,
        kind: CloudflareContracts27.Accounts.Shares.Request.ListQuery.Kind? = nil,
        targetType: CloudflareContracts27.Accounts.Shares.Request.ListQuery.TargetType? = nil,
        resourceTypes: [CloudflareContracts27.Accounts.Shares.Request.ListQuery.ResourceTypes]? = nil,
        order: CloudflareContracts27.Accounts.Shares.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts27.Accounts.Shares.Request.ListQuery.Direction? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        includeResources: Bool? = nil,
        includeRecipientCounts: Bool? = nil,
        includeTagsFrom: CloudflareContracts27.Accounts.Shares.Request.ListQuery.IncludeTagsFrom? = nil,
        tag: [String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareResponseCollection {
        try await self.contract.accounts.shares.list(
            accountId: self.accountId,
            CloudflareContracts27.Accounts.Shares.Request.ListQuery(
                status: status,
                kind: kind,
                targetType: targetType,
                resourceTypes: resourceTypes,
                order: order,
                direction: direction,
                page: page,
                perPage: perPage,
                includeResources: includeResources,
                includeRecipientCounts: includeRecipientCounts,
                includeTagsFrom: includeTagsFrom,
                tag: tag
            )
        )
    }

    public func create(
        name: String,
        excludedRecipients: [Cloudflare.ResourceSharingCreateShareExcludedRecipientRequest]? = nil,
        recipients: [Cloudflare.ResourceSharingCreateShareRecipientRequest]? = nil,
        resources: [Cloudflare.ResourceSharingCreateShareResourceRequest]? = nil,
        tags: [String: String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareResponseSingle {
        try await self.contract.accounts.shares.create(
            accountId: self.accountId,
            CloudflareContracts27.Accounts.Shares.Request.Create(name: name, excludedRecipients: excludedRecipients, recipients: recipients, resources: resources, tags: tags)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct Slurper: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var slurper: Cloudflare.Path.Account.Slurper { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Slurper {
    public struct Jobs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Slurper {
    public var jobs: Cloudflare.Path.Account.Slurper.Jobs { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Slurper.Jobs {
    public func list(limit: Int64? = nil, offset: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Slurper.Jobs.Reply.List {
        try await self.contract.accounts.slurper.jobs.list(accountId: self.accountId, CloudflareContracts28.Accounts.Slurper.Jobs.Request.ListQuery(limit: limit, offset: offset))
    }

    public func create(
        overwrite: Bool? = nil,
        source: Cloudflare.R2SlurperSourceJobSchema? = nil,
        target: Cloudflare.R2SlurperR2TargetSchema? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Slurper.Jobs.Reply.Create {
        try await self.contract.accounts.slurper.jobs.create(
            accountId: self.accountId,
            CloudflareContracts28.Accounts.Slurper.Jobs.Request.Create(overwrite: overwrite, source: source, target: target)
        )
    }
}

extension Cloudflare.Path.Account.Slurper.Jobs {
    public struct AbortAll: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Slurper.Jobs {
    public var abortAll: Cloudflare.Path.Account.Slurper.Jobs.AbortAll { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Slurper.Jobs.AbortAll {
    public func replace() async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Slurper.Jobs.AbortAll.Reply.Replace {
        try await self.contract.accounts.slurper.jobs.abortAll.replace(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Slurper {
    public struct Source: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Slurper {
    public var source: Cloudflare.Path.Account.Slurper.Source { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Slurper.Source {
    public struct ConnectivityPrecheck: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Slurper.Source {
    public var connectivityPrecheck: Cloudflare.Path.Account.Slurper.Source.ConnectivityPrecheck { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Slurper.Source.ConnectivityPrecheck {
    public func replace(_ request: Cloudflare.R2SlurperSourceJobSchema) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Slurper.Source.ConnectivityPrecheck.Reply.Replace {
        try await self.contract.accounts.slurper.source.connectivityPrecheck.replace(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account.Slurper {
    public struct Target: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Slurper {
    public var target: Cloudflare.Path.Account.Slurper.Target { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Slurper.Target {
    public struct ConnectivityPrecheck: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Slurper.Target {
    public var connectivityPrecheck: Cloudflare.Path.Account.Slurper.Target.ConnectivityPrecheck { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Slurper.Target.ConnectivityPrecheck {
    public func replace(
        bucket: String,
        secret: Cloudflare.R2SlurperS3LikeCredsSchema,
        jurisdiction: CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck.Request.Replace.Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck.Reply.Replace {
        try await self.contract.accounts.slurper.target.connectivityPrecheck.replace(
            accountId: self.accountId,
            CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck.Request.Replace(bucket: bucket, secret: secret, jurisdiction: jurisdiction)
        )
    }
}

extension Cloudflare.Path.Account.Slurper {
    public struct Job: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let jobId: String
    }
}

extension Cloudflare.Path.Account.Slurper {
    public func job(_ jobId: String) -> Cloudflare.Path.Account.Slurper.Job { .init(contract: contract, accountId: accountId, jobId: jobId) }
}

extension Cloudflare.Path.Account.Slurper.Job {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Slurper.Jobs.Reply.Get {
        try await self.contract.accounts.slurper.jobs.get(accountId: self.accountId, jobId: self.jobId)
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Slurper.Jobs.Reply.Delete {
        try await self.contract.accounts.slurper.jobs.delete(accountId: self.accountId, jobId: self.jobId)
    }
}

extension Cloudflare.Path.Account.Slurper.Job {
    public struct Abort: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let jobId: String
    }
}

extension Cloudflare.Path.Account.Slurper.Job {
    public var abort: Cloudflare.Path.Account.Slurper.Job.Abort { .init(contract: contract, accountId: accountId, jobId: jobId) }
}

extension Cloudflare.Path.Account.Slurper.Job.Abort {
    public func replace() async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Slurper.Jobs.Abort.Reply.Replace {
        try await self.contract.accounts.slurper.jobs.abort.replace(accountId: self.accountId, jobId: self.jobId)
    }
}

extension Cloudflare.Path.Account.Slurper.Job {
    public struct Logs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let jobId: String
    }
}

extension Cloudflare.Path.Account.Slurper.Job {
    public var logs: Cloudflare.Path.Account.Slurper.Job.Logs { .init(contract: contract, accountId: accountId, jobId: jobId) }
}

extension Cloudflare.Path.Account.Slurper.Job.Logs {
    public func list(limit: Int64? = nil, offset: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Slurper.Jobs.Logs.Reply.List {
        try await self.contract.accounts.slurper.jobs.logs.list(
            accountId: self.accountId,
            jobId: self.jobId,
            CloudflareContracts28.Accounts.Slurper.Jobs.Logs.Request.ListQuery(limit: limit, offset: offset)
        )
    }
}
