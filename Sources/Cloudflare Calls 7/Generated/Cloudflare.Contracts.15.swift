public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Contracts_9
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_14
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import Cloudflare_Types_7

extension Cloudflare.Path.Account.Workers.Observability.Issues {
    public struct Groups: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Issues {
    public var groups: Cloudflare.Path.Account.Workers.Observability.Issues.Groups { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Observability.Issues.Groups {
    public func create(issueIds: [String], title: String) async throws(Cloudflare.Failure) -> Cloudflare.IssuesGroupsCreateReply {
        try await self.contract.accounts.workers.observability.issues.groups.create(
            accountId: self.accountId,
            CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Request.Create(issueIds: issueIds, title: title)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Issues {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Issues {
    public var summary: Cloudflare.Path.Account.Workers.Observability.Issues.Summary { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Observability.Issues.Summary {
    public func get(service: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Issues.Summary.Reply.Get {
        try await self.contract.accounts.workers.observability.issues.summary.get(
            accountId: self.accountId,
            CloudflareContracts9.Accounts.Workers.Observability.Issues.Summary.Request.GetQuery(service: service)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Issues {
    public struct Automation: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let automationId: String
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Issues {
    public func automation(_ automationId: String) -> Cloudflare.Path.Account.Workers.Observability.Issues.Automation { .init(contract: contract, accountId: accountId, automationId: automationId) }
}

extension Cloudflare.Path.Account.Workers.Observability.Issues.Automation {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IssuesAutomationsCreateReply {
        try await self.contract.accounts.workers.observability.issues.automations.get(accountId: self.accountId, automationId: self.automationId)
    }

    public func replace(
        policyId: String,
        afterInactivitySeconds: Int64? = nil,
        afterOccurrences: Int64? = nil,
        enabled: Bool? = nil,
        name: String? = nil,
        service: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.IssuesAutomationsCreateReply {
        try await self.contract.accounts.workers.observability.issues.automations.replace(
            accountId: self.accountId,
            automationId: self.automationId,
            CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Request.Replace(
                policyId: policyId,
                afterInactivitySeconds: afterInactivitySeconds,
                afterOccurrences: afterOccurrences,
                enabled: enabled,
                name: name,
                service: service
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.IssuesAutomationsCreateReply {
        try await self.contract.accounts.workers.observability.issues.automations.delete(accountId: self.accountId, automationId: self.automationId)
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Issues {
    public struct Group: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let groupId: String
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Issues {
    public func group(_ groupId: String) -> Cloudflare.Path.Account.Workers.Observability.Issues.Group { .init(contract: contract, accountId: accountId, groupId: groupId) }
}

extension Cloudflare.Path.Account.Workers.Observability.Issues.Group {
    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Reply.Delete {
        try await self.contract.accounts.workers.observability.issues.groups.delete(accountId: self.accountId, groupId: self.groupId)
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Issues.Group {
    public struct Members: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let groupId: String
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Issues.Group {
    public var members: Cloudflare.Path.Account.Workers.Observability.Issues.Group.Members { .init(contract: contract, accountId: accountId, groupId: groupId) }
}

extension Cloudflare.Path.Account.Workers.Observability.Issues.Group.Members {
    public func create(issueIds: [String]) async throws(Cloudflare.Failure) -> Cloudflare.IssuesGroupsCreateReply {
        try await self.contract.accounts.workers.observability.issues.groups.members.create(
            accountId: self.accountId,
            groupId: self.groupId,
            CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Request.Create(issueIds: issueIds)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Issues.Group {
    public struct Issue: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let groupId: String
        package let issueId: String
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Issues.Group {
    public func issue(_ issueId: String) -> Cloudflare.Path.Account.Workers.Observability.Issues.Group.Issue { .init(contract: contract, accountId: accountId, groupId: groupId, issueId: issueId) }
}

extension Cloudflare.Path.Account.Workers.Observability.Issues.Group.Issue {
    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Issues.Groups.Members.Reply.Delete {
        try await self.contract.accounts.workers.observability.issues.groups.members.delete(accountId: self.accountId, groupId: self.groupId, issueId: self.issueId)
    }
}

extension Cloudflare.Path.Account.Workers.Observability {
    public struct Metricsexport: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers.Observability {
    public var metricsexport: Cloudflare.Path.Account.Workers.Observability.Metricsexport { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Observability.Metricsexport {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Reply.List {
        try await self.contract.accounts.workers.observability.metricsexport.list(accountId: self.accountId)
    }

    public func create(
        requester: CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Request.Create.Requester,
        resources: [CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Request.Create.Resources]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Reply.Create {
        try await self.contract.accounts.workers.observability.metricsexport.create(
            accountId: self.accountId,
            CloudflareContracts9.Accounts.Workers.Observability.Metricsexport.Request.Create(requester: requester, resources: resources)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Observability {
    public struct Queries: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers.Observability {
    public var queries: Cloudflare.Path.Account.Workers.Observability.Queries { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Observability.Queries {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts9.Accounts.Workers.Observability.Queries.Request.ListQuery.Order? = nil,
        orderBy: CloudflareContracts9.Accounts.Workers.Observability.Queries.Request.ListQuery.OrderBy? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Queries.Reply.List {
        try await self.contract.accounts.workers.observability.queries.list(
            accountId: self.accountId,
            CloudflareContracts9.Accounts.Workers.Observability.Queries.Request.ListQuery(page: page, perPage: perPage, order: order, orderBy: orderBy)
        )
    }

    public func create(name: String, parameters: Cloudflare.Parameters, description: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.QueriesPostReply {
        try await self.contract.accounts.workers.observability.queries.create(
            accountId: self.accountId,
            CloudflareContracts9.Accounts.Workers.Observability.Queries.Request.Create(name: name, parameters: parameters, description: description)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Observability {
    public struct Shared: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers.Observability {
    public var shared: Cloudflare.Path.Account.Workers.Observability.Shared { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Observability.Shared {
    public struct Query: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Shared {
    public var query: Cloudflare.Path.Account.Workers.Observability.Shared.Query { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Observability.Shared.Query {
    public func create(
        queryId: String,
        timeframe: Cloudflare.Timeframe,
        chart: Bool? = nil,
        chartType: CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.Create.ChartType? = nil,
        compare: Bool? = nil,
        distributionScale: CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.Create.DistributionScale? = nil,
        dry: Bool? = nil,
        granularity: Int64? = nil,
        ignoreSeries: Bool? = nil,
        limit: Int64? = nil,
        offset: String? = nil,
        offsetBy: Double? = nil,
        offsetDirection: String? = nil,
        parameters: Cloudflare.Parameters4? = nil,
        view: CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.Create.View? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Reply.Create {
        try await self.contract.accounts.workers.observability.shared.query.create(
            accountId: self.accountId,
            CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.Create(
                queryId: queryId,
                timeframe: timeframe,
                chart: chart,
                chartType: chartType,
                compare: compare,
                distributionScale: distributionScale,
                dry: dry,
                granularity: granularity,
                ignoreSeries: ignoreSeries,
                limit: limit,
                offset: offset,
                offsetBy: offsetBy,
                offsetDirection: offsetDirection,
                parameters: parameters,
                view: view
            )
        )
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Shared.Query {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Shared.Query {
    public func callAsFunction(_ id: String) -> Cloudflare.Path.Account.Workers.Observability.Shared.Query.Item { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.Workers.Observability.Shared.Query.Item {
    public func get(view: CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.GetQuery.View? = nil) async throws(Cloudflare.Failure) -> Cloudflare.SharedQueryGetReply {
        try await self.contract.accounts.workers.observability.shared.query.get(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts9.Accounts.Workers.Observability.Shared.Query.Request.GetQuery(view: view)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Observability {
    public struct Telemetry: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers.Observability {
    public var telemetry: Cloudflare.Path.Account.Workers.Observability.Telemetry { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Observability.Telemetry {
    public struct Keys: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Telemetry {
    public var keys: Cloudflare.Path.Account.Workers.Observability.Telemetry.Keys { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Observability.Telemetry.Keys {
    public func create(
        datasets: [String]? = nil,
        filters: [CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Request.Create.Filters]? = nil,
        from: Int64? = nil,
        keyNeedle: Cloudflare.Needle? = nil,
        limit: Int64? = nil,
        needle: Cloudflare.Needle? = nil,
        to: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Reply.Create {
        try await self.contract.accounts.workers.observability.telemetry.keys.create(
            accountId: self.accountId,
            CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Keys.Request.Create(
                datasets: datasets,
                filters: filters,
                from: from,
                keyNeedle: keyNeedle,
                limit: limit,
                needle: needle,
                to: to
            )
        )
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Telemetry {
    public struct LiveTail: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Telemetry {
    public var liveTail: Cloudflare.Path.Account.Workers.Observability.Telemetry.LiveTail { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Observability.Telemetry.LiveTail {
    public func create(
        filterCombination: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create.FilterCombination? = nil,
        filters: [CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create.Filters]? = nil,
        scriptId: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Reply.Create {
        try await self.contract.accounts.workers.observability.telemetry.liveTail.create(
            accountId: self.accountId,
            CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Request.Create(filterCombination: filterCombination, filters: filters, scriptId: scriptId)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Telemetry.LiveTail {
    public struct Heartbeat: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Telemetry.LiveTail {
    public var heartbeat: Cloudflare.Path.Account.Workers.Observability.Telemetry.LiveTail.Heartbeat { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Observability.Telemetry.LiveTail.Heartbeat {
    public func create(scriptId: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Heartbeat.Reply.Create {
        try await self.contract.accounts.workers.observability.telemetry.liveTail.heartbeat.create(
            accountId: self.accountId,
            CloudflareContracts9.Accounts.Workers.Observability.Telemetry.LiveTail.Heartbeat.Request.Create(scriptId: scriptId)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Telemetry {
    public struct Query: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Telemetry {
    public var query: Cloudflare.Path.Account.Workers.Observability.Telemetry.Query { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Observability.Telemetry.Query {
    public func create(
        queryId: String,
        timeframe: Cloudflare.Timeframe,
        chart: Bool? = nil,
        chartType: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Query.Request.Create.ChartType? = nil,
        compare: Bool? = nil,
        distributionScale: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Query.Request.Create.DistributionScale? = nil,
        dry: Bool? = nil,
        granularity: Int64? = nil,
        ignoreSeries: Bool? = nil,
        limit: Int64? = nil,
        offset: String? = nil,
        offsetBy: Double? = nil,
        offsetDirection: String? = nil,
        parameters: Cloudflare.Parameters4? = nil,
        view: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Query.Request.Create.View? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SharedQueryGetReply {
        try await self.contract.accounts.workers.observability.telemetry.query.create(
            accountId: self.accountId,
            CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Query.Request.Create(
                queryId: queryId,
                timeframe: timeframe,
                chart: chart,
                chartType: chartType,
                compare: compare,
                distributionScale: distributionScale,
                dry: dry,
                granularity: granularity,
                ignoreSeries: ignoreSeries,
                limit: limit,
                offset: offset,
                offsetBy: offsetBy,
                offsetDirection: offsetDirection,
                parameters: parameters,
                view: view
            )
        )
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Telemetry {
    public struct Values: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Telemetry {
    public var values: Cloudflare.Path.Account.Workers.Observability.Telemetry.Values { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Observability.Telemetry.Values {
    public func create(
        datasets: [String],
        key: String,
        timeframe: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.Timeframe,
        type: CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.TypeValue,
        filters: [CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create.Filters]? = nil,
        limit: Int64? = nil,
        needle: Cloudflare.Needle? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Reply.Create {
        try await self.contract.accounts.workers.observability.telemetry.values.create(
            accountId: self.accountId,
            CloudflareContracts9.Accounts.Workers.Observability.Telemetry.Values.Request.Create(
                datasets: datasets,
                key: key,
                timeframe: timeframe,
                type: type,
                filters: filters,
                limit: limit,
                needle: needle
            )
        )
    }
}

extension Cloudflare.Path.Account.Workers.Observability {
    public struct Usage: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers.Observability {
    public var usage: Cloudflare.Path.Account.Workers.Observability.Usage { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Observability.Usage {
    public func get(
        from: String,
        to: String,
        tz: String? = nil,
        includeZoneNames: CloudflareContracts9.Accounts.Workers.Observability.Usage.Request.GetQuery.IncludeZoneNames? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Usage.Reply.Get {
        try await self.contract.accounts.workers.observability.usage.get(
            accountId: self.accountId,
            CloudflareContracts9.Accounts.Workers.Observability.Usage.Request.GetQuery(from: from, to: to, tz: tz, includeZoneNames: includeZoneNames)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Observability {
    public struct Issue: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let issueId: String
    }
}

extension Cloudflare.Path.Account.Workers.Observability {
    public func issue(_ issueId: String) -> Cloudflare.Path.Account.Workers.Observability.Issue { .init(contract: contract, accountId: accountId, issueId: issueId) }
}

extension Cloudflare.Path.Account.Workers.Observability.Issue {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.Get {
        try await self.contract.accounts.workers.observability.issues.get(accountId: self.accountId, issueId: self.issueId)
    }

    public func update(
        status: CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.Update.Status? = nil,
        title: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.IssuesGroupsCreateReply {
        try await self.contract.accounts.workers.observability.issues.update(
            accountId: self.accountId,
            issueId: self.issueId,
            CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.Update(status: status, title: title)
        )
    }

    public func notificationRuns(policyId: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.NotificationRuns {
        try await self.contract.accounts.workers.observability.issues.notificationRuns(
            accountId: self.accountId,
            issueId: self.issueId,
            CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.NotificationRuns(policyId: policyId)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Issue {
    public struct Occurrences: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let issueId: String
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Issue {
    public var occurrences: Cloudflare.Path.Account.Workers.Observability.Issue.Occurrences { .init(contract: contract, accountId: accountId, issueId: issueId) }
}

extension Cloudflare.Path.Account.Workers.Observability.Issue.Occurrences {
    public func list(cursor: String? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Issues.Occurrences.Reply.List {
        try await self.contract.accounts.workers.observability.issues.occurrences.list(
            accountId: self.accountId,
            issueId: self.issueId,
            CloudflareContracts9.Accounts.Workers.Observability.Issues.Occurrences.Request.ListQuery(cursor: cursor, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Observability {
    public struct Query: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let queryId: String
    }
}

extension Cloudflare.Path.Account.Workers.Observability {
    public func query(_ queryId: String) -> Cloudflare.Path.Account.Workers.Observability.Query { .init(contract: contract, accountId: accountId, queryId: queryId) }
}

extension Cloudflare.Path.Account.Workers.Observability.Query {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.QueriesPostReply {
        try await self.contract.accounts.workers.observability.queries.get(accountId: self.accountId, queryId: self.queryId)
    }

    public func update(name: String, parameters: Cloudflare.Parameters, description: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.QueriesPostReply {
        try await self.contract.accounts.workers.observability.queries.update(
            accountId: self.accountId,
            queryId: self.queryId,
            CloudflareContracts9.Accounts.Workers.Observability.Queries.Request.Update(name: name, parameters: parameters, description: description)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.QueriesPostReply {
        try await self.contract.accounts.workers.observability.queries.delete(accountId: self.accountId, queryId: self.queryId)
    }
}
