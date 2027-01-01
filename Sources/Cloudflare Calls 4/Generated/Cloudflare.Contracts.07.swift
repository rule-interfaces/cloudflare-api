public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Calls_3
public import Cloudflare_Contracts_4
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Cloudflare.Path.Account.CloudforceOne.V2.CredentialMonitor {
    public struct Matches: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.CredentialMonitor {
    public var matches: Cloudflare.Path.Account.CloudforceOne.V2.CredentialMonitor.Matches { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.CredentialMonitor.Matches {
    public func list(
        domain: String? = nil,
        username: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Matches.Reply.List {
        try await self.contract.accounts.cloudforceOne.v2.credentialMonitor.matches.list(
            accountId: self.accountId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Matches.Request.ListQuery(domain: domain, username: username, page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.CredentialMonitor {
    public struct Domain: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: Int64
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.CredentialMonitor {
    public func domain(_ id: Int64) -> Cloudflare.Path.Account.CloudforceOne.V2.CredentialMonitor.Domain { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.CredentialMonitor.Domain {
    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply.Delete {
        try await self.contract.accounts.cloudforceOne.v2.credentialMonitor.domains.delete(accountId: self.accountId, id: self.id)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2 {
    public struct Events: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2 {
    public var events: Cloudflare.Path.Account.CloudforceOne.V2.Events { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Events {
    public struct Graphql: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Events {
    public var graphql: Cloudflare.Path.Account.CloudforceOne.V2.Events.Graphql { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Events.Graphql {
    public func create() async throws(Cloudflare.Failure) -> Cloudflare.PostEventGraphQLReply { try await self.contract.accounts.cloudforceOne.v2.events.graphql.create(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2 {
    public struct PriorityIntelligence: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2 {
    public var priorityIntelligence: Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence {
    public func get(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.get(
            accountId: self.accountId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.GetAccountIdQuery(page: page, perPage: perPage)
        )
    }

    public func create(
        basedOn: Cloudflare.BasedOn? = nil,
        datasetScope: Cloudflare.DatasetScope? = nil,
        definition: Cloudflare.CloudforceOneEventsPirDefinition? = nil,
        digestIntervalHours: Int64? = nil,
        intent: Cloudflare.Intent? = nil,
        labels: [String]? = nil,
        model: String? = nil,
        notificationMode: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Create.NotificationMode? = nil,
        priority: Int64? = nil,
        query: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Create.Query? = nil,
        querySource: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Create.QuerySource? = nil,
        requirement: String? = nil,
        status: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Create.Status? = nil,
        title: String? = nil,
        tlp: String? = nil
    ) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.create(
            accountId: self.accountId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Create(
                basedOn: basedOn,
                datasetScope: datasetScope,
                definition: definition,
                digestIntervalHours: digestIntervalHours,
                intent: intent,
                labels: labels,
                model: model,
                notificationMode: notificationMode,
                priority: priority,
                query: query,
                querySource: querySource,
                requirement: requirement,
                status: status,
                title: title,
                tlp: tlp
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence {
    public struct Constants: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence {
    public var constants: Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Constants { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Constants {
    public func get() async throws(Cloudflare.Failure) { try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.constants.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence {
    public struct Filters: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence {
    public var filters: Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Filters { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Filters {
    public struct Generate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Filters {
    public var generate: Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Filters.Generate { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Filters.Generate {
    public func create(requirement: String) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Reply.Create {
        try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.filters.generate.create(
            accountId: self.accountId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters.Generate.Request.Create(requirement: requirement)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence {
    public struct Interests: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence {
    public var interests: Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Interests { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Interests {
    public func get(
        page: Int64? = nil,
        perPage: Int64? = nil,
        enabled: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Request.GetQuery.Enabled? = nil
    ) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.interests.get(
            accountId: self.accountId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Request.GetQuery(page: page, perPage: perPage, enabled: enabled)
        )
    }

    public func create(
        dimension: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Request.Create.Dimension,
        value: String,
        enabled: Bool? = nil
    ) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.interests.create(
            accountId: self.accountId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Request.Create(dimension: dimension, value: value, enabled: enabled)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Interests {
    public struct Backtests: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Interests {
    public var backtests: Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Interests.Backtests { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Interests.Backtests {
    public func create(
        asOf: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        backtestDays: Int64? = nil,
        candidateLimit: Int64? = nil,
        datasetIds: [String]? = nil,
        emergingMinCurrentCount: Int64? = nil,
        establishedMinAbsoluteDelta: Int64? = nil,
        establishedMinPriorCount: Int64? = nil,
        establishedMinRelativeDelta: Int64? = nil,
        windowDays: Int64? = nil
    ) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.interests.backtests.create(
            accountId: self.accountId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Backtests.Request.Create(
                asOf: asOf,
                backtestDays: backtestDays,
                candidateLimit: candidateLimit,
                datasetIds: datasetIds,
                emergingMinCurrentCount: emergingMinCurrentCount,
                establishedMinAbsoluteDelta: establishedMinAbsoluteDelta,
                establishedMinPriorCount: establishedMinPriorCount,
                establishedMinRelativeDelta: establishedMinRelativeDelta,
                windowDays: windowDays
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Interests {
    public struct Evaluations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Interests {
    public var evaluations: Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Interests.Evaluations { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Interests.Evaluations {
    public func create(
        asOf: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        candidateLimit: Int64? = nil,
        datasetIds: [String]? = nil,
        emergingMinCurrentCount: Int64? = nil,
        establishedMinAbsoluteDelta: Int64? = nil,
        establishedMinPriorCount: Int64? = nil,
        establishedMinRelativeDelta: Int64? = nil,
        windowDays: Int64? = nil
    ) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.interests.evaluations.create(
            accountId: self.accountId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Evaluations.Request.Create(
                asOf: asOf,
                candidateLimit: candidateLimit,
                datasetIds: datasetIds,
                emergingMinCurrentCount: emergingMinCurrentCount,
                establishedMinAbsoluteDelta: establishedMinAbsoluteDelta,
                establishedMinPriorCount: establishedMinPriorCount,
                establishedMinRelativeDelta: establishedMinRelativeDelta,
                windowDays: windowDays
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Interests {
    public struct Backtest: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let backtestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Interests {
    public func backtest(_ backtestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Interests.Backtest {
        .init(contract: contract, accountId: accountId, backtestId: backtestId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Interests.Backtest {
    public func get() async throws(Cloudflare.Failure) {
        try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.interests.backtests.get(accountId: self.accountId, backtestId: self.backtestId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Interests {
    public struct Evaluation: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let evaluationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Interests {
    public func evaluation(_ evaluationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Interests.Evaluation {
        .init(contract: contract, accountId: accountId, evaluationId: evaluationId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Interests.Evaluation {
    public func get() async throws(Cloudflare.Failure) {
        try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.interests.evaluations.get(accountId: self.accountId, evaluationId: self.evaluationId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence {
    public struct Matches: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence {
    public var matches: Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Matches { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Matches {
    public struct Aggregate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Matches {
    public var aggregate: Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate {
    public func get(
        aggregateBy: String,
        limit: Int64? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        triageState: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdQuery.TriageState? = nil,
        includeBackfill: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdQuery.IncludeBackfill? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Reply.GetAccountIdQuery {
        try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.matches.aggregate.get(
            accountId: self.accountId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdQuery(
                aggregateBy: aggregateBy,
                limit: limit,
                since: since,
                triageState: triageState,
                includeBackfill: includeBackfill
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence {
    public struct Profile: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence {
    public var profile: Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Profile { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Profile {
    public func get() async throws(Cloudflare.Failure) { try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.profile.get(accountId: self.accountId) }

    public func replace(_ request: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Profile.Request.ReplaceBody) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.profile.replace(accountId: self.accountId, request)
    }

    public func delete() async throws(Cloudflare.Failure) { try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.profile.delete(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence {
    public struct Quota: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence {
    public var quota: Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Quota { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Quota {
    public func create() async throws(Cloudflare.Failure) { try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.quota.create(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence {
    public struct Resolve: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence {
    public var resolve: Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Resolve { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Resolve {
    public func create(definition: Cloudflare.CloudforceOneEventsPirDefinition) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.resolve.create(
            accountId: self.accountId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Resolve.Request.Create(definition: definition)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence {
    public struct Topics: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence {
    public var topics: Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Topics { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Topics {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Topics.Reply.Get {
        try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.topics.get(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence {
    public struct Interest: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let interestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence {
    public func interest(_ interestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Interest {
        .init(contract: contract, accountId: accountId, interestId: interestId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.PriorityIntelligence.Interest {
    public func update(enabled: Bool? = nil, value: String? = nil) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.interests.update(
            accountId: self.accountId,
            interestId: self.interestId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests.Request.Update(enabled: enabled, value: value)
        )
    }

    public func delete() async throws(Cloudflare.Failure) {
        try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.interests.delete(accountId: self.accountId, interestId: self.interestId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2 {
    public struct Requests: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2 {
    public var requests: Cloudflare.Path.Account.CloudforceOne.V2.Requests { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Requests {
    public struct LegalResponse: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Requests {
    public var legalResponse: Cloudflare.Path.Account.CloudforceOne.V2.Requests.LegalResponse { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Requests.LegalResponse {
    public struct AccessCheck: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Requests.LegalResponse {
    public var accessCheck: Cloudflare.Path.Account.CloudforceOne.V2.Requests.LegalResponse.AccessCheck { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Requests.LegalResponse.AccessCheck {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.LegalResponse.AccessCheck.Reply.Get {
        try await self.contract.accounts.cloudforceOne.v2.requests.legalResponse.accessCheck.get(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2 {
    public struct Search: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2 {
    public var search: Cloudflare.Path.Account.CloudforceOne.V2.Search { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Search {
    public func create(
        query: String,
        entityTypes: [CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Request.Create.EntityTypes]? = nil,
        includeAnalyticsDatasets: Bool? = nil,
        limit: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Reply.Create {
        try await self.contract.accounts.cloudforceOne.v2.search.create(
            accountId: self.accountId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.Search.Request.Create(query: query, entityTypes: entityTypes, includeAnalyticsDatasets: includeAnalyticsDatasets, limit: limit)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2 {
    public struct ThreatSignals: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2 {
    public var threatSignals: Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals { .init(contract: contract, accountId: accountId) }
}
