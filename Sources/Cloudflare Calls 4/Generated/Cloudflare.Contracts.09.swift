public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Calls_3
public import Cloudflare_Contracts_3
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
public import Cloudflare_Types_8
public import Coder
public import HTTP
public import HTTP_Router_Interface
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Feed {
    public struct Raw: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Feed {
    public var raw: Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Feed.Raw { .init(contract: contract, accountId: accountId, feedId: feedId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Feed.Raw {
    public func get(format: String? = nil) async throws(Cloudflare.Failure) -> String {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.feeds.raw.get(
            accountId: self.accountId,
            feedId: self.feedId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Raw.Request.GetQuery(format: format)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Feed {
    public struct Skills: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Feed {
    public var skills: Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Feed.Skills { .init(contract: contract, accountId: accountId, feedId: feedId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Feed.Skills {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Get {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.feeds.skills.get(accountId: self.accountId, feedId: self.feedId)
    }

    public func replace(
        skillIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Replace {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.feeds.skills.replace(
            accountId: self.accountId,
            feedId: self.feedId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Request.Replace(skillIds: skillIds)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals {
    public struct Skill: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let skillId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals {
    public func skill(_ skillId: String) -> Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Skill { .init(contract: contract, accountId: accountId, skillId: skillId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Skill {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.RssSkillCreateReply {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.skills.get(accountId: self.accountId, skillId: self.skillId)
    }

    public func update(
        config: String? = nil,
        isActive: Bool? = nil,
        name: String? = nil,
        outputSchema: String? = nil,
        prompt: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RssSkillCreateReply {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.skills.update(
            accountId: self.accountId,
            skillId: self.skillId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Request.Update(config: config, isActive: isActive, name: name, outputSchema: outputSchema, prompt: prompt)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.RssSkillCreateReply {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.skills.delete(accountId: self.accountId, skillId: self.skillId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Skill {
    public struct TagCategories: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let skillId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Skill {
    public var tagCategories: Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Skill.TagCategories { .init(contract: contract, accountId: accountId, skillId: skillId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Skill.TagCategories {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.RssSkillTagCategoriesGetReply {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.skills.tagCategories.get(accountId: self.accountId, skillId: self.skillId)
    }

    public func replace(categoryUuids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) async throws(Cloudflare.Failure) -> Cloudflare.RssSkillTagCategoriesGetReply {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.skills.tagCategories.replace(
            accountId: self.accountId,
            skillId: self.skillId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.TagCategories.Request.Replace(categoryUuids: categoryUuids)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2 {
    public struct Collection: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let collectionId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2 {
    public func collection(_ collectionId: String) -> Cloudflare.Path.Account.CloudforceOne.V2.Collection { .init(contract: contract, accountId: accountId, collectionId: collectionId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Collection {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Get {
        try await self.contract.accounts.cloudforceOne.v2.collections.get(accountId: self.accountId, collectionId: self.collectionId)
    }

    public func update(
        metadata: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Update.Metadata? = nil,
        name: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Update {
        try await self.contract.accounts.cloudforceOne.v2.collections.update(
            accountId: self.accountId,
            collectionId: self.collectionId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Update(metadata: metadata, name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Delete {
        try await self.contract.accounts.cloudforceOne.v2.collections.delete(accountId: self.accountId, collectionId: self.collectionId)
    }

    public func search(
        cursor: String? = nil,
        filter: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Filter? = nil,
        limit: Int64? = nil,
        q: String? = nil,
        sort: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search.Sort? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.GetItemQueryReply {
        try await self.contract.accounts.cloudforceOne.v2.collections.search(
            accountId: self.accountId,
            collectionId: self.collectionId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.Search(cursor: cursor, filter: filter, limit: limit, q: q, sort: sort)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Collection {
    public struct Columns: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let collectionId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Collection {
    public var columns: Cloudflare.Path.Account.CloudforceOne.V2.Collection.Columns { .init(contract: contract, accountId: accountId, collectionId: collectionId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Collection.Columns {
    public func create(
        name: String,
        type: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Request.Create.TypeValue,
        default: JSON? = nil,
        required: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Reply.Create {
        try await self.contract.accounts.cloudforceOne.v2.collections.columns.create(
            accountId: self.accountId,
            collectionId: self.collectionId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Request.Create(name: name, type: type, default: `default`, required: required)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Collection {
    public struct Export: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let collectionId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Collection {
    public var export: Cloudflare.Path.Account.CloudforceOne.V2.Collection.Export { .init(contract: contract, accountId: accountId, collectionId: collectionId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Collection.Export {
    public func get(includeIds: Bool? = nil) async throws(Cloudflare.Failure) -> String {
        try await self.contract.accounts.cloudforceOne.v2.collections.export.get(
            accountId: self.accountId,
            collectionId: self.collectionId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Export.Request.GetQuery(includeIds: includeIds)
        )
    }

    public func getStream(includeIds: Bool? = nil) async throws(Cloudflare.Failure) -> HTTP.Stream<JSON, Cloudflare.Failure> {
        try await self.contract.accounts.cloudforceOne.v2.collections.export.getStream(
            accountId: self.accountId,
            collectionId: self.collectionId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Export.Request.GetQuery(includeIds: includeIds)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Collection {
    public struct Items: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let collectionId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Collection {
    public var items: Cloudflare.Path.Account.CloudforceOne.V2.Collection.Items { .init(contract: contract, accountId: accountId, collectionId: collectionId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Collection.Items {
    public func list(cursor: String? = nil, limit: Int64? = nil, q: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.GetItemQueryReply {
        try await self.contract.accounts.cloudforceOne.v2.collections.items.list(
            accountId: self.accountId,
            collectionId: self.collectionId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Request.ListQuery(cursor: cursor, limit: limit, q: q)
        )
    }

    public func create(
        _ request: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Request.CreateBody
    ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create {
        try await self.contract.accounts.cloudforceOne.v2.collections.items.create(accountId: self.accountId, collectionId: self.collectionId, request)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Collection {
    public struct Column: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let collectionId: String
        package let columnId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Collection {
    public func column(_ columnId: String) -> Cloudflare.Path.Account.CloudforceOne.V2.Collection.Column {
        .init(contract: contract, accountId: accountId, collectionId: collectionId, columnId: columnId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Collection.Column {
    public func update(
        name: String? = nil,
        position: Double? = nil,
        required: Bool? = nil,
        type: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Request.Update.TypeValue? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.DeleteColumnDeleteReply {
        try await self.contract.accounts.cloudforceOne.v2.collections.columns.update(
            accountId: self.accountId,
            collectionId: self.collectionId,
            columnId: self.columnId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Request.Update(name: name, position: position, required: required, type: type)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DeleteColumnDeleteReply {
        try await self.contract.accounts.cloudforceOne.v2.collections.columns.delete(accountId: self.accountId, collectionId: self.collectionId, columnId: self.columnId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Collection {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let collectionId: String
        package let itemId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Collection {
    public func item(_ itemId: String) -> Cloudflare.Path.Account.CloudforceOne.V2.Collection.Item { .init(contract: contract, accountId: accountId, collectionId: collectionId, itemId: itemId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Collection.Item {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.GetItemGetReply {
        try await self.contract.accounts.cloudforceOne.v2.collections.items.get(accountId: self.accountId, collectionId: self.collectionId, itemId: self.itemId)
    }

    public func update(data: JSON) async throws(Cloudflare.Failure) -> Cloudflare.GetItemGetReply {
        try await self.contract.accounts.cloudforceOne.v2.collections.items.update(
            accountId: self.accountId,
            collectionId: self.collectionId,
            itemId: self.itemId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Request.Update(data: data)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Delete {
        try await self.contract.accounts.cloudforceOne.v2.collections.items.delete(accountId: self.accountId, collectionId: self.collectionId, itemId: self.itemId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2 {
    public struct Priority: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let priorityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2 {
    public func priority(_ priorityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.CloudforceOne.V2.Priority {
        .init(contract: contract, accountId: accountId, priorityId: priorityId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Priority {
    public func get() async throws(Cloudflare.Failure) { try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.get(accountId: self.accountId, priorityId: self.priorityId) }

    public func replace(
        basedOn: Cloudflare.BasedOn? = nil,
        confirmQuery: Bool? = nil,
        datasetScope: Cloudflare.DatasetScope? = nil,
        definition: Cloudflare.CloudforceOneEventsPirDefinition? = nil,
        digestIntervalHours: Int64? = nil,
        intent: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace.Intent? = nil,
        labels: [String]? = nil,
        model: String? = nil,
        notificationMode: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace.NotificationMode? = nil,
        priority: Int64? = nil,
        query: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace.Query? = nil,
        querySource: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace.QuerySource? = nil,
        requirement: String? = nil,
        revision: Int64? = nil,
        status: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace.Status? = nil,
        title: String? = nil,
        tlp: String? = nil
    ) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.replace(
            accountId: self.accountId,
            priorityId: self.priorityId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace(
                basedOn: basedOn,
                confirmQuery: confirmQuery,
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
                revision: revision,
                status: status,
                title: title,
                tlp: tlp
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) { try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.delete(accountId: self.accountId, priorityId: self.priorityId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Priority {
    public struct Matches: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let priorityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Priority {
    public var matches: Cloudflare.Path.Account.CloudforceOne.V2.Priority.Matches { .init(contract: contract, accountId: accountId, priorityId: priorityId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Priority.Matches {
    public func get(
        cursor: String? = nil,
        perPage: Int64? = nil,
        triageState: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Request.GetQuery.TriageState? = nil
    ) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.matches.get(
            accountId: self.accountId,
            priorityId: self.priorityId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Request.GetQuery(cursor: cursor, perPage: perPage, triageState: triageState)
        )
    }

    public func update(
        matches: [CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Request.Update.Matches],
        triageState: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Request.Update.TriageState
    ) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.matches.update(
            accountId: self.accountId,
            priorityId: self.priorityId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Request.Update(matches: matches, triageState: triageState)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Priority.Matches {
    public struct Aggregate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let priorityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Priority.Matches {
    public var aggregate: Cloudflare.Path.Account.CloudforceOne.V2.Priority.Matches.Aggregate { .init(contract: contract, accountId: accountId, priorityId: priorityId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Priority.Matches.Aggregate {
    public func get(
        aggregateBy: String,
        limit: Int64? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        triageState: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdPriorityIdQuery.TriageState? = nil,
        includeBackfill: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdPriorityIdQuery.IncludeBackfill? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Reply.GetAccountIdPriorityId {
        try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.matches.aggregate.get(
            accountId: self.accountId,
            priorityId: self.priorityId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate.Request.GetAccountIdPriorityIdQuery(
                aggregateBy: aggregateBy,
                limit: limit,
                since: since,
                triageState: triageState,
                includeBackfill: includeBackfill
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Priority.Matches {
    public struct Series: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let priorityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Priority.Matches {
    public var series: Cloudflare.Path.Account.CloudforceOne.V2.Priority.Matches.Series { .init(contract: contract, accountId: accountId, priorityId: priorityId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Priority.Matches.Series {
    public func list(
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        triageState: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.Request.ListQuery.TriageState? = nil,
        includeBackfill: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.Request.ListQuery.IncludeBackfill? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.Reply.List {
        try await self.contract.accounts.cloudforceOne.v2.priorityIntelligence.matches.series.list(
            accountId: self.accountId,
            priorityId: self.priorityId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series.Request.ListQuery(since: since, until: until, triageState: triageState, includeBackfill: includeBackfill)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2 {
    public struct ProjectType: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectType: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2 {
    public func projectType(_ projectType: String) -> Cloudflare.Path.Account.CloudforceOne.V2.ProjectType { .init(contract: contract, accountId: accountId, projectType: projectType) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ProjectType {
    public func list(
        page: Int64? = nil,
        pageSize: Int64? = nil,
        status: String? = nil,
        search: String? = nil,
        createdBy: String? = nil,
        assignee: String? = nil,
        requestType: String? = nil,
        priority: String? = nil,
        tlp: String? = nil,
        id: String? = nil,
        readableId: String? = nil,
        summary: String? = nil,
        accountId: String? = nil,
        metadata: String? = nil,
        orderBy: String? = nil,
        order: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Reply.List {
        try await self.contract.accounts.cloudforceOne.v2.requests.list(
            accountId: self.accountId,
            projectType: self.projectType,
            CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Request.ListQuery(
                page: page,
                pageSize: pageSize,
                status: status,
                search: search,
                createdBy: createdBy,
                assignee: assignee,
                requestType: requestType,
                priority: priority,
                tlp: tlp,
                id: id,
                readableId: readableId,
                summary: summary,
                accountId: accountId,
                metadata: metadata,
                orderBy: orderBy,
                order: order
            )
        )
    }

    public func update(
        description: String? = nil,
        eventId: String? = nil,
        metadata: JSON? = nil,
        priority: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Request.Update.Priority? = nil,
        requestType: String? = nil,
        subtypeId: String? = nil,
        title: String? = nil,
        tlp: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PostRequestCreateReply {
        try await self.contract.accounts.cloudforceOne.v2.requests.update(
            accountId: self.accountId,
            projectType: self.projectType,
            CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Request.Update(
                description: description,
                eventId: eventId,
                metadata: metadata,
                priority: priority,
                requestType: requestType,
                subtypeId: subtypeId,
                title: title,
                tlp: tlp
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ProjectType {
    public struct Constants: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectType: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ProjectType {
    public var constants: Cloudflare.Path.Account.CloudforceOne.V2.ProjectType.Constants { .init(contract: contract, accountId: accountId, projectType: projectType) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ProjectType.Constants {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Constants.Reply.Get {
        try await self.contract.accounts.cloudforceOne.v2.requests.constants.get(accountId: self.accountId, projectType: self.projectType)
    }
}
