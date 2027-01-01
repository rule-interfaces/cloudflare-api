public import Byte
public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_28
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_9
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON

extension Cloudflare.Path.Account.Slurper.Job {
    public struct Pause: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let jobId: String
    }
}

extension Cloudflare.Path.Account.Slurper.Job {
    public var pause: Cloudflare.Path.Account.Slurper.Job.Pause { .init(contract: contract, accountId: accountId, jobId: jobId) }
}

extension Cloudflare.Path.Account.Slurper.Job.Pause {
    public func replace() async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Slurper.Jobs.Pause.Reply.Replace {
        try await self.contract.accounts.slurper.jobs.pause.replace(accountId: self.accountId, jobId: self.jobId)
    }
}

extension Cloudflare.Path.Account.Slurper.Job {
    public struct Progress: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let jobId: String
    }
}

extension Cloudflare.Path.Account.Slurper.Job {
    public var progress: Cloudflare.Path.Account.Slurper.Job.Progress { .init(contract: contract, accountId: accountId, jobId: jobId) }
}

extension Cloudflare.Path.Account.Slurper.Job.Progress {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Slurper.Jobs.Progress.Reply.Get {
        try await self.contract.accounts.slurper.jobs.progress.get(accountId: self.accountId, jobId: self.jobId)
    }
}

extension Cloudflare.Path.Account.Slurper.Job {
    public struct Resume: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let jobId: String
    }
}

extension Cloudflare.Path.Account.Slurper.Job {
    public var resume: Cloudflare.Path.Account.Slurper.Job.Resume { .init(contract: contract, accountId: accountId, jobId: jobId) }
}

extension Cloudflare.Path.Account.Slurper.Job.Resume {
    public func replace() async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Slurper.Jobs.Resume.Reply.Replace {
        try await self.contract.accounts.slurper.jobs.resume.replace(accountId: self.accountId, jobId: self.jobId)
    }
}

extension Cloudflare.Path.Account {
    public struct SsoConnectors: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var ssoConnectors: Cloudflare.Path.Account.SsoConnectors { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.SsoConnectors {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.IamSsoConnectorCollectionResponse { try await self.contract.accounts.ssoConnectors.list(accountId: self.accountId) }

