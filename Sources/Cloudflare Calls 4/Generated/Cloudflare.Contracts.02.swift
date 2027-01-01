public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Calls_3
public import Cloudflare_Contracts_2
public import Cloudflare_Contracts_3
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct Datasets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public var datasets: Cloudflare.Path.Account.CloudforceOne.Events.Datasets { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Datasets {
    public struct Populate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Datasets {
    public var populate: Cloudflare.Path.Account.CloudforceOne.Events.Datasets.Populate { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Datasets.Populate {
    public func create() async throws(Cloudflare.Failure) -> CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate.Reply.Create {
        try await self.contract.accounts.cloudforceOne.events.datasets.populate.create(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Datasets {
    public struct Preferences: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Datasets {
    public var preferences: Cloudflare.Path.Account.CloudforceOne.Events.Datasets.Preferences { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Datasets.Preferences {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.GetDatasetPreferencesReadReply {
        try await self.contract.accounts.cloudforceOne.events.datasets.preferences.get(accountId: self.accountId)
    }

    public func replace(
        datasetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
        scope: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Request.Replace.Scope
    ) async throws(Cloudflare.Failure) -> Cloudflare.GetDatasetPreferencesReadReply {
        try await self.contract.accounts.cloudforceOne.events.datasets.preferences.replace(
            accountId: self.accountId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Request.Replace(datasetIds: datasetIds, scope: scope)
        )
    }

    public func delete(
        scope: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Request.DeleteQuery.Scope
    ) async throws(Cloudflare.Failure) -> Cloudflare.GetDatasetPreferencesReadReply {
        try await self.contract.accounts.cloudforceOne.events.datasets.preferences.delete(
            accountId: self.accountId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Request.DeleteQuery(scope: scope)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Datasets {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Datasets {
    public func callAsFunction(_ datasetId: String) -> Cloudflare.Path.Account.CloudforceOne.Events.Datasets.Item { .init(contract: contract, accountId: accountId, datasetId: datasetId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Datasets.Item {
    public struct Events: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Datasets.Item {
    public var events: Cloudflare.Path.Account.CloudforceOne.Events.Datasets.Item.Events { .init(contract: contract, accountId: accountId, datasetId: datasetId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Datasets.Item.Events {
    public func delete(eventIds: [String]) async throws(Cloudflare.Failure) -> Double {
        try await self.contract.accounts.cloudforceOne.events.datasets.events.delete(
            accountId: self.accountId,
            datasetId: self.datasetId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Events.Request.DeleteQuery(eventIds: eventIds)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Datasets.Item {
    public struct Event: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
        package let eventId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Datasets.Item {
    public func event(_ eventId: String) -> Cloudflare.Path.Account.CloudforceOne.Events.Datasets.Item.Event {
        .init(contract: contract, accountId: accountId, datasetId: datasetId, eventId: eventId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Datasets.Item.Event {
    public struct Raw: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
        package let eventId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Datasets.Item.Event {
    public var raw: Cloudflare.Path.Account.CloudforceOne.Events.Datasets.Item.Event.Raw { .init(contract: contract, accountId: accountId, datasetId: datasetId, eventId: eventId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Datasets.Item.Event.Raw {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.GetEventRawReadDSReply {
        try await self.contract.accounts.cloudforceOne.events.datasets.events.raw.get(accountId: self.accountId, datasetId: self.datasetId, eventId: self.eventId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct EventCategories: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public var eventCategories: Cloudflare.Path.Account.CloudforceOne.Events.EventCategories { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.EventCategories {
    public struct ById: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.EventCategories {
    public var byId: Cloudflare.Path.Account.CloudforceOne.Events.EventCategories.ById { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.EventCategories {
    public struct Category: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let categoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.EventCategories {
    public func category(_ categoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.CloudforceOne.Events.EventCategories.Category {
        .init(contract: contract, accountId: accountId, categoryId: categoryId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.EventCategories.Category {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.GetCategoryListReply {
        try await self.contract.accounts.cloudforceOne.events.eventCategories.byId.get(accountId: self.accountId, categoryId: self.categoryId)
    }

    public func update(
        killChain: Int64? = nil,
        mitreAttack: [String]? = nil,
        mitreCapec: [String]? = nil,
        name: String? = nil,
        shortname: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.GetCategoryListReply {
        try await self.contract.accounts.cloudforceOne.events.eventCategories.byId.update(
            accountId: self.accountId,
            categoryId: self.categoryId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories.ById.Request.Update(
                killChain: killChain,
                mitreAttack: mitreAttack,
                mitreCapec: mitreCapec,
                name: name,
                shortname: shortname
            )
        )
    }

    public func updateCategoryId(
        killChain: Int64? = nil,
        mitreAttack: [String]? = nil,
        mitreCapec: [String]? = nil,
        name: String? = nil,
        shortname: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.GetCategoryListReply {
        try await self.contract.accounts.cloudforceOne.events.eventCategories.byId.updateCategoryId(
            accountId: self.accountId,
            categoryId: self.categoryId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories.ById.Request.UpdateCategoryId(
                killChain: killChain,
                mitreAttack: mitreAttack,
                mitreCapec: mitreCapec,
                name: name,
                shortname: shortname
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DeleteLegacyCategoryDeleteReply {
        try await self.contract.accounts.cloudforceOne.events.eventCategories.byId.delete(accountId: self.accountId, categoryId: self.categoryId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct EventTag: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public var eventTag: Cloudflare.Path.Account.CloudforceOne.Events.EventTag { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.EventTag {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let eventId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.EventTag {
    public func callAsFunction(_ eventId: String) -> Cloudflare.Path.Account.CloudforceOne.Events.EventTag.Item { .init(contract: contract, accountId: accountId, eventId: eventId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.EventTag.Item {
    public func delete(tags: [String]) async throws(Cloudflare.Failure) -> Cloudflare.DeleteEventTagDeleteReply {
        try await self.contract.accounts.cloudforceOne.events.eventTag.delete(
            accountId: self.accountId,
            eventId: self.eventId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.EventTag.Request.Delete(tags: tags)
        )
    }

    public func create(tags: [String]) async throws(Cloudflare.Failure) -> Cloudflare.DeleteEventTagDeleteReply {
        try await self.contract.accounts.cloudforceOne.events.eventTag.create(
            accountId: self.accountId,
            eventId: self.eventId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.EventTag.Request.Create(tags: tags)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct Graph: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public var graph: Cloudflare.Path.Account.CloudforceOne.Events.Graph { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Graph {
    public func get(
        seeds: [String]? = nil,
        direction: String? = nil,
        hydration: String? = nil,
        limit: Int64? = nil,
        maxNodes: Int64? = nil,
        relationshipTypes: [String]? = nil,
        datasetIds: [String]? = nil,
        cursor: String? = nil,
        expand: [String]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts2.Accounts.CloudforceOne.Events.Graph.Reply.Get {
        try await self.contract.accounts.cloudforceOne.events.graph.get(
            accountId: self.accountId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Graph.Request.GetQuery(
                seeds: seeds,
                direction: direction,
                hydration: hydration,
                limit: limit,
                maxNodes: maxNodes,
                relationshipTypes: relationshipTypes,
                datasetIds: datasetIds,
                cursor: cursor,
                expand: expand
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct Graphql: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public var graphql: Cloudflare.Path.Account.CloudforceOne.Events.Graphql { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Graphql {
    public func create() async throws(Cloudflare.Failure) -> Cloudflare.PostEventGraphQLReply { try await self.contract.accounts.cloudforceOne.events.graphql.create(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct IndicatorTypes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public var indicatorTypes: Cloudflare.Path.Account.CloudforceOne.Events.IndicatorTypes { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.IndicatorTypes {
    public func get(datasetIds: [String]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.GetAttackerListReply {
        try await self.contract.accounts.cloudforceOne.events.indicatorTypes.get(
            accountId: self.accountId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.IndicatorTypes.Request.GetQuery(datasetIds: datasetIds)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct LegacyIndicatorTypes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public var legacyIndicatorTypes: Cloudflare.Path.Account.CloudforceOne.Events.LegacyIndicatorTypes { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.LegacyIndicatorTypes {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.GetAttackerListReply { try await self.contract.accounts.cloudforceOne.events.legacyIndicatorTypes.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct Indicators: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public var indicators: Cloudflare.Path.Account.CloudforceOne.Events.Indicators { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Indicators {
    public func get(
        datasetIds: [String]? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        search: [CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.Search]? = nil,
        name: String? = nil,
        indicatorType: String? = nil,
        relatedEvents: [String]? = nil,
        tags: [String]? = nil,
        tagSearch: [CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.TagSearch]? = nil,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        relatedEventsLimit: Int64? = nil,
        includeTags: Bool? = nil,
        includeTotalCount: Bool? = nil,
        format: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery.Format? = nil,
        cache: String? = nil,
        cursor: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Reply.Get {
        try await self.contract.accounts.cloudforceOne.events.indicators.get(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Request.GetQuery(
                datasetIds: datasetIds,
                page: page,
                pageSize: pageSize,
                search: search,
                name: name,
                indicatorType: indicatorType,
                relatedEvents: relatedEvents,
                tags: tags,
                tagSearch: tagSearch,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                relatedEventsLimit: relatedEventsLimit,
                includeTags: includeTags,
                includeTotalCount: includeTotalCount,
                format: format,
                cache: cache,
                cursor: cursor
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Indicators {
    public struct Aggregate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Indicators {
    public var aggregate: Cloudflare.Path.Account.CloudforceOne.Events.Indicators.Aggregate { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Indicators.Aggregate {
    public func get(
        aggregateBy: String,
        measure: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Request.GetQuery.Measure? = nil,
        tagUuid: String? = nil,
        datasetIds: [String]? = nil,
        createdAfter: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Request.GetQuery.CreatedAfter? = nil,
        createdBefore: CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Request.GetQuery.CreatedBefore? = nil,
        eventDateAfter: String? = nil,
        eventDateBefore: String? = nil,
        limit: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Reply.Get {
        try await self.contract.accounts.cloudforceOne.events.indicators.aggregate.get(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.Events.Indicators.Aggregate.Request.GetQuery(
                aggregateBy: aggregateBy,
                measure: measure,
                tagUuid: tagUuid,
                datasetIds: datasetIds,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                eventDateAfter: eventDateAfter,
                eventDateBefore: eventDateBefore,
                limit: limit
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct Queries: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public var queries: Cloudflare.Path.Account.CloudforceOne.Events.Queries { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Queries {
    public func list() async throws(Cloudflare.Failure) -> [Cloudflare.GetEventQueryListReply] { try await self.contract.accounts.cloudforceOne.events.queries.list(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Queries {
    public struct Create: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Queries {
    public var create: Cloudflare.Path.Account.CloudforceOne.Events.Queries.Create { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Queries.Create {
    public func create(
        name: String,
        queryJson: String,
        dryRun: Bool? = nil,
        alertEnabled: Bool? = nil,
        alertRollupEnabled: Bool? = nil,
        displayJson: String? = nil,
        ruleEnabled: Bool? = nil,
        ruleScope: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.GetEventQueryListReply {
        try await self.contract.accounts.cloudforceOne.events.queries.create.create(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Create.Request.CreateQuery(dryRun: dryRun),
            CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Create.Request.Create(
                name: name,
                queryJson: queryJson,
                alertEnabled: alertEnabled,
                alertRollupEnabled: alertRollupEnabled,
                displayJson: displayJson,
                ruleEnabled: ruleEnabled,
                ruleScope: ruleScope
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct Raw: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public var raw: Cloudflare.Path.Account.CloudforceOne.Events.Raw { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Raw {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
        package let eventId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Raw {
    public func callAsFunction(_ datasetId: String, _ eventId: String) -> Cloudflare.Path.Account.CloudforceOne.Events.Raw.Item {
        .init(contract: contract, accountId: accountId, datasetId: datasetId, eventId: eventId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Raw.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.GetEventRawReadDSReply {
        try await self.contract.accounts.cloudforceOne.events.raw.get(accountId: self.accountId, datasetId: self.datasetId, eventId: self.eventId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct Relate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public var relate: Cloudflare.Path.Account.CloudforceOne.Events.Relate { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Relate {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let eventId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Relate {
    public func callAsFunction(_ eventId: String) -> Cloudflare.Path.Account.CloudforceOne.Events.Relate.Item { .init(contract: contract, accountId: accountId, eventId: eventId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Relate.Item {
    public func delete(events: [String]) async throws(Cloudflare.Failure) -> Cloudflare.DeleteEventTagDeleteReply {
        try await self.contract.accounts.cloudforceOne.events.relate.delete(
            accountId: self.accountId,
            eventId: self.eventId,
            CloudflareContracts3.Accounts.CloudforceOne.Events.Relate.Request.Delete(events: events)
        )
    }

    public func create(events: [String]) async throws(Cloudflare.Failure) -> Cloudflare.DeleteEventTagDeleteReply {
        try await self.contract.accounts.cloudforceOne.events.relate.create(
            accountId: self.accountId,
            eventId: self.eventId,
            CloudflareContracts3.Accounts.CloudforceOne.Events.Relate.Request.Create(events: events)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct Relationships: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public var relationships: Cloudflare.Path.Account.CloudforceOne.Events.Relationships { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Relationships {
    public struct Create: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Relationships {
    public var create: Cloudflare.Path.Account.CloudforceOne.Events.Relationships.Create { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Relationships.Create {
    public func create(
        childIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
        datasetId: String,
        parentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        relationshipType: CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Request.Create.RelationshipType
    ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Reply.Create {
        try await self.contract.accounts.cloudforceOne.events.relationships.create.create(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Create.Request.Create(childIds: childIds, datasetId: datasetId, parentId: parentId, relationshipType: relationshipType)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct TagCategories: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public var tagCategories: Cloudflare.Path.Account.CloudforceOne.Events.TagCategories { .init(contract: contract, accountId: accountId) }
}
