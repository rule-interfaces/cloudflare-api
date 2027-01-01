public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_23
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_4
public import Cloudflare_Types_9
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON

extension Cloudflare.Path.Account.Media {
    public struct Clip: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Media {
    public var clip: Cloudflare.Path.Account.Media.Clip { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Media.Clip {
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
        try await self.contract.accounts.media.clip.create(
            accountId: self.accountId,
            CloudflareContracts23.Accounts.Media.Clip.Request.Create(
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

extension Cloudflare.Path.Account.Media {
    public struct Copy: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Media {
    public var copy: Cloudflare.Path.Account.Media.Copy { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Media.Copy {
    public func create(
        allowedOrigins: [String]? = nil,
        creator: String? = nil,
        encodingMode: CloudflareContracts23.Accounts.Media.Copy.Request.Create.EncodingMode? = nil,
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
        try await self.contract.accounts.media.copy.create(
            accountId: self.accountId,
            CloudflareContracts23.Accounts.Media.Copy.Request.CreateHeaders(uploadCreator: uploadCreator),
            CloudflareContracts23.Accounts.Media.Copy.Request.Create(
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

extension Cloudflare.Path.Account.Media {
    public struct DirectUpload: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Media {
    public var directUpload: Cloudflare.Path.Account.Media.DirectUpload { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Media.DirectUpload {
    public func create(
        maxDurationSeconds: Int64,
        allowedOrigins: [String]? = nil,
        creator: String? = nil,
        encodingMode: CloudflareContracts23.Accounts.Media.DirectUpload.Request.Create.EncodingMode? = nil,
        expiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        meta: JSON? = nil,
        requireSignedUrls: Bool? = nil,
        scheduledDeletion: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        thumbnailTimestampPct: Double? = nil,
        watermark: Cloudflare.StreamWatermarkAtUpload? = nil,
        uploadCreator: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.StreamDirectUploadResponse {
        try await self.contract.accounts.media.directUpload.create(
            accountId: self.accountId,
            CloudflareContracts23.Accounts.Media.DirectUpload.Request.CreateHeaders(uploadCreator: uploadCreator),
            CloudflareContracts23.Accounts.Media.DirectUpload.Request.Create(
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

extension Cloudflare.Path.Account.Media {
    public struct Keys: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Media {
    public var keys: Cloudflare.Path.Account.Media.Keys { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Media.Keys {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.StreamKeyResponseCollection { try await self.contract.accounts.media.keys.list(accountId: self.accountId) }

    public func create() async throws(Cloudflare.Failure) -> Cloudflare.StreamKeyGenerationResponse { try await self.contract.accounts.media.keys.create(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Media {
    public struct LiveInputs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Media {
    public var liveInputs: Cloudflare.Path.Account.Media.LiveInputs { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Media.LiveInputs {
    public func get(includeCounts: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.StreamLiveInputResponseCollection {
        try await self.contract.accounts.media.liveInputs.get(accountId: self.accountId, CloudflareContracts23.Accounts.Media.LiveInputs.Request.GetAccountIdQuery(includeCounts: includeCounts))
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
        try await self.contract.accounts.media.liveInputs.create(
            accountId: self.accountId,
            CloudflareContracts23.Accounts.Media.LiveInputs.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            CloudflareContracts23.Accounts.Media.LiveInputs.Request.Create(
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

extension Cloudflare.Path.Account.Media {
    public struct StorageUsage: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Media {
    public var storageUsage: Cloudflare.Path.Account.Media.StorageUsage { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Media.StorageUsage {
    public func get(creator: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.StreamStorageUseResponse {
        try await self.contract.accounts.media.storageUsage.get(accountId: self.accountId, CloudflareContracts23.Accounts.Media.StorageUsage.Request.GetQuery(creator: creator))
    }
}

extension Cloudflare.Path.Account.Media {
    public struct Usage: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Media {
    public var usage: Cloudflare.Path.Account.Media.Usage { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Media.Usage {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        metrics: String? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        timeDelta: CloudflareContracts23.Accounts.Media.Usage.Request.ListQuery.TimeDelta? = nil,
        limit: Int64? = nil,
        filters: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.UsageAnalyticsStreamUsageResponse {
        try await self.contract.accounts.media.usage.list(
            accountId: self.accountId,
            CloudflareContracts23.Accounts.Media.Usage.Request.ListQuery(metrics: metrics, since: since, until: until, timeDelta: timeDelta, limit: limit, filters: filters)
        )
    }
}

extension Cloudflare.Path.Account.Media {
    public struct Watermarks: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Media {
    public var watermarks: Cloudflare.Path.Account.Media.Watermarks { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Media.Watermarks {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.StreamWatermarkResponseCollection { try await self.contract.accounts.media.watermarks.list(accountId: self.accountId) }

    public func create(
        name: String? = nil,
        opacity: Double? = nil,
        padding: Double? = nil,
        position: String? = nil,
        scale: Double? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.StreamWatermarkResponseSingle {
        try await self.contract.accounts.media.watermarks.create(
            accountId: self.accountId,
            CloudflareContracts23.Accounts.Media.Watermarks.Request.Create(name: name, opacity: opacity, padding: padding, position: position, scale: scale, url: url)
        )
    }
}

extension Cloudflare.Path.Account.Media {
    public struct Webhook: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Media {
    public var webhook: Cloudflare.Path.Account.Media.Webhook { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Media.Webhook {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.StreamWebhookResponseSingle { try await self.contract.accounts.media.webhook.get(accountId: self.accountId) }

    public func replace(
        notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        notificationUrl2: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.StreamWebhookResponseSingle {
        try await self.contract.accounts.media.webhook.replace(
            accountId: self.accountId,
            CloudflareContracts23.Accounts.Media.Webhook.Request.Replace(notificationUrl: notificationUrl, notificationUrl2: notificationUrl2)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.StreamDeletedResponse { try await self.contract.accounts.media.webhook.delete(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Media {
    public struct Key: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identifier: String
    }
}

extension Cloudflare.Path.Account.Media {
    public func key(_ identifier: String) -> Cloudflare.Path.Account.Media.Key { .init(contract: contract, accountId: accountId, identifier: identifier) }
}

extension Cloudflare.Path.Account.Media.Key {
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.StreamDeletedResponse {
        try await self.contract.accounts.media.keys.delete(accountId: self.accountId, identifier: self.identifier)
    }
}

extension Cloudflare.Path.Account.Media {
    public struct LiveInput: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let liveInputIdentifier: String
    }
}

extension Cloudflare.Path.Account.Media {
    public func liveInput(_ liveInputIdentifier: String) -> Cloudflare.Path.Account.Media.LiveInput { .init(contract: contract, accountId: accountId, liveInputIdentifier: liveInputIdentifier) }
}

extension Cloudflare.Path.Account.Media.LiveInput {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.StreamLiveInputResponseSingle {
        try await self.contract.accounts.media.liveInputs.get(accountId: self.accountId, liveInputIdentifier: self.liveInputIdentifier)
    }

    public func replace(
        defaultCreator: String? = nil,
        deleteRecordingAfterDays: Int64? = nil,
        enabled: Bool? = nil,
        meta: JSON? = nil,
        preferLowLatency: Bool? = nil,
        recording: Cloudflare.StreamLiveInputRecordingSettings? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.StreamLiveInputResponseSingle {
        try await self.contract.accounts.media.liveInputs.replace(
            accountId: self.accountId,
            liveInputIdentifier: self.liveInputIdentifier,
            CloudflareContracts23.Accounts.Media.LiveInputs.Request.Replace(
                defaultCreator: defaultCreator,
                deleteRecordingAfterDays: deleteRecordingAfterDays,
                enabled: enabled,
                meta: meta,
                preferLowLatency: preferLowLatency,
                recording: recording
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> JSON {
        try await self.contract.accounts.media.liveInputs.delete(accountId: self.accountId, liveInputIdentifier: self.liveInputIdentifier)
    }

    public func disable() async throws(Cloudflare.Failure) -> Cloudflare.StreamLiveInputResponseSingle {
        try await self.contract.accounts.media.liveInputs.disable(accountId: self.accountId, liveInputIdentifier: self.liveInputIdentifier)
    }

    public func enable() async throws(Cloudflare.Failure) -> Cloudflare.StreamLiveInputResponseSingle {
        try await self.contract.accounts.media.liveInputs.enable(accountId: self.accountId, liveInputIdentifier: self.liveInputIdentifier)
    }

    public func rotateKeys() async throws(Cloudflare.Failure) -> Cloudflare.StreamLiveInputResponseSingle {
        try await self.contract.accounts.media.liveInputs.rotateKeys(accountId: self.accountId, liveInputIdentifier: self.liveInputIdentifier)
    }
}

extension Cloudflare.Path.Account.Media.LiveInput {
    public struct Outputs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let liveInputIdentifier: String
    }
}

extension Cloudflare.Path.Account.Media.LiveInput {
    public var outputs: Cloudflare.Path.Account.Media.LiveInput.Outputs { .init(contract: contract, accountId: accountId, liveInputIdentifier: liveInputIdentifier) }
}

extension Cloudflare.Path.Account.Media.LiveInput.Outputs {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.StreamOutputResponseCollection {
        try await self.contract.accounts.media.liveInputs.outputs.list(accountId: self.accountId, liveInputIdentifier: self.liveInputIdentifier)
    }

    public func create(streamKey: String, url: String, enabled: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.StreamOutputResponseSingle {
        try await self.contract.accounts.media.liveInputs.outputs.create(
            accountId: self.accountId,
            liveInputIdentifier: self.liveInputIdentifier,
            CloudflareContracts23.Accounts.Media.LiveInputs.Outputs.Request.Create(streamKey: streamKey, url: url, enabled: enabled)
        )
    }
}

extension Cloudflare.Path.Account.Media.LiveInput {
    public struct Output: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let liveInputIdentifier: String
        package let outputIdentifier: String
    }
}

extension Cloudflare.Path.Account.Media.LiveInput {
    public func output(_ outputIdentifier: String) -> Cloudflare.Path.Account.Media.LiveInput.Output {
        .init(contract: contract, accountId: accountId, liveInputIdentifier: liveInputIdentifier, outputIdentifier: outputIdentifier)
    }
}

extension Cloudflare.Path.Account.Media.LiveInput.Output {
    public func replace(enabled: Bool) async throws(Cloudflare.Failure) -> Cloudflare.StreamOutputResponseSingle {
        try await self.contract.accounts.media.liveInputs.outputs.replace(
            accountId: self.accountId,
            liveInputIdentifier: self.liveInputIdentifier,
            outputIdentifier: self.outputIdentifier,
            CloudflareContracts23.Accounts.Media.LiveInputs.Outputs.Request.Replace(enabled: enabled)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> JSON {
        try await self.contract.accounts.media.liveInputs.outputs.delete(accountId: self.accountId, liveInputIdentifier: self.liveInputIdentifier, outputIdentifier: self.outputIdentifier)
    }
}

extension Cloudflare.Path.Account.Media {
    public struct Watermark: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identifier: String
    }
}

extension Cloudflare.Path.Account.Media {
    public func watermark(_ identifier: String) -> Cloudflare.Path.Account.Media.Watermark { .init(contract: contract, accountId: accountId, identifier: identifier) }
}

extension Cloudflare.Path.Account.Media.Watermark {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.StreamWatermarkResponseSingle {
        try await self.contract.accounts.media.watermarks.get(accountId: self.accountId, identifier: self.identifier)
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts23.Accounts.Media.Watermarks.Reply.Delete {
        try await self.contract.accounts.media.watermarks.delete(accountId: self.accountId, identifier: self.identifier)
    }
}

extension Cloudflare.Path.Account.Media {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identifier: String
    }
}

extension Cloudflare.Path.Account.Media {
    public func callAsFunction(_ identifier: String) -> Cloudflare.Path.Account.Media.Item { .init(contract: contract, accountId: accountId, identifier: identifier) }
}

extension Cloudflare.Path.Account.Media.Item {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.StreamVideoResponseSingle { try await self.contract.accounts.media.get(accountId: self.accountId, identifier: self.identifier) }

    public func update(
        allowedOrigins: [String]? = nil,
        creator: String? = nil,
        maxDurationSeconds: Int64? = nil,
        meta: JSON? = nil,
        publicDetails: CloudflareContracts23.Accounts.Media.Request.Update.PublicDetails? = nil,
        requireSignedUrls: Bool? = nil,
        scheduledDeletion: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        thumbnailTimestampPct: Double? = nil,
        uid: String? = nil,
        uploadExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.StreamVideoResponseSingle {
        try await self.contract.accounts.media.update(
            accountId: self.accountId,
            identifier: self.identifier,
            CloudflareContracts23.Accounts.Media.Request.Update(
                allowedOrigins: allowedOrigins,
                creator: creator,
                maxDurationSeconds: maxDurationSeconds,
                meta: meta,
                publicDetails: publicDetails,
                requireSignedUrls: requireSignedUrls,
                scheduledDeletion: scheduledDeletion,
                thumbnailTimestampPct: thumbnailTimestampPct,
                uid: uid,
                uploadExpiry: uploadExpiry
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) { try await self.contract.accounts.media.delete(accountId: self.accountId, identifier: self.identifier) }

    public func token(
        accessRules: [Cloudflare.StreamAccessRules]? = nil,
        downloadable: Bool? = nil,
        exp: Int64? = nil,
        flags: CloudflareContracts23.Accounts.Media.Request.Token.Flags? = nil,
        id: String? = nil,
        nbf: Int64? = nil,
        pem: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.StreamSignedTokenResponse {
        try await self.contract.accounts.media.token(
            accountId: self.accountId,
            identifier: self.identifier,
            CloudflareContracts23.Accounts.Media.Request.Token(accessRules: accessRules, downloadable: downloadable, exp: exp, flags: flags, id: id, nbf: nbf, pem: pem)
        )
    }
}

extension Cloudflare.Path.Account.Media.Item {
    public struct Audio: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identifier: String
    }
}

extension Cloudflare.Path.Account.Media.Item {
    public var audio: Cloudflare.Path.Account.Media.Item.Audio { .init(contract: contract, accountId: accountId, identifier: identifier) }
}

extension Cloudflare.Path.Account.Media.Item.Audio {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.StreamListAudioTrackResponse {
        try await self.contract.accounts.media.audio.get(accountId: self.accountId, identifier: self.identifier)
    }
}

extension Cloudflare.Path.Account.Media.Item.Audio {
    public struct Copy: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identifier: String
    }
}

extension Cloudflare.Path.Account.Media.Item.Audio {
    public var copy: Cloudflare.Path.Account.Media.Item.Audio.Copy { .init(contract: contract, accountId: accountId, identifier: identifier) }
}

extension Cloudflare.Path.Account.Media.Item.Audio.Copy {
    public func create(label: String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) async throws(Cloudflare.Failure) -> Cloudflare.StreamAddAudioTrackResponse {
        try await self.contract.accounts.media.audio.copy.create(
            accountId: self.accountId,
            identifier: self.identifier,
            CloudflareContracts23.Accounts.Media.Audio.Copy.Request.Create(label: label, url: url)
        )
    }
}

extension Cloudflare.Path.Account.Media.Item {
    public struct Captions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identifier: String
    }
}

extension Cloudflare.Path.Account.Media.Item {
    public var captions: Cloudflare.Path.Account.Media.Item.Captions { .init(contract: contract, accountId: accountId, identifier: identifier) }
}

extension Cloudflare.Path.Account.Media.Item.Captions {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.StreamLanguageResponseCollection {
        try await self.contract.accounts.media.captions.list(accountId: self.accountId, identifier: self.identifier)
    }
}

extension Cloudflare.Path.Account.Media.Item {
    public struct Downloads: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identifier: String
    }
}

extension Cloudflare.Path.Account.Media.Item {
    public var downloads: Cloudflare.Path.Account.Media.Item.Downloads { .init(contract: contract, accountId: accountId, identifier: identifier) }
}

extension Cloudflare.Path.Account.Media.Item {
    public struct AudioIdentifier: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identifier: String
        package let audioIdentifier: String
    }
}

extension Cloudflare.Path.Account.Media.Item {
    public func audioIdentifier(_ audioIdentifier: String) -> Cloudflare.Path.Account.Media.Item.AudioIdentifier {
        .init(contract: contract, accountId: accountId, identifier: identifier, audioIdentifier: audioIdentifier)
    }
}

extension Cloudflare.Path.Account.Media.Item.AudioIdentifier {
    public func update(default: Bool? = nil, label: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.StreamAddAudioTrackResponse {
        try await self.contract.accounts.media.audio.update(
            accountId: self.accountId,
            identifier: self.identifier,
            audioIdentifier: self.audioIdentifier,
            CloudflareContracts23.Accounts.Media.Audio.Request.Update(default: `default`, label: label)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.StreamDeletedResponse {
        try await self.contract.accounts.media.audio.delete(accountId: self.accountId, identifier: self.identifier, audioIdentifier: self.audioIdentifier)
    }
}

extension Cloudflare.Path.Account.Media.Item {
    public struct Language: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identifier: String
        package let language: String
    }
}

extension Cloudflare.Path.Account.Media.Item {
    public func language(_ language: String) -> Cloudflare.Path.Account.Media.Item.Language { .init(contract: contract, accountId: accountId, identifier: identifier, language: language) }
}

extension Cloudflare.Path.Account.Media.Item.Language {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.StreamLanguageResponseSingle {
        try await self.contract.accounts.media.captions.get(accountId: self.accountId, identifier: self.identifier, language: self.language)
    }

    public func replace(file: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamLanguageResponseSingle {
        try await self.contract.accounts.media.captions.replace(
            accountId: self.accountId,
            identifier: self.identifier,
            language: self.language,
            CloudflareContracts23.Accounts.Media.Captions.Request.Replace(file: file)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts23.Accounts.Media.Captions.Reply.Delete {
        try await self.contract.accounts.media.captions.delete(accountId: self.accountId, identifier: self.identifier, language: self.language)
    }

    public func generate() async throws(Cloudflare.Failure) -> Cloudflare.StreamLanguageResponseSingle {
        try await self.contract.accounts.media.captions.generate(accountId: self.accountId, identifier: self.identifier, language: self.language)
    }
}