    public func create(emailDomain: String, beginVerification: Bool? = nil, useFedrampLanguage: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.IamSsoConnectorResponse {
        try await self.contract.accounts.ssoConnectors.create(
            accountId: self.accountId,
            CloudflareContracts28.Accounts.SsoConnectors.Request.Create(emailDomain: emailDomain, beginVerification: beginVerification, useFedrampLanguage: useFedrampLanguage)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct Storage: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var storage: Cloudflare.Path.Account.Storage { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Storage {
    public struct Kv: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Storage {
    public var kv: Cloudflare.Path.Account.Storage.Kv { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Storage.Kv {
    public struct Namespaces: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Storage.Kv {
    public var namespaces: Cloudflare.Path.Account.Storage.Kv.Namespaces { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Storage.Kv.Namespaces {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request.ListQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.List {
        try await self.contract.accounts.storage.kv.namespaces.list(
            accountId: self.accountId,
            CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request.ListQuery(page: page, perPage: perPage, order: order, direction: direction)
        )
    }

    public func create(
        title: String,
        jurisdiction: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request.Create.Jurisdiction? = nil,
        mode: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Create {
        try await self.contract.accounts.storage.kv.namespaces.create(
            accountId: self.accountId,
            CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request.Create(title: title, jurisdiction: jurisdiction, mode: mode)
        )
    }
}

extension Cloudflare.Path.Account.Storage.Kv {
    public struct Namespace: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespaceId: String
    }
}

extension Cloudflare.Path.Account.Storage.Kv {
    public func namespace(_ namespaceId: String) -> Cloudflare.Path.Account.Storage.Kv.Namespace { .init(contract: contract, accountId: accountId, namespaceId: namespaceId) }
}

extension Cloudflare.Path.Account.Storage.Kv.Namespace {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Get {
        try await self.contract.accounts.storage.kv.namespaces.get(accountId: self.accountId, namespaceId: self.namespaceId)
    }

    public func replace(title: String) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Reply.Replace {
        try await self.contract.accounts.storage.kv.namespaces.replace(
            accountId: self.accountId,
            namespaceId: self.namespaceId,
            CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Request.Replace(title: title)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.WorkersKvApiResponseCommonNoResult {
        try await self.contract.accounts.storage.kv.namespaces.delete(accountId: self.accountId, namespaceId: self.namespaceId)
    }
}

extension Cloudflare.Path.Account.Storage.Kv.Namespace {
    public struct Bulk: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespaceId: String
    }
}

extension Cloudflare.Path.Account.Storage.Kv.Namespace {
    public var bulk: Cloudflare.Path.Account.Storage.Kv.Namespace.Bulk { .init(contract: contract, accountId: accountId, namespaceId: namespaceId) }
}

extension Cloudflare.Path.Account.Storage.Kv.Namespace.Bulk {
    public func replace(
        _ request: [CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Request.ReplaceBody]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.Replace {
        try await self.contract.accounts.storage.kv.namespaces.bulk.replace(accountId: self.accountId, namespaceId: self.namespaceId, request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(_ request: [String]) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Reply.DeleteNamespaceId {
        try await self.contract.accounts.storage.kv.namespaces.bulk.deleteNamespaceId(accountId: self.accountId, namespaceId: self.namespaceId, request)
    }
}

extension Cloudflare.Path.Account.Storage.Kv.Namespace.Bulk {
    public struct Delete: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespaceId: String
    }
}

extension Cloudflare.Path.Account.Storage.Kv.Namespace.Bulk {
    public var delete: Cloudflare.Path.Account.Storage.Kv.Namespace.Bulk.Delete { .init(contract: contract, accountId: accountId, namespaceId: namespaceId) }
}

extension Cloudflare.Path.Account.Storage.Kv.Namespace.Bulk.Delete {
    public func create(_ request: [String]) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Delete.Reply.Create {
        try await self.contract.accounts.storage.kv.namespaces.bulk.delete.create(accountId: self.accountId, namespaceId: self.namespaceId, request)
    }
}

extension Cloudflare.Path.Account.Storage.Kv.Namespace.Bulk {
    public struct Get: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespaceId: String
    }
}

extension Cloudflare.Path.Account.Storage.Kv.Namespace.Bulk {
    public var get: Cloudflare.Path.Account.Storage.Kv.Namespace.Bulk.Get { .init(contract: contract, accountId: accountId, namespaceId: namespaceId) }
}

extension Cloudflare.Path.Account.Storage.Kv.Namespace.Bulk.Get {
    public func create(
        keys: [String],
        type: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Request.Create.TypeValue? = nil,
        withMetadata: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Reply.Create {
        try await self.contract.accounts.storage.kv.namespaces.bulk.get.create(
            accountId: self.accountId,
            namespaceId: self.namespaceId,
            CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Bulk.Get.Request.Create(keys: keys, type: type, withMetadata: withMetadata)
        )
    }
}

extension Cloudflare.Path.Account.Storage.Kv.Namespace {
    public struct Keys: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespaceId: String
    }
}

extension Cloudflare.Path.Account.Storage.Kv.Namespace {
    public var keys: Cloudflare.Path.Account.Storage.Kv.Namespace.Keys { .init(contract: contract, accountId: accountId, namespaceId: namespaceId) }
}

extension Cloudflare.Path.Account.Storage.Kv.Namespace.Keys {
    public func list(limit: Int64? = nil, prefix: String? = nil, cursor: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys.Reply.List {
        try await self.contract.accounts.storage.kv.namespaces.keys.list(
            accountId: self.accountId,
            namespaceId: self.namespaceId,
            CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Keys.Request.ListQuery(limit: limit, prefix: prefix, cursor: cursor)
        )
    }
}

extension Cloudflare.Path.Account.Storage.Kv.Namespace {
    public struct Metadata: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespaceId: String
    }
}

extension Cloudflare.Path.Account.Storage.Kv.Namespace {
    public var metadata: Cloudflare.Path.Account.Storage.Kv.Namespace.Metadata { .init(contract: contract, accountId: accountId, namespaceId: namespaceId) }
}

extension Cloudflare.Path.Account.Storage.Kv.Namespace.Metadata {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespaceId: String
        package let keyName: String
    }
}

extension Cloudflare.Path.Account.Storage.Kv.Namespace.Metadata {
    public func callAsFunction(_ keyName: String) -> Cloudflare.Path.Account.Storage.Kv.Namespace.Metadata.Item {
        .init(contract: contract, accountId: accountId, namespaceId: namespaceId, keyName: keyName)
    }
}

extension Cloudflare.Path.Account.Storage.Kv.Namespace.Metadata.Item {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Metadata.Reply.Get {
        try await self.contract.accounts.storage.kv.namespaces.metadata.get(accountId: self.accountId, namespaceId: self.namespaceId, keyName: self.keyName)
    }
}

extension Cloudflare.Path.Account.Storage.Kv.Namespace {
    public struct Values: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespaceId: String
    }
}

extension Cloudflare.Path.Account.Storage.Kv.Namespace {
    public var values: Cloudflare.Path.Account.Storage.Kv.Namespace.Values { .init(contract: contract, accountId: accountId, namespaceId: namespaceId) }
}

extension Cloudflare.Path.Account.Storage.Kv.Namespace.Values {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespaceId: String
        package let keyName: String
    }
}

extension Cloudflare.Path.Account.Storage.Kv.Namespace.Values {
    public func callAsFunction(_ keyName: String) -> Cloudflare.Path.Account.Storage.Kv.Namespace.Values.Item {
        .init(contract: contract, accountId: accountId, namespaceId: namespaceId, keyName: keyName)
    }
}

extension Cloudflare.Path.Account.Storage.Kv.Namespace.Values.Item {
    public func get() async throws(Cloudflare.Failure) -> [Byte] {
        try await self.contract.accounts.storage.kv.namespaces.values.get(accountId: self.accountId, namespaceId: self.namespaceId, keyName: self.keyName)
    }

    public func replace(
        value: String,
        expiration: Int64? = nil,
        expirationTtl: Int64? = nil,
        metadata: Cloudflare.Encoded<Cloudflare.WorkersKvMetadata>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersKvApiResponseCommonNoResult {
        try await self.contract.accounts.storage.kv.namespaces.values.replace(
            accountId: self.accountId,
            namespaceId: self.namespaceId,
            keyName: self.keyName,
            CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.Request.ReplaceQuery(expiration: expiration, expirationTtl: expirationTtl),
            CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.Request.Replace(value: value, metadata: metadata)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.WorkersKvApiResponseCommonNoResult {
        try await self.contract.accounts.storage.kv.namespaces.values.delete(accountId: self.accountId, namespaceId: self.namespaceId, keyName: self.keyName)
    }

    public func replaceBytes(
        _ query: CloudflareContracts28.Accounts.Storage.Kv.Namespaces.Values.Request.ReplaceBytesQuery,
        _ request: [Byte]
    ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersKvApiResponseCommonNoResult {
        try await self.contract.accounts.storage.kv.namespaces.values.replaceBytes(accountId: self.accountId, namespaceId: self.namespaceId, keyName: self.keyName, query, request)
    }
}

extension Cloudflare.Path.Account {
    public struct Stream: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var stream: Cloudflare.Path.Account.Stream { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Stream {
    public func list(
        status: CloudflareContracts28.Accounts.Stream.Request.ListQuery.Status? = nil,
        creator: String? = nil,
        type: String? = nil,
        asc: Bool? = nil,
        videoName: String? = nil,
        search: String? = nil,
        start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        includeCounts: Bool? = nil,
        id: String? = nil,
        name: String? = nil,
        liveInputId: String? = nil,
        before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        limit: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.StreamVideoResponseCollection {
        try await self.contract.accounts.stream.list(
            accountId: self.accountId,
            CloudflareContracts28.Accounts.Stream.Request.ListQuery(
                status: status,
                creator: creator,
                type: type,
                asc: asc,
                videoName: videoName,
                search: search,
                start: start,
                end: end,
                includeCounts: includeCounts,
                id: id,
                name: name,
                liveInputId: liveInputId,
                before: before,
                after: after,
                limit: limit
            )
        )
    }

    public func create(uploadLength: Int64, directUser: Bool? = nil, uploadCreator: String? = nil, uploadMetadata: String? = nil) async throws(Cloudflare.Failure) {
        _ = try await self.contract.accounts.stream.create(
            accountId: self.accountId,
            CloudflareContracts28.Accounts.Stream.Request.CreateQuery(directUser: directUser),
            CloudflareContracts28.Accounts.Stream.Request.CreateHeaders(uploadLength: uploadLength, uploadCreator: uploadCreator, uploadMetadata: uploadMetadata)
        )
    }

    public func createReply(
        uploadLength: Int64,
        directUser: Bool? = nil,
        uploadCreator: String? = nil,
        uploadMetadata: String? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts28.Accounts.Stream.Reply.CreateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.accounts.stream.create(
            accountId: self.accountId,
            CloudflareContracts28.Accounts.Stream.Request.CreateQuery(directUser: directUser),
            CloudflareContracts28.Accounts.Stream.Request.CreateHeaders(uploadLength: uploadLength, uploadCreator: uploadCreator, uploadMetadata: uploadMetadata)
        )
    }
}

extension Cloudflare.Path.Account.Stream {
    public struct Clip: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Stream {
    public var clip: Cloudflare.Path.Account.Stream.Clip { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Stream.Clip {
    public func create(
        clippedFromVideoUid: String,
        endTimeSeconds: Int64,
        startTimeSeconds: Int64,
        allowedOrigins: [String]? = nil,
        creator: String? = nil,
        input: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        meta: JSON? = nil,
        name: String? = nil,
        requireSignedUrls: Bool? = nil,
        scheduledDeletion: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        thumbnailTimestampPct: Double? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        watermark: Cloudflare.StreamWatermarkAtUpload? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.StreamClipResponseSingle {
        try await self.contract.accounts.stream.clip.create(
            accountId: self.accountId,
            CloudflareContracts28.Accounts.Stream.Clip.Request.Create(
                clippedFromVideoUid: clippedFromVideoUid,
                endTimeSeconds: endTimeSeconds,
                startTimeSeconds: startTimeSeconds,
                allowedOrigins: allowedOrigins,
                creator: creator,
                input: input,
                meta: meta,
                name: name,
                requireSignedUrls: requireSignedUrls,
                scheduledDeletion: scheduledDeletion,
                thumbnailTimestampPct: thumbnailTimestampPct,
                url: url,
                watermark: watermark
            )
        )
    }
}

extension Cloudflare.Path.Account.Stream {
    public struct Copy: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Stream {
    public var copy: Cloudflare.Path.Account.Stream.Copy { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Stream.Copy {
    public func create(
        allowedOrigins: [String]? = nil,
        creator: String? = nil,
        encodingMode: CloudflareContracts28.Accounts.Stream.Copy.Request.Create.EncodingMode? = nil,
        input: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        meta: JSON? = nil,
        name: String? = nil,
        requireSignedUrls: Bool? = nil,
        scheduledDeletion: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        thumbnailTimestampPct: Double? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        watermark: Cloudflare.StreamWatermarkAtUpload? = nil,
        uploadCreator: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.StreamVideoResponseSingle {
        try await self.contract.accounts.stream.copy.create(
            accountId: self.accountId,
            CloudflareContracts28.Accounts.Stream.Copy.Request.CreateHeaders(uploadCreator: uploadCreator),
            CloudflareContracts28.Accounts.Stream.Copy.Request.Create(
                allowedOrigins: allowedOrigins,
                creator: creator,
                encodingMode: encodingMode,
                input: input,
                meta: meta,
                name: name,
                requireSignedUrls: requireSignedUrls,
                scheduledDeletion: scheduledDeletion,
                thumbnailTimestampPct: thumbnailTimestampPct,
                url: url,
                watermark: watermark
            )
        )
    }
}

extension Cloudflare.Path.Account.Stream {
    public struct DirectUpload: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Stream {
    public var directUpload: Cloudflare.Path.Account.Stream.DirectUpload { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Stream.DirectUpload {
    public func create(
        maxDurationSeconds: Int64,
        allowedOrigins: [String]? = nil,
        creator: String? = nil,
        encodingMode: CloudflareContracts28.Accounts.Stream.DirectUpload.Request.Create.EncodingMode? = nil,
        expiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        meta: JSON? = nil,
        requireSignedUrls: Bool? = nil,
        scheduledDeletion: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        thumbnailTimestampPct: Double? = nil,
        watermark: Cloudflare.StreamWatermarkAtUpload? = nil,
        uploadCreator: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.StreamDirectUploadResponse {
        try await self.contract.accounts.stream.directUpload.create(
            accountId: self.accountId,
            CloudflareContracts28.Accounts.Stream.DirectUpload.Request.CreateHeaders(uploadCreator: uploadCreator),
            CloudflareContracts28.Accounts.Stream.DirectUpload.Request.Create(
                maxDurationSeconds: maxDurationSeconds,
                allowedOrigins: allowedOrigins,
                creator: creator,
                encodingMode: encodingMode,
                expiry: expiry,
                meta: meta,
                requireSignedUrls: requireSignedUrls,
                scheduledDeletion: scheduledDeletion,
                thumbnailTimestampPct: thumbnailTimestampPct,
                watermark: watermark
            )
        )
    }
}

extension Cloudflare.Path.Account.Stream {
    public struct Keys: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Stream {
    public var keys: Cloudflare.Path.Account.Stream.Keys { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Stream.Keys {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.StreamKeyResponseCollection { try await self.contract.accounts.stream.keys.list(accountId: self.accountId) }

    public func create() async throws(Cloudflare.Failure) -> Cloudflare.StreamKeyGenerationResponse { try await self.contract.accounts.stream.keys.create(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Stream {
    public struct LiveInputs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Stream {
    public var liveInputs: Cloudflare.Path.Account.Stream.LiveInputs { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Stream.LiveInputs {
    public func list(includeCounts: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.StreamLiveInputResponseCollection {
        try await self.contract.accounts.stream.liveInputs.list(accountId: self.accountId, CloudflareContracts28.Accounts.Stream.LiveInputs.Request.ListQuery(includeCounts: includeCounts))
    }

    public func create(
        defaultCreator: String? = nil,
        deleteRecordingAfterDays: Int64? = nil,
        enabled: Bool? = nil,
        meta: JSON? = nil,
        preferLowLatency: Bool? = nil,
        recording: Cloudflare.StreamLiveInputRecordingSettings? = nil,
        idempotencyKey: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.StreamLiveInputResponseSingle {
        try await self.contract.accounts.stream.liveInputs.create(
            accountId: self.accountId,
            CloudflareContracts28.Accounts.Stream.LiveInputs.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            CloudflareContracts28.Accounts.Stream.LiveInputs.Request.Create(
                defaultCreator: defaultCreator,
                deleteRecordingAfterDays: deleteRecordingAfterDays,
                enabled: enabled,
                meta: meta,
                preferLowLatency: preferLowLatency,
                recording: recording
            )
        )
    }
}

extension Cloudflare.Path.Account.Stream {
    public struct StorageUsage: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Stream {
    public var storageUsage: Cloudflare.Path.Account.Stream.StorageUsage { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Stream.StorageUsage {
    public func get(creator: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.StreamStorageUseResponse {
        try await self.contract.accounts.stream.storageUsage.get(accountId: self.accountId, CloudflareContracts28.Accounts.Stream.StorageUsage.Request.GetQuery(creator: creator))
    }
}
