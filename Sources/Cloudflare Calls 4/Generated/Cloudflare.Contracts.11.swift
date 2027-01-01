public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Calls_3
public import Cloudflare_Contracts_16
public import Cloudflare_Contracts_3
public import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_6
public import Cloudflare_Types_8
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Account.CloudforceOne.Event {
    public struct Relationships: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let eventId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Event {
    public var relationships: Cloudflare.Path.Account.CloudforceOne.Event.Relationships { .init(contract: contract, accountId: accountId, eventId: eventId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Event.Relationships {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        datasetId: String,
        direction: CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Request.ListQuery.Direction? = nil,
        maxDepth: Int64? = nil,
        relationshipTypes: CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Request.ListQuery.RelationshipTypes? = nil,
        indicatorTypeIds: [String]? = nil,
        includeParent: Bool? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(Cloudflare.Failure) -> [Cloudflare.GetEventListGetReply] {
        try await self.contract.accounts.cloudforceOne.events.relationships.list(
            accountId: self.accountId,
            eventId: self.eventId,
            CloudflareContracts3.Accounts.CloudforceOne.Events.Relationships.Request.ListQuery(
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

extension Cloudflare.Path.Account.CloudforceOne.Event {
    public struct RawStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let eventId: String
        package let rawId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Event {
    public func raw(_ rawId: String) -> Cloudflare.Path.Account.CloudforceOne.Event.RawStep { .init(contract: contract, accountId: accountId, eventId: eventId, rawId: rawId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Event.RawStep {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.Events.Raw.Reply.GetAccountIdEventId {
        try await self.contract.accounts.cloudforceOne.events.raw.get(accountId: self.accountId, eventId: self.eventId, rawId: self.rawId)
    }

    public func update(data: JSON? = nil, source: String? = nil, tlp: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.PostEventRawUpdateReply {
        try await self.contract.accounts.cloudforceOne.events.raw.update(
            accountId: self.accountId,
            eventId: self.eventId,
            rawId: self.rawId,
            CloudflareContracts3.Accounts.CloudforceOne.Events.Raw.Request.Update(data: data, source: source, tlp: tlp)
        )
    }

    public func updateRawId(data: JSON? = nil, source: String? = nil, tlp: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.PostEventRawUpdateReply {
        try await self.contract.accounts.cloudforceOne.events.raw.updateRawId(
            accountId: self.accountId,
            eventId: self.eventId,
            rawId: self.rawId,
            CloudflareContracts3.Accounts.CloudforceOne.Events.Raw.Request.UpdateRawId(data: data, source: source, tlp: tlp)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public struct Dataset: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public func dataset(_ datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.CloudforceOne.Dataset {
        .init(contract: contract, accountId: accountId, datasetId: datasetId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Dataset {
    public struct Delete: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Dataset {
    public var delete: Cloudflare.Path.Account.CloudforceOne.Dataset.Delete { .init(contract: contract, accountId: accountId, datasetId: datasetId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Dataset.Delete {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(eventIds: [String]) async throws(Cloudflare.Failure) -> Double {
        try await self.contract.accounts.cloudforceOne.events.delete.delete(
            accountId: self.accountId,
            datasetId: self.datasetId,
            CloudflareContracts3.Accounts.CloudforceOne.Events.Delete.Request.DeleteQuery(eventIds: eventIds)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public struct Request: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let requestId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public func request(_ requestId: String) -> Cloudflare.Path.Account.CloudforceOne.Request { .init(contract: contract, accountId: accountId, requestId: requestId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Request {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply.Get {
        try await self.contract.accounts.cloudforceOne.requests.get(accountId: self.accountId, requestId: self.requestId)
    }

    public func replace(
        content: String? = nil,
        priority: String? = nil,
        requestType: String? = nil,
        summary: String? = nil,
        tlp: CloudflareContracts47.Accounts.CloudforceOne.Requests.Request.Replace.Tlp? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply.Replace {
        try await self.contract.accounts.cloudforceOne.requests.replace(
            accountId: self.accountId,
            requestId: self.requestId,
            CloudflareContracts47.Accounts.CloudforceOne.Requests.Request.Replace(content: content, priority: priority, requestType: requestType, summary: summary, tlp: tlp)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneRequestsApiResponseCommon {
        try await self.contract.accounts.cloudforceOne.requests.delete(accountId: self.accountId, requestId: self.requestId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Request {
    public struct Asset: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let requestId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Request {
    public var asset: Cloudflare.Path.Account.CloudforceOne.Request.Asset { .init(contract: contract, accountId: accountId, requestId: requestId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Request.Asset {
    public func create(page: Int64, perPage: Int64) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Asset.Reply.Create {
        try await self.contract.accounts.cloudforceOne.requests.asset.create(
            accountId: self.accountId,
            requestId: self.requestId,
            CloudflareContracts47.Accounts.CloudforceOne.Requests.Asset.Request.Create(page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Request.Asset {
    public struct New: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let requestId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Request.Asset {
    public var new: Cloudflare.Path.Account.CloudforceOne.Request.Asset.New { .init(contract: contract, accountId: accountId, requestId: requestId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Request.Asset.New {
    public func create(source: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Asset.New.Reply.Create {
        try await self.contract.accounts.cloudforceOne.requests.asset.new.create(
            accountId: self.accountId,
            requestId: self.requestId,
            CloudflareContracts47.Accounts.CloudforceOne.Requests.Asset.New.Request.Create(source: source)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Request {
    public struct Message: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let requestId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Request {
    public var message: Cloudflare.Path.Account.CloudforceOne.Request.Message { .init(contract: contract, accountId: accountId, requestId: requestId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Request.Message {
    public func create(
        page: Int64,
        perPage: Int64,
        after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sortBy: String? = nil,
        sortOrder: CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Request.Create.SortOrder? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Reply.Create {
        try await self.contract.accounts.cloudforceOne.requests.message.create(
            accountId: self.accountId,
            requestId: self.requestId,
            CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Request.Create(page: page, perPage: perPage, after: after, before: before, sortBy: sortBy, sortOrder: sortOrder)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Request.Message {
    public struct New: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let requestId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Request.Message {
    public var new: Cloudflare.Path.Account.CloudforceOne.Request.Message.New { .init(contract: contract, accountId: accountId, requestId: requestId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Request.Message.New {
    public func create(content: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.New.Reply.Create {
        try await self.contract.accounts.cloudforceOne.requests.message.new.create(
            accountId: self.accountId,
            requestId: self.requestId,
            CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.New.Request.Create(content: content)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Request {
    public struct AssetStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let requestId: String
        package let assetId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Request {
    public func asset(_ assetId: String) -> Cloudflare.Path.Account.CloudforceOne.Request.AssetStep { .init(contract: contract, accountId: accountId, requestId: requestId, assetId: assetId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Request.AssetStep {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Asset.Reply.List {
        try await self.contract.accounts.cloudforceOne.requests.asset.list(accountId: self.accountId, requestId: self.requestId, assetId: self.assetId)
    }

    public func replace(source: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Asset.Reply.Replace {
        try await self.contract.accounts.cloudforceOne.requests.asset.replace(
            accountId: self.accountId,
            requestId: self.requestId,
            assetId: self.assetId,
            CloudflareContracts47.Accounts.CloudforceOne.Requests.Asset.Request.Replace(source: source)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneRequestsApiResponseCommon {
        try await self.contract.accounts.cloudforceOne.requests.asset.delete(accountId: self.accountId, requestId: self.requestId, assetId: self.assetId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Request {
    public struct MessageStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let requestId: String
        package let messageId: Int64
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Request {
    public func message(_ messageId: Int64) -> Cloudflare.Path.Account.CloudforceOne.Request.MessageStep {
        .init(contract: contract, accountId: accountId, requestId: requestId, messageId: messageId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Request.MessageStep {
    public func replace(content: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Reply.Replace {
        try await self.contract.accounts.cloudforceOne.requests.message.replace(
            accountId: self.accountId,
            requestId: self.requestId,
            messageId: self.messageId,
            CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Request.Replace(content: content)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneRequestsApiResponseCommon {
        try await self.contract.accounts.cloudforceOne.requests.message.delete(accountId: self.accountId, requestId: self.requestId, messageId: self.messageId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public struct Rule: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public func rule(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.CloudforceOne.Rule { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.CloudforceOne.Rule {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneRulePreview { try await self.contract.accounts.cloudforceOne.rules.get(accountId: self.accountId, id: self.id) }

    public func replace(
        commitMessage: String? = nil,
        content: String? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        isPublic: Bool? = nil,
        meta: [Cloudflare.CloudforceOneMetaInputEntry]? = nil,
        name: String? = nil,
        namespaces: [String]? = nil,
        path: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply.ReplaceReply {
        try await self.contract.accounts.cloudforceOne.rules.replace(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.Replace(
                commitMessage: commitMessage,
                content: content,
                description: description,
                enabled: enabled,
                isPublic: isPublic,
                meta: meta,
                name: name,
                namespaces: namespaces,
                path: path
            )
        ).body
    }

    public func delete(commitMessage: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply.DeleteAccountIdIdReply {
        try await self.contract.accounts.cloudforceOne.rules.delete(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.DeleteAccountIdId(commitMessage: commitMessage)
        ).body
    }

    public func replaceReply(
        commitMessage: String? = nil,
        content: String? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        isPublic: Bool? = nil,
        meta: [Cloudflare.CloudforceOneMetaInputEntry]? = nil,
        name: String? = nil,
        namespaces: [String]? = nil,
        path: String? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply.ReplaceReply> {
        try await self.contract.accounts.cloudforceOne.rules.replace(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.Replace(
                commitMessage: commitMessage,
                content: content,
                description: description,
                enabled: enabled,
                isPublic: isPublic,
                meta: meta,
                name: name,
                namespaces: namespaces,
                path: path
            )
        )
    }

    public func deleteReply(
        commitMessage: String? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply.DeleteAccountIdIdReply> {
        try await self.contract.accounts.cloudforceOne.rules.delete(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.DeleteAccountIdId(commitMessage: commitMessage)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct Cni: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var cni: Cloudflare.Path.Account.Cni { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Cni {
    public struct Cnis: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Cni {
    public var cnis: Cloudflare.Path.Account.Cni.Cnis { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Cni.Cnis {
    public func list(slot: String? = nil, tunnelId: String? = nil, cursor: Int32? = nil, limit: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.NscCniList {
        try await self.contract.accounts.cni.cnis.list(
            accountId: self.accountId,
            CloudflareContracts16.Accounts.Cni.Cnis.Request.ListQuery(slot: slot, tunnelId: tunnelId, cursor: cursor, limit: limit)
        )
    }

    public func create(
        account: String,
        interconnect: String,
        magic: Cloudflare.NscMagicSettings,
        bgp: CloudflareContracts16.Accounts.Cni.Cnis.Request.Create.Bgp? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.NscCni {
        try await self.contract.accounts.cni.cnis.create(
            accountId: self.accountId,
            CloudflareContracts16.Accounts.Cni.Cnis.Request.Create(account: account, interconnect: interconnect, magic: magic, bgp: bgp)
        )
    }
}

extension Cloudflare.Path.Account.Cni {
    public struct Interconnects: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Cni {
    public var interconnects: Cloudflare.Path.Account.Cni.Interconnects { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Cni.Interconnects {
    public func list(site: String? = nil, type: String? = nil, cursor: Int32? = nil, limit: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.NscInterconnectList {
        try await self.contract.accounts.cni.interconnects.list(
            accountId: self.accountId,
            CloudflareContracts16.Accounts.Cni.Interconnects.Request.ListQuery(site: site, type: type, cursor: cursor, limit: limit)
        )
    }

    public func create(_ request: Cloudflare.NscInterconnectCreate) async throws(Cloudflare.Failure) -> Cloudflare.NscInterconnect {
        try await self.contract.accounts.cni.interconnects.create(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account.Cni {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Cni {
    public var settings: Cloudflare.Path.Account.Cni.Settings { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Cni.Settings {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.NscSettings { try await self.contract.accounts.cni.settings.get(accountId: self.accountId) }

    public func replace(defaultAsn: Int32? = nil) async throws(Cloudflare.Failure) -> Cloudflare.NscSettings {
        try await self.contract.accounts.cni.settings.replace(accountId: self.accountId, CloudflareContracts16.Accounts.Cni.Settings.Request.Replace(defaultAsn: defaultAsn))
    }
}

extension Cloudflare.Path.Account.Cni {
    public struct Slots: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Cni {
    public var slots: Cloudflare.Path.Account.Cni.Slots { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Cni.Slots {
    public func list(
        addressContains: String? = nil,
        site: String? = nil,
        speed: String? = nil,
        occupied: Bool? = nil,
        cursor: Int32? = nil,
        limit: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.NscSlotList {
        try await self.contract.accounts.cni.slots.list(
            accountId: self.accountId,
            CloudflareContracts16.Accounts.Cni.Slots.Request.ListQuery(addressContains: addressContains, site: site, speed: speed, occupied: occupied, cursor: cursor, limit: limit)
        )
    }
}

extension Cloudflare.Path.Account.Cni {
    public struct Cni: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let cni: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Cni {
    public func cni(_ cni: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Cni.Cni { .init(contract: contract, accountId: accountId, cni: cni) }
}

extension Cloudflare.Path.Account.Cni.Cni {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.NscCni { try await self.contract.accounts.cni.cnis.get(accountId: self.accountId, cni: self.cni) }

    public func replace(
        account: String,
        custIp: String,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        interconnect: String,
        magic: Cloudflare.NscMagicSettings,
        p2pIp: String,
        bgp: CloudflareContracts16.Accounts.Cni.Cnis.Request.Replace.Bgp? = nil,
        bgpMode: CloudflareContracts16.Accounts.Cni.Cnis.Request.Replace.BgpMode? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.NscCni {
        try await self.contract.accounts.cni.cnis.replace(
            accountId: self.accountId,
            cni: self.cni,
            CloudflareContracts16.Accounts.Cni.Cnis.Request.Replace(account: account, custIp: custIp, id: id, interconnect: interconnect, magic: magic, p2pIp: p2pIp, bgp: bgp, bgpMode: bgpMode)
        )
    }

    public func delete() async throws(Cloudflare.Failure) { try await self.contract.accounts.cni.cnis.delete(accountId: self.accountId, cni: self.cni) }
}

extension Cloudflare.Path.Account.Cni {
    public struct Icon: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let icon: String
    }
}

extension Cloudflare.Path.Account.Cni {
    public func icon(_ icon: String) -> Cloudflare.Path.Account.Cni.Icon { .init(contract: contract, accountId: accountId, icon: icon) }
}

extension Cloudflare.Path.Account.Cni.Icon {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.NscInterconnect { try await self.contract.accounts.cni.interconnects.get(accountId: self.accountId, icon: self.icon) }

    public func delete() async throws(Cloudflare.Failure) { try await self.contract.accounts.cni.interconnects.delete(accountId: self.accountId, icon: self.icon) }
}

extension Cloudflare.Path.Account.Cni.Icon {
    public struct Loa: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let icon: String
    }
}

extension Cloudflare.Path.Account.Cni.Icon {
    public var loa: Cloudflare.Path.Account.Cni.Icon.Loa { .init(contract: contract, accountId: accountId, icon: icon) }
}

extension Cloudflare.Path.Account.Cni.Icon.Loa {
    public func get(name: String? = nil) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.cni.interconnects.loa.get(accountId: self.accountId, icon: self.icon, CloudflareContracts16.Accounts.Cni.Interconnects.Loa.Request.GetQuery(name: name))
    }
}

extension Cloudflare.Path.Account.Cni.Icon.Loa {
    public struct Default: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let icon: String
    }
}

extension Cloudflare.Path.Account.Cni.Icon.Loa {
    public var `default`: Cloudflare.Path.Account.Cni.Icon.Loa.Default { .init(contract: contract, accountId: accountId, icon: icon) }
}

extension Cloudflare.Path.Account.Cni.Icon.Loa.Default {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.NscDefaultNameResponse {
        try await self.contract.accounts.cni.interconnects.loa.`default`.get(accountId: self.accountId, icon: self.icon)
    }
}

extension Cloudflare.Path.Account.Cni.Icon {
    public struct Status: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let icon: String
    }
}

extension Cloudflare.Path.Account.Cni.Icon {
    public var status: Cloudflare.Path.Account.Cni.Icon.Status { .init(contract: contract, accountId: accountId, icon: icon) }
}

extension Cloudflare.Path.Account.Cni.Icon.Status {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.NscStatusInfo { try await self.contract.accounts.cni.interconnects.status.get(accountId: self.accountId, icon: self.icon) }
}
