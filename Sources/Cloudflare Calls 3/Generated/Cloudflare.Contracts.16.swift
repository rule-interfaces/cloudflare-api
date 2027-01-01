public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_16
public import Cloudflare_Contracts_2
public import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Coder
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Account.CfdTunnel.Item {
    public struct Connector: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let connectorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CfdTunnel.Item {
    public func connector(_ connectorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.CfdTunnel.Item.Connector {
        .init(contract: contract, accountId: accountId, tunnelId: tunnelId, connectorId: connectorId)
    }
}

extension Cloudflare.Path.Account.CfdTunnel.Item.Connector {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TunnelTunnelClientResponse {
        try await self.contract.accounts.cfdTunnel.connectors.get(accountId: self.accountId, tunnelId: self.tunnelId, connectorId: self.connectorId)
    }
}

extension Cloudflare.Path.Account {
    public struct Challenges: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var challenges: Cloudflare.Path.Account.Challenges { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Challenges {
    public struct Widgets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Challenges {
    public var widgets: Cloudflare.Path.Account.Challenges.Widgets { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Challenges.Widgets {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts16.Accounts.Challenges.Widgets.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts16.Accounts.Challenges.Widgets.Request.ListQuery.Direction? = nil,
        filter: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Challenges.Widgets.Reply.List {
        try await self.contract.accounts.challenges.widgets.list(
            accountId: self.accountId,
            CloudflareContracts16.Accounts.Challenges.Widgets.Request.ListQuery(page: page, perPage: perPage, order: order, direction: direction, filter: filter)
        )
    }

    public func create(
        domains: [String],
        mode: CloudflareContracts16.Accounts.Challenges.Widgets.Request.Create.Mode,
        name: String,
        botFightMode: Bool? = nil,
        clearanceLevel: CloudflareContracts16.Accounts.Challenges.Widgets.Request.Create.ClearanceLevel? = nil,
        ephemeralId: Bool? = nil,
        offlabel: Bool? = nil,
        region: CloudflareContracts16.Accounts.Challenges.Widgets.Request.Create.Region? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Challenges.Widgets.Reply.Create {
        try await self.contract.accounts.challenges.widgets.create(
            accountId: self.accountId,
            CloudflareContracts16.Accounts.Challenges.Widgets.Request.Create(
                domains: domains,
                mode: mode,
                name: name,
                botFightMode: botFightMode,
                clearanceLevel: clearanceLevel,
                ephemeralId: ephemeralId,
                offlabel: offlabel,
                region: region
            )
        )
    }
}

extension Cloudflare.Path.Account.Challenges {
    public struct Sitekey: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sitekey: String
    }
}

extension Cloudflare.Path.Account.Challenges {
    public func sitekey(_ sitekey: String) -> Cloudflare.Path.Account.Challenges.Sitekey { .init(contract: contract, accountId: accountId, sitekey: sitekey) }
}

extension Cloudflare.Path.Account.Challenges.Sitekey {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Challenges.Widgets.Reply.Get {
        try await self.contract.accounts.challenges.widgets.get(accountId: self.accountId, sitekey: self.sitekey)
    }

    public func replace(
        domains: [String],
        mode: CloudflareContracts16.Accounts.Challenges.Widgets.Request.Replace.Mode,
        name: String,
        botFightMode: Bool? = nil,
        clearanceLevel: CloudflareContracts16.Accounts.Challenges.Widgets.Request.Replace.ClearanceLevel? = nil,
        ephemeralId: Bool? = nil,
        offlabel: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Challenges.Widgets.Reply.Replace {
        try await self.contract.accounts.challenges.widgets.replace(
            accountId: self.accountId,
            sitekey: self.sitekey,
            CloudflareContracts16.Accounts.Challenges.Widgets.Request.Replace(
                domains: domains,
                mode: mode,
                name: name,
                botFightMode: botFightMode,
                clearanceLevel: clearanceLevel,
                ephemeralId: ephemeralId,
                offlabel: offlabel
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Challenges.Widgets.Reply.Delete {
        try await self.contract.accounts.challenges.widgets.delete(accountId: self.accountId, sitekey: self.sitekey)
    }

    public func rotateSecret(invalidateImmediately: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Challenges.Widgets.Reply.RotateSecret {
        try await self.contract.accounts.challenges.widgets.rotateSecret(
            accountId: self.accountId,
            sitekey: self.sitekey,
            CloudflareContracts16.Accounts.Challenges.Widgets.Request.RotateSecret(invalidateImmediately: invalidateImmediately)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct CloudforceOne: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var cloudforceOne: Cloudflare.Path.Account.CloudforceOne { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public struct Banner: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public var banner: Cloudflare.Path.Account.CloudforceOne.Banner { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public struct Binary: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public var binary: Cloudflare.Path.Account.CloudforceOne.Binary { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Binary {
    public func create(file: HTTP.Body.Multipart.File) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Binary.Reply.Create {
        try await self.contract.accounts.cloudforceOne.binary.create(accountId: self.accountId, CloudflareContracts47.Accounts.CloudforceOne.Binary.Request.Create(file: file))
    }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public struct Events: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public var events: Cloudflare.Path.Account.CloudforceOne.Events { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public func list(
        cursor: String? = nil,
        search: [CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Search]? = nil,
        searchBranches: [[CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.SearchBranches]]? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        orderBy: String? = nil,
        order: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Order? = nil,
        datasetId: [String]? = nil,
        forceRefresh: Bool? = nil,
        format: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery.Format? = nil,
        cache: String? = nil
    ) async throws(Cloudflare.Failure) -> [Cloudflare.GetEventListGetReply] {
        try await self.contract.accounts.cloudforceOne.events.list(
            accountId: self.accountId,
            CloudflareContracts47.Accounts.CloudforceOne.Events.Request.ListQuery(
                cursor: cursor,
                search: search,
                searchBranches: searchBranches,
                page: page,
                pageSize: pageSize,
                orderBy: orderBy,
                order: order,
                datasetId: datasetId,
                forceRefresh: forceRefresh,
                format: format,
                cache: cache
            )
        )
    }

    public func create(
        forceRefresh: Bool? = nil,
        format: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.CreateAccountIdQuery.Format? = nil,
        cache: String? = nil,
        cursor: String? = nil,
        datasetId: [String]? = nil,
        order: CloudflareContracts47.Accounts.CloudforceOne.Events.Request.CreateAccountId.Order? = nil,
        orderBy: String? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        search: [Cloudflare.Search]? = nil,
        searchBranches: [[Cloudflare.Search]]? = nil
    ) async throws(Cloudflare.Failure) -> [Cloudflare.GetEventListGetReply] {
        try await self.contract.accounts.cloudforceOne.events.createAccountId(
            accountId: self.accountId,
            CloudflareContracts47.Accounts.CloudforceOne.Events.Request.CreateAccountIdQuery(forceRefresh: forceRefresh, format: format, cache: cache),
            CloudflareContracts47.Accounts.CloudforceOne.Events.Request.CreateAccountId(
                cursor: cursor,
                datasetId: datasetId,
                order: order,
                orderBy: orderBy,
                page: page,
                pageSize: pageSize,
                search: search,
                searchBranches: searchBranches
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct Aggregate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public var aggregate: Cloudflare.Path.Account.CloudforceOne.Events.Aggregate { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Aggregate {
    public func get(
        aggregateBy: String,
        datasetId: [String]? = nil,
        startDate: String? = nil,
        endDate: String? = nil,
        groupByDate: Bool? = nil,
        limit: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts2.Accounts.CloudforceOne.Events.Aggregate.Reply.Get {
        try await self.contract.accounts.cloudforceOne.events.aggregate.get(
            accountId: self.accountId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Aggregate.Request.GetQuery(
                aggregateBy: aggregateBy,
                datasetId: datasetId,
                startDate: startDate,
                endDate: endDate,
                groupByDate: groupByDate,
                limit: limit
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct Attackers: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public var attackers: Cloudflare.Path.Account.CloudforceOne.Events.Attackers { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Attackers {
    public func get(datasetIds: [String]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.GetAttackerListReply {
        try await self.contract.accounts.cloudforceOne.events.attackers.get(
            accountId: self.accountId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Attackers.Request.GetQuery(datasetIds: datasetIds)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct ById: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public var byId: Cloudflare.Path.Account.CloudforceOne.Events.ById { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.ById {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let eventId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.ById {
    public func callAsFunction(_ eventId: String) -> Cloudflare.Path.Account.CloudforceOne.Events.ById.Item { .init(contract: contract, accountId: accountId, eventId: eventId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.ById.Item {
    public struct Relationships: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let eventId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.ById.Item {
    public var relationships: Cloudflare.Path.Account.CloudforceOne.Events.ById.Item.Relationships { .init(contract: contract, accountId: accountId, eventId: eventId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.ById.Item.Relationships {
    public func list(
        datasetId: String,
        direction: CloudflareContracts2.Accounts.CloudforceOne.Events.ById.Relationships.Request.ListQuery.Direction? = nil,
        maxDepth: Int64? = nil,
        relationshipTypes: CloudflareContracts2.Accounts.CloudforceOne.Events.ById.Relationships.Request.ListQuery.RelationshipTypes? = nil,
        indicatorTypeIds: [String]? = nil,
        includeParent: Bool? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(Cloudflare.Failure) -> [Cloudflare.GetEventListGetReply] {
        try await self.contract.accounts.cloudforceOne.events.byId.relationships.list(
            accountId: self.accountId,
            eventId: self.eventId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.ById.Relationships.Request.ListQuery(
                datasetId: datasetId,
                direction: direction,
                maxDepth: maxDepth,
                relationshipTypes: relationshipTypes,
                indicatorTypeIds: indicatorTypeIds,
                includeParent: includeParent,
                page: page,
                pageSize: pageSize
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct Categories: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public var categories: Cloudflare.Path.Account.CloudforceOne.Events.Categories { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Categories {
    public func list(datasetIds: [String]? = nil) async throws(Cloudflare.Failure) -> [Cloudflare.GetCategoryListReply] {
        try await self.contract.accounts.cloudforceOne.events.categories.list(
            accountId: self.accountId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Request.ListQuery(datasetIds: datasetIds)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Categories {
    public struct Catalog: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Categories {
    public var catalog: Cloudflare.Path.Account.CloudforceOne.Events.Categories.Catalog { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Categories.Catalog {
    public func list() async throws(Cloudflare.Failure) -> [Cloudflare.GetCategoryListReply] {
        try await self.contract.accounts.cloudforceOne.events.categories.catalog.list(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Categories {
    public struct Create: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Categories {
    public var create: Cloudflare.Path.Account.CloudforceOne.Events.Categories.Create { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Categories.Create {
    public func create(
        killChain: Int64,
        name: String,
        mitreAttack: [String]? = nil,
        mitreCapec: [String]? = nil,
        shortname: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.GetCategoryListReply {
        try await self.contract.accounts.cloudforceOne.events.categories.create.create(
            accountId: self.accountId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Create.Request.Create(
                killChain: killChain,
                name: name,
                mitreAttack: mitreAttack,
                mitreCapec: mitreCapec,
                shortname: shortname
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct Countries: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public var countries: Cloudflare.Path.Account.CloudforceOne.Events.Countries { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Countries {
    public func list() async throws(Cloudflare.Failure) -> [CloudflareContracts2.Accounts.CloudforceOne.Events.Countries.Reply.List] {
        try await self.contract.accounts.cloudforceOne.events.countries.list(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct Create: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public var create: Cloudflare.Path.Account.CloudforceOne.Events.Create { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Create {
    public func create(
        category: String,
        date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        event: String,
        raw: Cloudflare.Raw,
        tlp: String,
        accountId: Int64? = nil,
        attacker: String? = nil,
        attackerCountry: String? = nil,
        datasetAttributes: JSON? = nil,
        datasetId: String? = nil,
        indicator: String? = nil,
        indicatorType: String? = nil,
        indicators: [Cloudflare.Indicators]? = nil,
        insight: String? = nil,
        source: CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Request.Create.Source? = nil,
        tags: [String]? = nil,
        targetCountry: String? = nil,
        targetIndustry: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.GetEventListGetReply {
        try await self.contract.accounts.cloudforceOne.events.create.create(
            accountId: self.accountId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Request.Create(
                category: category,
                date: date,
                event: event,
                raw: raw,
                tlp: tlp,
                accountId: accountId,
                attacker: attacker,
                attackerCountry: attackerCountry,
                datasetAttributes: datasetAttributes,
                datasetId: datasetId,
                indicator: indicator,
                indicatorType: indicatorType,
                indicators: indicators,
                insight: insight,
                source: source,
                tags: tags,
                targetCountry: targetCountry,
                targetIndustry: targetIndustry
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Create {
    public struct Bulk: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Create {
    public var bulk: Cloudflare.Path.Account.CloudforceOne.Events.Create.Bulk { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Create.Bulk {
    public func create(
        data: [CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Bulk.Request.Create.Data],
        datasetId: String,
        includeCreatedEvents: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Bulk.Reply.Create {
        try await self.contract.accounts.cloudforceOne.events.create.bulk.create(
            accountId: self.accountId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Bulk.Request.Create(data: data, datasetId: datasetId, includeCreatedEvents: includeCreatedEvents)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public struct Dataset: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events {
    public var dataset: Cloudflare.Path.Account.CloudforceOne.Events.Dataset { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset {
    public func list(includeDeleted: Bool? = nil) async throws(Cloudflare.Failure) -> [CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Reply.List] {
        try await self.contract.accounts.cloudforceOne.events.dataset.list(
            accountId: self.accountId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request.ListQuery(includeDeleted: includeDeleted)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset {
    public struct Empty: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset {
    public var empty: Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Empty { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Empty {
    public struct Groups: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Empty {
    public var groups: Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Empty.Groups { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Empty.Groups {
    public func list() async throws(Cloudflare.Failure) -> [Cloudflare.GetGroupListReply] {
        try await self.contract.accounts.cloudforceOne.events.dataset.empty.groups.list(accountId: self.accountId)
    }

    public func create(description: String, name: String) async throws(Cloudflare.Failure) -> Cloudflare.GetGroupListReply {
        try await self.contract.accounts.cloudforceOne.events.dataset.empty.groups.create(
            accountId: self.accountId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Request.Create(description: description, name: name)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Empty {
    public struct Group: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let groupId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Empty {
    public func group(_ groupId: String) -> Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Empty.Group { .init(contract: contract, accountId: accountId, groupId: groupId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Empty.Group {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Reply.Get {
        try await self.contract.accounts.cloudforceOne.events.dataset.empty.groups.get(accountId: self.accountId, groupId: self.groupId)
    }

    public func replace(description: String, name: String) async throws(Cloudflare.Failure) -> Cloudflare.GetGroupListReply {
        try await self.contract.accounts.cloudforceOne.events.dataset.empty.groups.replace(
            accountId: self.accountId,
            groupId: self.groupId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Request.Replace(description: description, name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DeleteGroupDeleteReply {
        try await self.contract.accounts.cloudforceOne.events.dataset.empty.groups.delete(accountId: self.accountId, groupId: self.groupId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Empty.Group {
    public struct Members: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let groupId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Empty.Group {
    public var members: Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Empty.Group.Members { .init(contract: contract, accountId: accountId, groupId: groupId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Empty.Group.Members {
    public func list() async throws(Cloudflare.Failure) -> [Cloudflare.Members] {
        try await self.contract.accounts.cloudforceOne.events.dataset.empty.groups.members.list(accountId: self.accountId, groupId: self.groupId)
    }

    public func create(accountId: String? = nil, accountTag: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.Members {
        try await self.contract.accounts.cloudforceOne.events.dataset.empty.groups.members.create(
            accountId: self.accountId,
            groupId: self.groupId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Members.Request.Create(accountId: accountId, accountTag: accountTag)
        )
    }
}
