public import Byte
public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Calls_3
public import Cloudflare_Contracts_4
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Coder
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import IETF_RFC_3339

extension Cloudflare.Path.Account.CloudforceOne.V2.ProjectType {
    public struct Metadata: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectType: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ProjectType {
    public var metadata: Cloudflare.Path.Account.CloudforceOne.V2.ProjectType.Metadata { .init(contract: contract, accountId: accountId, projectType: projectType) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ProjectType.Metadata {
    public func get(requestType: String? = nil, country: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Reply.Get {
        try await self.contract.accounts.cloudforceOne.v2.requests.metadata.get(
            accountId: self.accountId,
            projectType: self.projectType,
            CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Metadata.Request.GetQuery(requestType: requestType, country: country)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ProjectType {
    public struct Quota: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectType: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ProjectType {
    public var quota: Cloudflare.Path.Account.CloudforceOne.V2.ProjectType.Quota { .init(contract: contract, accountId: accountId, projectType: projectType) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ProjectType.Quota {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Quota.Reply.Get {
        try await self.contract.accounts.cloudforceOne.v2.requests.quota.get(accountId: self.accountId, projectType: self.projectType)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ProjectType {
    public struct Types: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectType: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ProjectType {
    public var types: Cloudflare.Path.Account.CloudforceOne.V2.ProjectType.Types { .init(contract: contract, accountId: accountId, projectType: projectType) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ProjectType.Types {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Types.Reply.Get {
        try await self.contract.accounts.cloudforceOne.v2.requests.types.get(accountId: self.accountId, projectType: self.projectType)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ProjectType {
    public struct User: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectType: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ProjectType {
    public var user: Cloudflare.Path.Account.CloudforceOne.V2.ProjectType.User { .init(contract: contract, accountId: accountId, projectType: projectType) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ProjectType.User {
    public struct Me: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectType: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ProjectType.User {
    public var me: Cloudflare.Path.Account.CloudforceOne.V2.ProjectType.User.Me { .init(contract: contract, accountId: accountId, projectType: projectType) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ProjectType.User.Me {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.User.Me.Reply.Get {
        try await self.contract.accounts.cloudforceOne.v2.requests.user.me.get(accountId: self.accountId, projectType: self.projectType)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2 {
    public struct Request: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectType: String
        package let requestId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2 {
    public func request(_ projectType: String, _ requestId: String) -> Cloudflare.Path.Account.CloudforceOne.V2.Request {
        .init(contract: contract, accountId: accountId, projectType: projectType, requestId: requestId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.PostRequestCreateReply {
        try await self.contract.accounts.cloudforceOne.v2.requests.get(accountId: self.accountId, projectType: self.projectType, requestId: self.requestId)
    }

    public func replace(
        description: String? = nil,
        eventId: String? = nil,
        priority: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Request.Replace.Priority? = nil,
        requestType: String? = nil,
        subtypeId: String? = nil,
        summary: String? = nil,
        title: String? = nil,
        tlp: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PostRequestCreateReply {
        try await self.contract.accounts.cloudforceOne.v2.requests.replace(
            accountId: self.accountId,
            projectType: self.projectType,
            requestId: self.requestId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Request.Replace(
                description: description,
                eventId: eventId,
                priority: priority,
                requestType: requestType,
                subtypeId: subtypeId,
                summary: summary,
                title: title,
                tlp: tlp
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request {
    public struct Assets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectType: String
        package let requestId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request {
    public var assets: Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets { .init(contract: contract, accountId: accountId, projectType: projectType, requestId: requestId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets {
    public struct List: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectType: String
        package let requestId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets {
    public var list: Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets.List { .init(contract: contract, accountId: accountId, projectType: projectType, requestId: requestId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets.List {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.List.Reply.Get {
        try await self.contract.accounts.cloudforceOne.v2.requests.assets.list.get(accountId: self.accountId, projectType: self.projectType, requestId: self.requestId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets {
    public struct Multipart: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectType: String
        package let requestId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets {
    public var multipart: Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets.Multipart { .init(contract: contract, accountId: accountId, projectType: projectType, requestId: requestId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets.Multipart {
    public func create(
        contentType: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Request.Create.ContentType,
        fileName: String,
        fileSize: Int64
    ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Reply.Create {
        try await self.contract.accounts.cloudforceOne.v2.requests.assets.multipart.create(
            accountId: self.accountId,
            projectType: self.projectType,
            requestId: self.requestId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Request.Create(contentType: contentType, fileName: fileName, fileSize: fileSize)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets.Multipart {
    public struct Abort: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectType: String
        package let requestId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets.Multipart {
    public var abort: Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets.Multipart.Abort { .init(contract: contract, accountId: accountId, projectType: projectType, requestId: requestId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets.Multipart.Abort {
    public func create(key: String, uploadId: String) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort.Reply.Create {
        try await self.contract.accounts.cloudforceOne.v2.requests.assets.multipart.abort.create(
            accountId: self.accountId,
            projectType: self.projectType,
            requestId: self.requestId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort.Request.Create(key: key, uploadId: uploadId)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets.Multipart {
    public struct Complete: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectType: String
        package let requestId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets.Multipart {
    public var complete: Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets.Multipart.Complete { .init(contract: contract, accountId: accountId, projectType: projectType, requestId: requestId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets.Multipart.Complete {
    public func create(
        key: String,
        parts: [CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Request.Create.Parts],
        uploadId: String,
        description: String? = nil,
        metadata: [String: String]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Reply.Create {
        try await self.contract.accounts.cloudforceOne.v2.requests.assets.multipart.complete.create(
            accountId: self.accountId,
            projectType: self.projectType,
            requestId: self.requestId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Request.Create(key: key, parts: parts, uploadId: uploadId, description: description, metadata: metadata)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets.Multipart {
    public struct Parts: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectType: String
        package let requestId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets.Multipart {
    public var parts: Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets.Multipart.Parts { .init(contract: contract, accountId: accountId, projectType: projectType, requestId: requestId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets.Multipart {
    public struct Part: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectType: String
        package let requestId: String
        package let partNumber: Int64
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets.Multipart {
    public func part(_ partNumber: Int64) -> Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets.Multipart.Part {
        .init(contract: contract, accountId: accountId, projectType: projectType, requestId: requestId, partNumber: partNumber)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets.Multipart.Part {
    public func replace(
        _ query: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Parts.Request.ReplaceQuery,
        _ request: [Byte]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Parts.Reply.Replace {
        try await self.contract.accounts.cloudforceOne.v2.requests.assets.multipart.parts.replace(
            accountId: self.accountId,
            projectType: self.projectType,
            requestId: self.requestId,
            partNumber: self.partNumber,
            query,
            request
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets {
    public struct Upload: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectType: String
        package let requestId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets {
    public var upload: Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets.Upload { .init(contract: contract, accountId: accountId, projectType: projectType, requestId: requestId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Assets.Upload {
    public func create(
        file: HTTP.Body.Multipart.File? = nil,
        source: HTTP.Body.Multipart.File? = nil,
        description: String? = nil,
        metadata: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Upload.Reply.Create {
        try await self.contract.accounts.cloudforceOne.v2.requests.assets.upload.create(
            accountId: self.accountId,
            projectType: self.projectType,
            requestId: self.requestId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Upload.Request.Create(file: file, source: source, description: description, metadata: metadata)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request {
    public struct Messages: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectType: String
        package let requestId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request {
    public var messages: Cloudflare.Path.Account.CloudforceOne.V2.Request.Messages { .init(contract: contract, accountId: accountId, projectType: projectType, requestId: requestId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Messages {
    public func get(
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Reply.GetAccountIdProjectTypeRequestIdQuery {
        try await self.contract.accounts.cloudforceOne.v2.requests.messages.get(
            accountId: self.accountId,
            projectType: self.projectType,
            requestId: self.requestId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Request.GetAccountIdProjectTypeRequestIdQuery(page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Messages {
    public struct New: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectType: String
        package let requestId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Messages {
    public var new: Cloudflare.Path.Account.CloudforceOne.V2.Request.Messages.New { .init(contract: contract, accountId: accountId, projectType: projectType, requestId: requestId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Messages.New {
    public func create(
        content: String,
        attachmentAssetIds: [String]? = nil,
        authorId: String? = nil,
        authorName: String? = nil,
        publish: Bool? = nil,
        tlp: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.New.Request.Create.Tlp? = nil,
        idempotencyKey: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.Messages3 {
        try await self.contract.accounts.cloudforceOne.v2.requests.messages.new.create(
            accountId: self.accountId,
            projectType: self.projectType,
            requestId: self.requestId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.New.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.New.Request.Create(
                content: content,
                attachmentAssetIds: attachmentAssetIds,
                authorId: authorId,
                authorName: authorName,
                publish: publish,
                tlp: tlp
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request {
    public struct Asset: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectType: String
        package let requestId: String
        package let assetId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request {
    public func asset(_ assetId: String) -> Cloudflare.Path.Account.CloudforceOne.V2.Request.Asset {
        .init(contract: contract, accountId: accountId, projectType: projectType, requestId: requestId, assetId: assetId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Asset {
    public struct Download: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectType: String
        package let requestId: String
        package let assetId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Asset {
    public var download: Cloudflare.Path.Account.CloudforceOne.V2.Request.Asset.Download {
        .init(contract: contract, accountId: accountId, projectType: projectType, requestId: requestId, assetId: assetId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Asset.Download {
    public func get() async throws(Cloudflare.Failure) -> [Byte] {
        try await self.contract.accounts.cloudforceOne.v2.requests.assets.download.get(accountId: self.accountId, projectType: self.projectType, requestId: self.requestId, assetId: self.assetId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request {
    public struct Message: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let projectType: String
        package let requestId: String
        package let messageId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request {
    public func message(_ messageId: String) -> Cloudflare.Path.Account.CloudforceOne.V2.Request.Message {
        .init(contract: contract, accountId: accountId, projectType: projectType, requestId: requestId, messageId: messageId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Request.Message {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.Messages3 {
        try await self.contract.accounts.cloudforceOne.v2.requests.messages.get(accountId: self.accountId, projectType: self.projectType, requestId: self.requestId, messageId: self.messageId)
    }

    public func replace(
        content: String,
        publish: Bool,
        tlp: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Request.Replace.Tlp,
        attachmentAssetIds: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Reply.Replace {
        try await self.contract.accounts.cloudforceOne.v2.requests.messages.replace(
            accountId: self.accountId,
            projectType: self.projectType,
            requestId: self.requestId,
            messageId: self.messageId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Request.ReplaceHeaders(idempotencyKey: idempotencyKey),
            CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Messages.Request.Replace(content: content, publish: publish, tlp: tlp, attachmentAssetIds: attachmentAssetIds)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public struct Config: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let configId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public func config(_ configId: String) -> Cloudflare.Path.Account.CloudforceOne.Config { .init(contract: contract, accountId: accountId, configId: configId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Config {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.GetGetBannersReply {
        try await self.contract.accounts.cloudforceOne.banner.get(accountId: self.accountId, configId: self.configId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public struct Hash: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let hash: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public func hash(_ hash: String) -> Cloudflare.Path.Account.CloudforceOne.Hash { .init(contract: contract, accountId: accountId, hash: hash) }
}

extension Cloudflare.Path.Account.CloudforceOne.Hash {
    public func get() async throws(Cloudflare.Failure) { try await self.contract.accounts.cloudforceOne.binary.get(accountId: self.accountId, hash: self.hash) }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public struct Event: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let eventId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public func event(_ eventId: String) -> Cloudflare.Path.Account.CloudforceOne.Event { .init(contract: contract, accountId: accountId, eventId: eventId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Event {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.GetEventListGetReply {
        try await self.contract.accounts.cloudforceOne.events.get(accountId: self.accountId, eventId: self.eventId)
    }

    public func post(
        datasetId: String,
        attacker: String? = nil,
        attackerCountry: String? = nil,
        category: String? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        event: String? = nil,
        indicator: String? = nil,
        indicatorType: String? = nil,
        insight: String? = nil,
        raw: Cloudflare.Raw2? = nil,
        targetCountry: String? = nil,
        targetIndustry: String? = nil,
        tlp: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.GetEventListGetReply {
        try await self.contract.accounts.cloudforceOne.events.post(
            accountId: self.accountId,
            eventId: self.eventId,
            CloudflareContracts47.Accounts.CloudforceOne.Events.Request.Post(
                datasetId: datasetId,
                attacker: attacker,
                attackerCountry: attackerCountry,
                category: category,
                createdAt: createdAt,
                date: date,
                event: event,
                indicator: indicator,
                indicatorType: indicatorType,
                insight: insight,
                raw: raw,
                targetCountry: targetCountry,
                targetIndustry: targetIndustry,
                tlp: tlp
            )
        )
    }

    public func update(
        datasetId: String,
        attacker: String? = nil,
        attackerCountry: String? = nil,
        category: String? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        event: String? = nil,
        indicator: String? = nil,
        indicatorType: String? = nil,
        insight: String? = nil,
        raw: Cloudflare.Raw2? = nil,
        targetCountry: String? = nil,
        targetIndustry: String? = nil,
        tlp: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.GetEventListGetReply {
        try await self.contract.accounts.cloudforceOne.events.updateEventId(
            accountId: self.accountId,
            eventId: self.eventId,
            CloudflareContracts47.Accounts.CloudforceOne.Events.Request.UpdateEventId(
                datasetId: datasetId,
                attacker: attacker,
                attackerCountry: attackerCountry,
                category: category,
                createdAt: createdAt,
                date: date,
                event: event,
                indicator: indicator,
                indicatorType: indicatorType,
                insight: insight,
                raw: raw,
                targetCountry: targetCountry,
                targetIndustry: targetIndustry,
                tlp: tlp
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Event {
    public struct Raw: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let eventId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Event {
    public var raw: Cloudflare.Path.Account.CloudforceOne.Event.Raw { .init(contract: contract, accountId: accountId, eventId: eventId) }
}
