public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_12
public import Cloudflare_Contracts_13
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_12
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_9
public import Coder
public import Email
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import IETF_RFC_3339

extension Cloudflare.Path.Account.Ai {
    public struct Websearch: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Ai {
    public var websearch: Cloudflare.Path.Account.Ai.Websearch { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Ai.Websearch {
    public func create(
        options: CloudflareContracts12.Accounts.Ai.Websearch.Request.Create.Options,
        query: String,
        byokAlias: String? = nil,
        limit: Int64? = nil,
        provider: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Websearch.Reply.Create {
        try await self.contract.accounts.ai.websearch.create(
            accountId: self.accountId,
            CloudflareContracts12.Accounts.Ai.Websearch.Request.Create(options: options, query: query, byokAlias: byokAlias, limit: limit, provider: provider)
        )
    }
}

extension Cloudflare.Path.Account.Ai {
    public struct Finetune: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let finetuneId: String
    }
}

extension Cloudflare.Path.Account.Ai {
    public func finetune(_ finetuneId: String) -> Cloudflare.Path.Account.Ai.Finetune { .init(contract: contract, accountId: accountId, finetuneId: finetuneId) }
}

extension Cloudflare.Path.Account.Ai.Finetune {
    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Finetunes.Reply.Delete {
        try await self.contract.accounts.ai.finetunes.delete(accountId: self.accountId, finetuneId: self.finetuneId)
    }
}

extension Cloudflare.Path.Account.Ai.Finetune {
    public struct FinetuneAssets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let finetuneId: String
    }
}

extension Cloudflare.Path.Account.Ai.Finetune {
    public var finetuneAssets: Cloudflare.Path.Account.Ai.Finetune.FinetuneAssets { .init(contract: contract, accountId: accountId, finetuneId: finetuneId) }
}

extension Cloudflare.Path.Account.Ai.Finetune.FinetuneAssets {
    public func create(file: HTTP.Body.Multipart.File, fileName: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigDeleteGatewayLogsReply {
        try await self.contract.accounts.ai.finetunes.finetuneAssets.create(
            accountId: self.accountId,
            finetuneId: self.finetuneId,
            CloudflareContracts12.Accounts.Ai.Finetunes.FinetuneAssets.Request.Create(file: file, fileName: fileName)
        )
    }
}

extension Cloudflare.Path.Account.Ai.Finetune {
    public struct File: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let finetuneId: String
        package let fileName: String
    }
}

extension Cloudflare.Path.Account.Ai.Finetune {
    public func file(_ fileName: String) -> Cloudflare.Path.Account.Ai.Finetune.File { .init(contract: contract, accountId: accountId, finetuneId: finetuneId, fileName: fileName) }
}

extension Cloudflare.Path.Account.Ai.Finetune.File {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Finetunes.FinetuneAssets.Reply.Get {
        try await self.contract.accounts.ai.finetunes.finetuneAssets.get(accountId: self.accountId, finetuneId: self.finetuneId, fileName: self.fileName)
    }
}

extension Cloudflare.Path.Account.Ai {
    public struct Model: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let modelName: String
    }
}

extension Cloudflare.Path.Account.Ai {
    public func model(_ modelName: String) -> Cloudflare.Path.Account.Ai.Model { .init(contract: contract, accountId: accountId, modelName: modelName) }
}

extension Cloudflare.Path.Account.Ai.Model {
    public func run(_ request: CloudflareContracts12.Accounts.Ai.Run.Request.RunBody) async throws(Cloudflare.Failure) -> CloudflareContracts12.Accounts.Ai.Run.Reply.Run {
        try await self.contract.accounts.ai.run.run(accountId: self.accountId, modelName: self.modelName, request)
    }
}

extension Cloudflare.Path.Account {
    public struct Alerting: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var alerting: Cloudflare.Path.Account.Alerting { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Alerting {
    public struct V3: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Alerting {
    public var v3: Cloudflare.Path.Account.Alerting.V3 { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Alerting.V3 {
    public struct AvailableAlerts: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Alerting.V3 {
    public var availableAlerts: Cloudflare.Path.Account.Alerting.V3.AvailableAlerts { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Alerting.V3.AvailableAlerts {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AaaAlertsResponseCollection { try await self.contract.accounts.alerting.v3.availableAlerts.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Alerting.V3 {
    public struct Destinations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Alerting.V3 {
    public var destinations: Cloudflare.Path.Account.Alerting.V3.Destinations { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Alerting.V3.Destinations {
    public struct Eligible: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Alerting.V3.Destinations {
    public var eligible: Cloudflare.Path.Account.Alerting.V3.Destinations.Eligible { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Alerting.V3.Destinations.Eligible {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AaaSchemasResponseCollection { try await self.contract.accounts.alerting.v3.destinations.eligible.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Alerting.V3.Destinations {
    public struct Pagerduty: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Alerting.V3.Destinations {
    public var pagerduty: Cloudflare.Path.Account.Alerting.V3.Destinations.Pagerduty { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Alerting.V3.Destinations.Pagerduty {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AaaComponentsSchemasResponseCollection {
        try await self.contract.accounts.alerting.v3.destinations.pagerduty.list(accountId: self.accountId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AaaApiResponseCommon2 { try await self.contract.accounts.alerting.v3.destinations.pagerduty.delete(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Alerting.V3.Destinations.Pagerduty {
    public struct Connect: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Alerting.V3.Destinations.Pagerduty {
    public var connect: Cloudflare.Path.Account.Alerting.V3.Destinations.Pagerduty.Connect { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Alerting.V3.Destinations.Pagerduty.Connect {
    public func create() async throws(Cloudflare.Failure) -> Cloudflare.AaaSensitiveIdResponse {
        try await self.contract.accounts.alerting.v3.destinations.pagerduty.connect.create(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Alerting.V3.Destinations.Pagerduty {
    public struct Token: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tokenId: String
    }
}

extension Cloudflare.Path.Account.Alerting.V3.Destinations.Pagerduty {
    public func token(_ tokenId: String) -> Cloudflare.Path.Account.Alerting.V3.Destinations.Pagerduty.Token { .init(contract: contract, accountId: accountId, tokenId: tokenId) }
}

extension Cloudflare.Path.Account.Alerting.V3.Destinations.Pagerduty.Token {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AaaIdResponse {
        try await self.contract.accounts.alerting.v3.destinations.pagerduty.connect.get(accountId: self.accountId, tokenId: self.tokenId)
    }
}

extension Cloudflare.Path.Account.Alerting.V3.Destinations {
    public struct Webhooks: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Alerting.V3.Destinations {
    public var webhooks: Cloudflare.Path.Account.Alerting.V3.Destinations.Webhooks { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Alerting.V3.Destinations.Webhooks {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AaaWebhooksComponentsSchemasResponseCollection {
        try await self.contract.accounts.alerting.v3.destinations.webhooks.list(accountId: self.accountId)
    }

    public func create(name: String, url: String, headers: [Cloudflare.AaaWebhookHeaderCreateRequest]? = nil, secret: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AaaIdResponse {
        try await self.contract.accounts.alerting.v3.destinations.webhooks.create(
            accountId: self.accountId,
            CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks.Request.Create(name: name, url: url, headers: headers, secret: secret)
        )
    }
}

extension Cloudflare.Path.Account.Alerting.V3.Destinations {
    public struct Webhook: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let webhookId: String
    }
}

extension Cloudflare.Path.Account.Alerting.V3.Destinations {
    public func webhook(_ webhookId: String) -> Cloudflare.Path.Account.Alerting.V3.Destinations.Webhook { .init(contract: contract, accountId: accountId, webhookId: webhookId) }
}

extension Cloudflare.Path.Account.Alerting.V3.Destinations.Webhook {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AaaSchemasSingleResponse {
        try await self.contract.accounts.alerting.v3.destinations.webhooks.get(accountId: self.accountId, webhookId: self.webhookId)
    }

    public func replace(name: String, headers: [Cloudflare.AaaWebhookHeaderUpdateRequest]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AaaIdResponse {
        try await self.contract.accounts.alerting.v3.destinations.webhooks.replace(
            accountId: self.accountId,
            webhookId: self.webhookId,
            CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks.Request.Replace(name: name, headers: headers)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AaaApiResponseCommon2 {
        try await self.contract.accounts.alerting.v3.destinations.webhooks.delete(accountId: self.accountId, webhookId: self.webhookId)
    }
}

extension Cloudflare.Path.Account.Alerting.V3 {
    public struct History: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Alerting.V3 {
    public var history: Cloudflare.Path.Account.Alerting.V3.History { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Alerting.V3.History {
    public func list(
        perPage: Int64? = nil,
        before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        page: Int64? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AaaHistoryComponentsSchemasResponseCollection {
        try await self.contract.accounts.alerting.v3.history.list(
            accountId: self.accountId,
            CloudflareContracts13.Accounts.Alerting.V3.History.Request.ListQuery(perPage: perPage, before: before, page: page, since: since)
        )
    }
}

extension Cloudflare.Path.Account.Alerting.V3 {
    public struct Policies: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Alerting.V3 {
    public var policies: Cloudflare.Path.Account.Alerting.V3.Policies { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Alerting.V3.Policies {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AaaPoliciesComponentsSchemasResponseCollection {
        try await self.contract.accounts.alerting.v3.policies.list(accountId: self.accountId)
    }

    public func create(
        alertType: CloudflareContracts13.Accounts.Alerting.V3.Policies.Request.Create.AlertType,
        enabled: Bool,
        mechanisms: Cloudflare.AaaMechanisms,
        name: String,
        alertInterval: String? = nil,
        description: String? = nil,
        filters: Cloudflare.AaaFilters? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AaaIdResponse {
        try await self.contract.accounts.alerting.v3.policies.create(
            accountId: self.accountId,
            CloudflareContracts13.Accounts.Alerting.V3.Policies.Request.Create(
                alertType: alertType,
                enabled: enabled,
                mechanisms: mechanisms,
                name: name,
                alertInterval: alertInterval,
                description: description,
                filters: filters
            )
        )
    }
}

extension Cloudflare.Path.Account.Alerting.V3 {
    public struct Silences: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Alerting.V3 {
    public var silences: Cloudflare.Path.Account.Alerting.V3.Silences { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Alerting.V3.Silences {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AaaSilencesComponentsSchemasResponseCollection {
        try await self.contract.accounts.alerting.v3.silences.list(accountId: self.accountId)
    }

    public func create(_ request: [Cloudflare.AaaSilenceCreateRequest]) async throws(Cloudflare.Failure) -> Cloudflare.AaaApiResponseCommon2 {
        try await self.contract.accounts.alerting.v3.silences.create(accountId: self.accountId, request)
    }

    public func replace(_ request: [Cloudflare.AaaSilenceUpdateRequest]) async throws(Cloudflare.Failure) -> Cloudflare.AaaSilencesComponentsSchemasResponseCollection {
        try await self.contract.accounts.alerting.v3.silences.replace(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account.Alerting.V3 {
    public struct Policy: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let policyId: String
    }
}

extension Cloudflare.Path.Account.Alerting.V3 {
    public func policy(_ policyId: String) -> Cloudflare.Path.Account.Alerting.V3.Policy { .init(contract: contract, accountId: accountId, policyId: policyId) }
}

extension Cloudflare.Path.Account.Alerting.V3.Policy {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AaaSingleResponse {
        try await self.contract.accounts.alerting.v3.policies.get(accountId: self.accountId, policyId: self.policyId)
    }

    public func replace(
        alertInterval: String? = nil,
        alertType: CloudflareContracts13.Accounts.Alerting.V3.Policies.Request.Replace.AlertType? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        filters: Cloudflare.AaaFilters? = nil,
        mechanisms: Cloudflare.AaaMechanisms? = nil,
        name: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AaaIdResponse {
        try await self.contract.accounts.alerting.v3.policies.replace(
            accountId: self.accountId,
            policyId: self.policyId,
            CloudflareContracts13.Accounts.Alerting.V3.Policies.Request.Replace(
                alertInterval: alertInterval,
                alertType: alertType,
                description: description,
                enabled: enabled,
                filters: filters,
                mechanisms: mechanisms,
                name: name
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AaaApiResponseCollection {
        try await self.contract.accounts.alerting.v3.policies.delete(accountId: self.accountId, policyId: self.policyId)
    }

    public func test(severity: Int64? = nil, source: String? = nil, stateCorrelationId: String? = nil, stateEvent: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AaaApiResponseCommon2 {
        try await self.contract.accounts.alerting.v3.policies.test(
            accountId: self.accountId,
            policyId: self.policyId,
            CloudflareContracts13.Accounts.Alerting.V3.Policies.Request.Test(severity: severity, source: source, stateCorrelationId: stateCorrelationId, stateEvent: stateEvent)
        )
    }
}

extension Cloudflare.Path.Account.Alerting.V3.Policy {
    public struct Email: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let policyId: String
    }
}

extension Cloudflare.Path.Account.Alerting.V3.Policy {
    public var email: Cloudflare.Path.Account.Alerting.V3.Policy.Email { .init(contract: contract, accountId: accountId, policyId: policyId) }
}

extension Cloudflare.Path.Account.Alerting.V3.Policy.Email {
    public struct Unsubscribe: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let policyId: String
    }
}

extension Cloudflare.Path.Account.Alerting.V3.Policy.Email {
    public var unsubscribe: Cloudflare.Path.Account.Alerting.V3.Policy.Email.Unsubscribe { .init(contract: contract, accountId: accountId, policyId: policyId) }
}

extension Cloudflare.Path.Account.Alerting.V3.Policy.Email.Unsubscribe {
    public func get(email: Coder::Coder.Text<Email::Email.Address>, token: String) async throws(Cloudflare.Failure) -> Cloudflare.AaaUnsubscribeEmailSingleResponse {
        try await self.contract.accounts.alerting.v3.policies.email.unsubscribe.get(
            accountId: self.accountId,
            policyId: self.policyId,
            CloudflareContracts13.Accounts.Alerting.V3.Policies.Email.Unsubscribe.Request.GetQuery(email: email, token: token)
        )
    }

    public func create(email: Coder::Coder.Text<Email::Email.Address>, token: String) async throws(Cloudflare.Failure) -> Cloudflare.AaaUnsubscribeEmailPostSingleResponse {
        try await self.contract.accounts.alerting.v3.policies.email.unsubscribe.create(
            accountId: self.accountId,
            policyId: self.policyId,
            CloudflareContracts13.Accounts.Alerting.V3.Policies.Email.Unsubscribe.Request.CreateQuery(email: email, token: token)
        )
    }
}

extension Cloudflare.Path.Account.Alerting.V3 {
    public struct Silence: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let silenceId: String
    }
}

extension Cloudflare.Path.Account.Alerting.V3 {
    public func silence(_ silenceId: String) -> Cloudflare.Path.Account.Alerting.V3.Silence { .init(contract: contract, accountId: accountId, silenceId: silenceId) }
}

extension Cloudflare.Path.Account.Alerting.V3.Silence {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AaaSilenceComponentsSchemasResponseCollection {
        try await self.contract.accounts.alerting.v3.silences.get(accountId: self.accountId, silenceId: self.silenceId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AaaApiResponseCommon2 {
        try await self.contract.accounts.alerting.v3.silences.delete(accountId: self.accountId, silenceId: self.silenceId)
    }
}

extension Cloudflare.Path.Account {
    public struct Analytics: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var analytics: Cloudflare.Path.Account.Analytics { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Analytics {
    public struct Query: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Analytics {
    public var query: Cloudflare.Path.Account.Analytics.Query { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Analytics.Query {
    public struct DataSecurity: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Analytics.Query {
    public var dataSecurity: Cloudflare.Path.Account.Analytics.Query.DataSecurity { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Analytics.Query.DataSecurity {
    public struct ContentFindings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Analytics.Query.DataSecurity {
    public var contentFindings: Cloudflare.Path.Account.Analytics.Query.DataSecurity.ContentFindings { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Analytics.Query.DataSecurity.ContentFindings {
    public struct TopN: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Analytics.Query.DataSecurity.ContentFindings {
    public var topN: Cloudflare.Path.Account.Analytics.Query.DataSecurity.ContentFindings.TopN { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Analytics.Query.DataSecurity.ContentFindings.TopN {
    public func create(
        filters: [Cloudflare.ArtFilter],
        from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        n: Int64,
        to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
    ) async throws(Cloudflare.Failure) -> Cloudflare.ArtTopNResponse {
        try await self.contract.accounts.analytics.query.dataSecurity.contentFindings.topN.create(
            accountId: self.accountId,
            CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.ContentFindings.TopN.Request.Create(filters: filters, from: from, n: n, to: to)
        )
    }
}

extension Cloudflare.Path.Account.Analytics.Query.DataSecurity {
    public struct Findings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Analytics.Query.DataSecurity {
    public var findings: Cloudflare.Path.Account.Analytics.Query.DataSecurity.Findings { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Analytics.Query.DataSecurity.Findings {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Analytics.Query.DataSecurity.Findings {
    public var summary: Cloudflare.Path.Account.Analytics.Query.DataSecurity.Findings.Summary { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Analytics.Query.DataSecurity.Findings.Summary {
    public func create(
        filters: [Cloudflare.ArtFilter],
        from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
    ) async throws(Cloudflare.Failure) -> Cloudflare.ArtSummaryResponse {
        try await self.contract.accounts.analytics.query.dataSecurity.findings.summary.create(
            accountId: self.accountId,
            CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.Findings.Summary.Request.Create(filters: filters, from: from, to: to)
        )
    }
}

extension Cloudflare.Path.Account.Analytics.Query.DataSecurity.Findings {
    public struct Timeseries: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Analytics.Query.DataSecurity.Findings {
    public var timeseries: Cloudflare.Path.Account.Analytics.Query.DataSecurity.Findings.Timeseries { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Analytics.Query.DataSecurity.Findings.Timeseries {
    public func create(
        filters: [Cloudflare.ArtFilter],
        from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
    ) async throws(Cloudflare.Failure) -> Cloudflare.ArtDataSecurityFindingsTimeseriesResponse {
        try await self.contract.accounts.analytics.query.dataSecurity.findings.timeseries.create(
            accountId: self.accountId,
            CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.Findings.Timeseries.Request.Create(filters: filters, from: from, to: to)
        )
    }
}
