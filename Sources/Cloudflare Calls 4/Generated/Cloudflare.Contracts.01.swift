public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Calls_3
public import Cloudflare_Contracts_2
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Empty.Group {
    public struct Member: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let groupId: String
        package let memberId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Empty.Group {
    public func member(_ memberId: String) -> Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Empty.Group.Member {
        .init(contract: contract, accountId: accountId, groupId: groupId, memberId: memberId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Empty.Group.Member {
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DeleteGroupDeleteReply {
        try await self.contract.accounts.cloudforceOne.events.dataset.empty.groups.members.delete(accountId: self.accountId, groupId: self.groupId, memberId: self.memberId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset {
    public struct Create: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset {
    public var create: Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Create { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Create {
    public func create(isPublic: Bool, name: String) async throws(Cloudflare.Failure) -> Cloudflare.PostDatasetCreateReply {
        try await self.contract.accounts.cloudforceOne.events.dataset.create.create(
            accountId: self.accountId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Create.Request.Create(isPublic: isPublic, name: name)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset {
    public func callAsFunction(_ datasetId: String) -> Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item { .init(contract: contract, accountId: accountId, datasetId: datasetId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.PostDatasetCreateReply {
        try await self.contract.accounts.cloudforceOne.events.dataset.get(accountId: self.accountId, datasetId: self.datasetId)
    }

    public func update(isPublic: Bool, name: String) async throws(Cloudflare.Failure) -> Cloudflare.PostDatasetCreateReply {
        try await self.contract.accounts.cloudforceOne.events.dataset.update(
            accountId: self.accountId,
            datasetId: self.datasetId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request.Update(isPublic: isPublic, name: name)
        )
    }

    public func updateDatasetId(isPublic: Bool, name: String) async throws(Cloudflare.Failure) -> Cloudflare.PostDatasetCreateReply {
        try await self.contract.accounts.cloudforceOne.events.dataset.updateDatasetId(
            accountId: self.accountId,
            datasetId: self.datasetId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request.UpdateDatasetId(isPublic: isPublic, name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Reply.Delete {
        try await self.contract.accounts.cloudforceOne.events.dataset.delete(accountId: self.accountId, datasetId: self.datasetId)
    }

    public func copy(destDatasetId: String, eventIds: [String], keepRawData: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Reply.Copy {
        try await self.contract.accounts.cloudforceOne.events.dataset.copy(
            accountId: self.accountId,
            datasetId: self.datasetId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request.CopyQuery(keepRawData: keepRawData),
            CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request.Copy(destDatasetId: destDatasetId, eventIds: eventIds)
        )
    }

    public func move(destDatasetId: String, eventIds: [String], keepRawData: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Reply.Move {
        try await self.contract.accounts.cloudforceOne.events.dataset.move(
            accountId: self.accountId,
            datasetId: self.datasetId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request.MoveQuery(keepRawData: keepRawData),
            CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Request.Move(destDatasetId: destDatasetId, eventIds: eventIds)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item {
    public struct Events: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item {
    public var events: Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Events { .init(contract: contract, accountId: accountId, datasetId: datasetId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item {
    public struct IndicatorTypes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item {
    public var indicatorTypes: Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.IndicatorTypes { .init(contract: contract, accountId: accountId, datasetId: datasetId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.IndicatorTypes {
    public struct Create: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.IndicatorTypes {
    public var create: Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.IndicatorTypes.Create { .init(contract: contract, accountId: accountId, datasetId: datasetId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.IndicatorTypes.Create {
    public func create(
        indicatorType: String,
        description: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.IndicatorTypes.Create.Reply.Create {
        try await self.contract.accounts.cloudforceOne.events.dataset.indicatorTypes.create.create(
            accountId: self.accountId,
            datasetId: self.datasetId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.IndicatorTypes.Create.Request.Create(indicatorType: indicatorType, description: description)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item {
    public struct Indicators: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item {
    public var indicators: Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Indicators { .init(contract: contract, accountId: accountId, datasetId: datasetId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Indicators {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        page: Int64? = nil,
        pageSize: Int64? = nil,
        name: String? = nil,
        indicatorType: String? = nil,
        relatedEvent: [String]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Reply.List {
        try await self.contract.accounts.cloudforceOne.events.dataset.indicators.list(
            accountId: self.accountId,
            datasetId: self.datasetId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Request.ListQuery(
                page: page,
                pageSize: pageSize,
                name: name,
                indicatorType: indicatorType,
                relatedEvent: relatedEvent
            )
        )
    }

    public func delete(
        indicatorIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Reply.DeleteAccountIdDatasetIdQuery {
        try await self.contract.accounts.cloudforceOne.events.dataset.indicators.delete(
            accountId: self.accountId,
            datasetId: self.datasetId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Request.DeleteAccountIdDatasetIdQuery(indicatorIds: indicatorIds)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Indicators {
    public struct Bulk: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Indicators {
    public var bulk: Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Indicators.Bulk { .init(contract: contract, accountId: accountId, datasetId: datasetId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Indicators.Bulk {
    public func create(
        indicators: [CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Bulk.Request.Create.Indicators],
        autoCreateType: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Double {
        try await self.contract.accounts.cloudforceOne.events.dataset.indicators.bulk.create(
            accountId: self.accountId,
            datasetId: self.datasetId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Bulk.Request.Create(indicators: indicators, autoCreateType: autoCreateType)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Indicators {
    public struct Create: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Indicators {
    public var create: Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Indicators.Create { .init(contract: contract, accountId: accountId, datasetId: datasetId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Indicators.Create {
    public func create(
        indicatorType: String,
        value: String,
        autoCreateType: Bool? = nil,
        relatedEvents: [Cloudflare.RelatedEvents2]? = nil,
        tags: [Cloudflare.Tags2]? = nil,
        tlp: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PostIndicatorCreateReply {
        try await self.contract.accounts.cloudforceOne.events.dataset.indicators.create.create(
            accountId: self.accountId,
            datasetId: self.datasetId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Create.Request.Create(
                indicatorType: indicatorType,
                value: value,
                autoCreateType: autoCreateType,
                relatedEvents: relatedEvents,
                tags: tags,
                tlp: tlp
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Indicators {
    public struct Tags: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Indicators {
    public var tags: Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Indicators.Tags { .init(contract: contract, accountId: accountId, datasetId: datasetId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Indicators.Tags {
    public func list() async throws(Cloudflare.Failure) -> [JSON] {
        try await self.contract.accounts.cloudforceOne.events.dataset.indicators.tags.list(accountId: self.accountId, datasetId: self.datasetId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item {
    public struct Permissions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item {
    public var permissions: Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Permissions { .init(contract: contract, accountId: accountId, datasetId: datasetId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Permissions {
    public func list() async throws(Cloudflare.Failure) -> [Cloudflare.GetPermissionListReply] {
        try await self.contract.accounts.cloudforceOne.events.dataset.permissions.list(accountId: self.accountId, datasetId: self.datasetId)
    }

    public func create(
        role: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Request.Create.Role,
        subjectId: String,
        subjectType: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Request.Create.SubjectType
    ) async throws(Cloudflare.Failure) -> Cloudflare.GetPermissionListReply {
        try await self.contract.accounts.cloudforceOne.events.dataset.permissions.create(
            accountId: self.accountId,
            datasetId: self.datasetId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Request.Create(role: role, subjectId: subjectId, subjectType: subjectType)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item {
    public struct Tags: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item {
    public var tags: Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Tags { .init(contract: contract, accountId: accountId, datasetId: datasetId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item {
    public struct TargetIndustries: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item {
    public var targetIndustries: Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.TargetIndustries { .init(contract: contract, accountId: accountId, datasetId: datasetId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.TargetIndustries {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.GetAttackerListReply {
        try await self.contract.accounts.cloudforceOne.events.dataset.targetIndustries.get(accountId: self.accountId, datasetId: self.datasetId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item {
    public struct Event: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
        package let eventId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item {
    public func event(_ eventId: String) -> Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Event { .init(contract: contract, accountId: accountId, datasetId: datasetId, eventId: eventId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Event {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.GetEventListGetReply {
        try await self.contract.accounts.cloudforceOne.events.dataset.events.get(accountId: self.accountId, datasetId: self.datasetId, eventId: self.eventId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item {
    public struct Indicator: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
        package let indicatorId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item {
    public func indicator(_ indicatorId: String) -> Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Indicator {
        .init(contract: contract, accountId: accountId, datasetId: datasetId, indicatorId: indicatorId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Indicator {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.PostIndicatorCreateReply {
        try await self.contract.accounts.cloudforceOne.events.dataset.indicators.get(accountId: self.accountId, datasetId: self.datasetId, indicatorId: self.indicatorId)
    }

    public func update(
        indicatorType: String? = nil,
        relatedEvents: [Cloudflare.RelatedEvents2]? = nil,
        tags: [Cloudflare.Tags2]? = nil,
        tlp: String? = nil,
        value: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PostIndicatorCreateReply {
        try await self.contract.accounts.cloudforceOne.events.dataset.indicators.update(
            accountId: self.accountId,
            datasetId: self.datasetId,
            indicatorId: self.indicatorId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Request.Update(indicatorType: indicatorType, relatedEvents: relatedEvents, tags: tags, tlp: tlp, value: value)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DeleteGroupDeleteReply {
        try await self.contract.accounts.cloudforceOne.events.dataset.indicators.delete(accountId: self.accountId, datasetId: self.datasetId, indicatorId: self.indicatorId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Indicator {
    public struct Relationships: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
        package let indicatorId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Indicator {
    public var relationships: Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Indicator.Relationships {
        .init(contract: contract, accountId: accountId, datasetId: datasetId, indicatorId: indicatorId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Indicator.Relationships {
    public func get(
        search: [CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.GetQuery.Search]? = nil,
        expand: [String]? = nil,
        cursor: String? = nil,
        pageSize: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Reply.Get {
        try await self.contract.accounts.cloudforceOne.events.dataset.indicators.relationships.get(
            accountId: self.accountId,
            datasetId: self.datasetId,
            indicatorId: self.indicatorId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.GetQuery(search: search, expand: expand, cursor: cursor, pageSize: pageSize)
        )
    }

    public func create(
        targetId: String,
        targetType: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.Create.TargetType,
        type: String,
        confidence: Int64? = nil,
        metadata: JSON? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigPatchGatewayLogReply {
        try await self.contract.accounts.cloudforceOne.events.dataset.indicators.relationships.create(
            accountId: self.accountId,
            datasetId: self.datasetId,
            indicatorId: self.indicatorId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.Create(
                targetId: targetId,
                targetType: targetType,
                type: type,
                confidence: confidence,
                metadata: metadata
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Indicator {
    public struct Rel: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
        package let indicatorId: String
        package let relUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Indicator {
    public func rel(_ relUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Indicator.Rel {
        .init(contract: contract, accountId: accountId, datasetId: datasetId, indicatorId: indicatorId, relUuid: relUuid)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Indicator.Rel {
    public func update(confidence: Int64? = nil, metadata: JSON? = nil, type: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigPatchGatewayLogReply {
        try await self.contract.accounts.cloudforceOne.events.dataset.indicators.relationships.update(
            accountId: self.accountId,
            datasetId: self.datasetId,
            indicatorId: self.indicatorId,
            relUuid: self.relUuid,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Request.Update(confidence: confidence, metadata: metadata, type: type)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DeleteIndicatorRelationshipDeleteReply {
        try await self.contract.accounts.cloudforceOne.events.dataset.indicators.relationships.delete(
            accountId: self.accountId,
            datasetId: self.datasetId,
            indicatorId: self.indicatorId,
            relUuid: self.relUuid
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item {
    public struct Grant: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
        package let grantId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item {
    public func grant(_ grantId: String) -> Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Grant { .init(contract: contract, accountId: accountId, datasetId: datasetId, grantId: grantId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Grant {
    public func replace(role: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Request.Replace.Role) async throws(Cloudflare.Failure) -> Cloudflare.DeleteGroupDeleteReply {
        try await self.contract.accounts.cloudforceOne.events.dataset.permissions.replace(
            accountId: self.accountId,
            datasetId: self.datasetId,
            grantId: self.grantId,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Request.Replace(role: role)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DeleteGroupDeleteReply {
        try await self.contract.accounts.cloudforceOne.events.dataset.permissions.delete(accountId: self.accountId, datasetId: self.datasetId, grantId: self.grantId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item {
    public struct Tag: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
        package let tagUuid: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item {
    public func tag(_ tagUuid: String) -> Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Tag { .init(contract: contract, accountId: accountId, datasetId: datasetId, tagUuid: tagUuid) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Tag {
    public struct Indicators: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: String
        package let tagUuid: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Tag {
    public var indicators: Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Tag.Indicators { .init(contract: contract, accountId: accountId, datasetId: datasetId, tagUuid: tagUuid) }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Dataset.Item.Tag.Indicators {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        page: Int64? = nil,
        pageSize: Int64? = nil,
        indicatorType: String? = nil,
        relatedEvent: [String]? = nil,
        search: [CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators.Request.ListQuery.Search]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.GetDatasetTagIndicatorsListReply {
        try await self.contract.accounts.cloudforceOne.events.dataset.tags.indicators.list(
            accountId: self.accountId,
            datasetId: self.datasetId,
            tagUuid: self.tagUuid,
            CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators.Request.ListQuery(
                page: page,
                pageSize: pageSize,
                indicatorType: indicatorType,
                relatedEvent: relatedEvent,
                search: search
            )
        )
    }
}
