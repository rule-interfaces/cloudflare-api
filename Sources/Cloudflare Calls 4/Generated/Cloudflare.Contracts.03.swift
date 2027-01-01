public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Calls_3
import Cloudflare_Contracts_2
public import Cloudflare_Contracts_3
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct Tags: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public var tags: Cloudflare.Path.Account.CloudforceOne.Events.Tags { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Tags {
    public func list(
        page: Int64? = nil,
        pageSize: Int64? = nil,
        search: String? = nil,
        categoryUuid: String? = nil,
        filters: [CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Request.ListQuery.Filters]? = nil,
        cache: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.GetTagListReply {
        try await self.contract.accounts.cloudforceOne.events.tags.list(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Request.ListQuery(page: page, pageSize: pageSize, search: search, categoryUuid: categoryUuid, filters: filters, cache: cache)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Tags {
    public struct Categories: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Tags {
    public var categories: Cloudflare.Path.Account.CloudforceOne.Events.Tags.Categories { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Tags.Categories {
    public func get(search: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Reply.GetAccountIdQuery {
        try await self.contract.accounts.cloudforceOne.events.tags.categories.get(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Request.GetAccountIdQuery(search: search)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Tags.Categories {
    public struct Actors: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Tags.Categories {
    public var actors: Cloudflare.Path.Account.CloudforceOne.Events.Tags.Categories.Actors { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Tags.Categories.Actors {
    public func list(
        page: Int64? = nil,
        pageSize: Int64? = nil,
        value: String? = nil,
        filters: [CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors.Request.ListQuery.Filters]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.GetTagListReply {
        try await self.contract.accounts.cloudforceOne.events.tags.categories.actors.list(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Actors.Request.ListQuery(page: page, pageSize: pageSize, value: value, filters: filters)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Tags.Categories {
    public struct Create: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Tags.Categories {
    public var create: Cloudflare.Path.Account.CloudforceOne.Events.Tags.Categories.Create { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Tags.Categories.Create {
    public func create(
        name: String,
        description: String? = nil,
        schema: [Cloudflare.CloudforceOneEventsFieldDefinition]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.GetTagCategoryDetailReply {
        try await self.contract.accounts.cloudforceOne.events.tags.categories.create.create(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Create.Request.Create(name: name, description: description, schema: schema)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Tags {
    public struct Create: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Tags {
    public var create: Cloudflare.Path.Account.CloudforceOne.Events.Tags.Create { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Tags.Create {
    public func create(
        value: String,
        activeDuration: Cloudflare.ActiveDuration? = nil,
        actorCategory: Cloudflare.ActiveDuration? = nil,
        aliasGroupNames: [String]? = nil,
        aliasGroupNamesInternal: [String]? = nil,
        aliases: [Cloudflare.Aliases]? = nil,
        attributionOrganization: Cloudflare.ActiveDuration? = nil,
        categoryUuid: String? = nil,
        confidence: Int64? = nil,
        dateOfDiscovery: String? = nil,
        description: String? = nil,
        externalReferenceLinks: [String]? = nil,
        externalReferences: [Cloudflare.ExternalReferences]? = nil,
        internalAliases: [Cloudflare.Aliases]? = nil,
        internalDescription: String? = nil,
        lastSeen: String? = nil,
        motive: Cloudflare.ActiveDuration? = nil,
        opsecLevel: Cloudflare.ActiveDuration? = nil,
        originCountryIso: Cloudflare.ActiveDuration? = nil,
        priority: Cloudflare.Priority? = nil,
        properties: JSON? = nil,
        sophisticationLevel: Cloudflare.ActiveDuration? = nil,
        tlp: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.Tags3 {
        try await self.contract.accounts.cloudforceOne.events.tags.create.create(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Create.Request.Create(
                value: value,
                activeDuration: activeDuration,
                actorCategory: actorCategory,
                aliasGroupNames: aliasGroupNames,
                aliasGroupNamesInternal: aliasGroupNamesInternal,
                aliases: aliases,
                attributionOrganization: attributionOrganization,
                categoryUuid: categoryUuid,
                confidence: confidence,
                dateOfDiscovery: dateOfDiscovery,
                description: description,
                externalReferenceLinks: externalReferenceLinks,
                externalReferences: externalReferences,
                internalAliases: internalAliases,
                internalDescription: internalDescription,
                lastSeen: lastSeen,
                motive: motive,
                opsecLevel: opsecLevel,
                originCountryIso: originCountryIso,
                priority: priority,
                properties: properties,
                sophisticationLevel: sophisticationLevel,
                tlp: tlp
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Tags {
    public struct Category: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let categoryUuid: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Tags {
    public func category(_ categoryUuid: String) -> Cloudflare.Path.Account.CloudforceOne.Events.Tags.Category { .init(contract: contract, accountId: accountId, categoryUuid: categoryUuid) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Tags.Category {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.GetTagCategoryDetailReply {
        try await self.contract.accounts.cloudforceOne.events.tags.categories.get(accountId: self.accountId, categoryUuid: self.categoryUuid)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(
        description: String? = nil,
        name: String? = nil,
        schema: [Cloudflare.CloudforceOneEventsFieldDefinition]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.GetTagCategoryDetailReply {
        try await self.contract.accounts.cloudforceOne.events.tags.categories.update(
            accountId: self.accountId,
            categoryUuid: self.categoryUuid,
            CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Categories.Request.Update(description: description, name: name, schema: schema)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DeleteLegacyCategoryDeleteReply {
        try await self.contract.accounts.cloudforceOne.events.tags.categories.delete(accountId: self.accountId, categoryUuid: self.categoryUuid)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct TargetIndustries: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public var targetIndustries: Cloudflare.Path.Account.CloudforceOne.Events.TargetIndustries { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.TargetIndustries {
    public func get(datasetIds: [String]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.GetAttackerListReply {
        try await self.contract.accounts.cloudforceOne.events.targetIndustries.get(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.Events.TargetIndustries.Request.GetQuery(datasetIds: datasetIds)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.TargetIndustries {
    public struct Catalog: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.TargetIndustries {
    public var catalog: Cloudflare.Path.Account.CloudforceOne.Events.TargetIndustries.Catalog { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.TargetIndustries.Catalog {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.GetAttackerListReply {
        try await self.contract.accounts.cloudforceOne.events.targetIndustries.catalog.get(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct Update: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public var update: Cloudflare.Path.Account.CloudforceOne.Events.Update { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Update {
    public struct Bulk: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Update {
    public var bulk: Cloudflare.Path.Account.CloudforceOne.Events.Update.Bulk { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Update.Bulk {
    public func update(
        datasetId: String,
        eventIds: [String],
        updates: CloudflareContracts3.Accounts.CloudforceOne.Events.Update.Bulk.Request.Update.Updates
    ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.Events.Update.Bulk.Reply.Update {
        try await self.contract.accounts.cloudforceOne.events.update.bulk.update(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.Events.Update.Bulk.Request.Update(datasetId: datasetId, eventIds: eventIds, updates: updates)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct Category: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let categoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public func category(_ categoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.CloudforceOne.Events.Category {
        .init(contract: contract, accountId: accountId, categoryId: categoryId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Category {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.GetCategoryListReply {
        try await self.contract.accounts.cloudforceOne.events.categories.get(accountId: self.accountId, categoryId: self.categoryId)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(
        killChain: Int64? = nil,
        mitreAttack: [String]? = nil,
        mitreCapec: [String]? = nil,
        name: String? = nil,
        shortname: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.GetCategoryListReply {
        try await self.contract.accounts.cloudforceOne.events.categories.update(
            accountId: self.accountId,
            categoryId: self.categoryId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Request.Update(killChain: killChain, mitreAttack: mitreAttack, mitreCapec: mitreCapec, name: name, shortname: shortname)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func updateCategoryId(
        killChain: Int64? = nil,
        mitreAttack: [String]? = nil,
        mitreCapec: [String]? = nil,
        name: String? = nil,
        shortname: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.GetCategoryListReply {
        try await self.contract.accounts.cloudforceOne.events.categories.updateCategoryId(
            accountId: self.accountId,
            categoryId: self.categoryId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Request.UpdateCategoryId(
                killChain: killChain,
                mitreAttack: mitreAttack,
                mitreCapec: mitreCapec,
                name: name,
                shortname: shortname
            )
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DeleteLegacyCategoryDeleteReply {
        try await self.contract.accounts.cloudforceOne.events.categories.delete(accountId: self.accountId, categoryId: self.categoryId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct Query: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let queryId: Int64
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public func query(_ queryId: Int64) -> Cloudflare.Path.Account.CloudforceOne.Events.Query { .init(contract: contract, accountId: accountId, queryId: queryId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Query {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.GetEventQueryListReply {
        try await self.contract.accounts.cloudforceOne.events.queries.get(accountId: self.accountId, queryId: self.queryId)
    }

    public func update(
        dryRun: Bool? = nil,
        alertEnabled: Bool? = nil,
        alertRollupEnabled: Bool? = nil,
        displayJson: String? = nil,
        name: String? = nil,
        queryJson: String? = nil,
        ruleEnabled: Bool? = nil,
        ruleScope: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.GetEventQueryListReply {
        try await self.contract.accounts.cloudforceOne.events.queries.update(
            accountId: self.accountId,
            queryId: self.queryId,
            CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Request.UpdateQuery(dryRun: dryRun),
            CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Request.Update(
                alertEnabled: alertEnabled,
                alertRollupEnabled: alertRollupEnabled,
                displayJson: displayJson,
                name: name,
                queryJson: queryJson,
                ruleEnabled: ruleEnabled,
                ruleScope: ruleScope
            )
        )
    }

    public func updateQueryId(
        dryRun: Bool? = nil,
        alertEnabled: Bool? = nil,
        alertRollupEnabled: Bool? = nil,
        displayJson: String? = nil,
        name: String? = nil,
        queryJson: String? = nil,
        ruleEnabled: Bool? = nil,
        ruleScope: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.GetEventQueryListReply {
        try await self.contract.accounts.cloudforceOne.events.queries.updateQueryId(
            accountId: self.accountId,
            queryId: self.queryId,
            CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Request.UpdateQueryIdQuery(dryRun: dryRun),
            CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Request.UpdateQueryId(
                alertEnabled: alertEnabled,
                alertRollupEnabled: alertRollupEnabled,
                displayJson: displayJson,
                name: name,
                queryJson: queryJson,
                ruleEnabled: ruleEnabled,
                ruleScope: ruleScope
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) { try await self.contract.accounts.cloudforceOne.events.queries.delete(accountId: self.accountId, queryId: self.queryId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct CategoryUuid: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let categoryUuid: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public func categoryUuid(_ categoryUuid: String) -> Cloudflare.Path.Account.CloudforceOne.Events.CategoryUuid { .init(contract: contract, accountId: accountId, categoryUuid: categoryUuid) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.CategoryUuid {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.GetTagCategoryDetailReply {
        try await self.contract.accounts.cloudforceOne.events.tagCategories.get(accountId: self.accountId, categoryUuid: self.categoryUuid)
    }

    public func update(
        description: String? = nil,
        name: String? = nil,
        schema: [Cloudflare.CloudforceOneEventsFieldDefinition]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.GetTagCategoryDetailReply {
        try await self.contract.accounts.cloudforceOne.events.tagCategories.update(
            accountId: self.accountId,
            categoryUuid: self.categoryUuid,
            CloudflareContracts3.Accounts.CloudforceOne.Events.TagCategories.Request.Update(description: description, name: name, schema: schema)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DeleteLegacyCategoryDeleteReply {
        try await self.contract.accounts.cloudforceOne.events.tagCategories.delete(accountId: self.accountId, categoryUuid: self.categoryUuid)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct Tag: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tagUuid: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public func tag(_ tagUuid: String) -> Cloudflare.Path.Account.CloudforceOne.Events.Tag { .init(contract: contract, accountId: accountId, tagUuid: tagUuid) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Tag {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.Tags3 { try await self.contract.accounts.cloudforceOne.events.tags.get(accountId: self.accountId, tagUuid: self.tagUuid) }

    public func update(
        activeDuration: Cloudflare.ActiveDuration? = nil,
        actorCategory: Cloudflare.ActiveDuration? = nil,
        aliasGroupNames: [String]? = nil,
        aliasGroupNamesInternal: [String]? = nil,
        aliases: [Cloudflare.Aliases]? = nil,
        attributionOrganization: Cloudflare.ActiveDuration? = nil,
        categoryUuid: String? = nil,
        confidence: Int64? = nil,
        dateOfDiscovery: String? = nil,
        description: String? = nil,
        externalReferenceLinks: [String]? = nil,
        externalReferences: [Cloudflare.ExternalReferences]? = nil,
        internalAliases: [Cloudflare.Aliases]? = nil,
        internalDescription: String? = nil,
        lastSeen: String? = nil,
        motive: Cloudflare.ActiveDuration? = nil,
        opsecLevel: Cloudflare.ActiveDuration? = nil,
        originCountryIso: Cloudflare.ActiveDuration? = nil,
        priority: Cloudflare.Priority? = nil,
        properties: JSON? = nil,
        sophisticationLevel: Cloudflare.ActiveDuration? = nil,
        tlp: String? = nil,
        value: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.Tags3 {
        try await self.contract.accounts.cloudforceOne.events.tags.update(
            accountId: self.accountId,
            tagUuid: self.tagUuid,
            CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Request.Update(
                activeDuration: activeDuration,
                actorCategory: actorCategory,
                aliasGroupNames: aliasGroupNames,
                aliasGroupNamesInternal: aliasGroupNamesInternal,
                aliases: aliases,
                attributionOrganization: attributionOrganization,
                categoryUuid: categoryUuid,
                confidence: confidence,
                dateOfDiscovery: dateOfDiscovery,
                description: description,
                externalReferenceLinks: externalReferenceLinks,
                externalReferences: externalReferences,
                internalAliases: internalAliases,
                internalDescription: internalDescription,
                lastSeen: lastSeen,
                motive: motive,
                opsecLevel: opsecLevel,
                originCountryIso: originCountryIso,
                priority: priority,
                properties: properties,
                sophisticationLevel: sophisticationLevel,
                tlp: tlp,
                value: value
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DeleteLegacyCategoryDeleteReply {
        try await self.contract.accounts.cloudforceOne.events.tags.delete(accountId: self.accountId, tagUuid: self.tagUuid)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Tag {
    public struct Indicators: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tagUuid: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Tag {
    public var indicators: Cloudflare.Path.Account.CloudforceOne.Events.Tag.Indicators { .init(contract: contract, accountId: accountId, tagUuid: tagUuid) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Tag.Indicators {
    public func list(
        datasetIds: [String]? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        indicatorType: String? = nil,
        relatedEvent: [String]? = nil,
        search: [CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators.Request.ListQuery.Search]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.GetDatasetTagIndicatorsListReply {
        try await self.contract.accounts.cloudforceOne.events.tags.indicators.list(
            accountId: self.accountId,
            tagUuid: self.tagUuid,
            CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Indicators.Request.ListQuery(
                datasetIds: datasetIds,
                page: page,
                pageSize: pageSize,
                indicatorType: indicatorType,
                relatedEvent: relatedEvent,
                search: search
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Tag {
    public struct Relationships: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tagUuid: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Tag {
    public var relationships: Cloudflare.Path.Account.CloudforceOne.Events.Tag.Relationships { .init(contract: contract, accountId: accountId, tagUuid: tagUuid) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Tag.Relationships {
    public func get(
        datasets: [String]? = nil,
        search: [CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.GetQuery.Search]? = nil,
        expand: [String]? = nil,
        cursor: String? = nil,
        pageSize: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Reply.Get {
        try await self.contract.accounts.cloudforceOne.events.tags.relationships.get(
            accountId: self.accountId,
            tagUuid: self.tagUuid,
            CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.GetQuery(datasets: datasets, search: search, expand: expand, cursor: cursor, pageSize: pageSize)
        )
    }

    public func create(
        datasetId: String,
        targetId: String,
        targetType: CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.Create.TargetType,
        type: String,
        confidence: Int64? = nil,
        metadata: JSON? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigPatchGatewayLogReply {
        try await self.contract.accounts.cloudforceOne.events.tags.relationships.create(
            accountId: self.accountId,
            tagUuid: self.tagUuid,
            CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.Create(
                datasetId: datasetId,
                targetId: targetId,
                targetType: targetType,
                type: type,
                confidence: confidence,
                metadata: metadata
            )
        )
    }
}
