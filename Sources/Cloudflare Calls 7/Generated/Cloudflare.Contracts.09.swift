public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_28
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_9
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON

extension Cloudflare.Path.Account.Stream {
    public struct Usage: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Stream {
    public var usage: Cloudflare.Path.Account.Stream.Usage { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Stream.Usage {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        metrics: String? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        timeDelta: CloudflareContracts28.Accounts.Stream.Usage.Request.ListQuery.TimeDelta? = nil,
        limit: Int64? = nil,
        filters: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.UsageAnalyticsStreamUsageResponse {
        try await self.contract.accounts.stream.usage.list(
            accountId: self.accountId,
            CloudflareContracts28.Accounts.Stream.Usage.Request.ListQuery(metrics: metrics, since: since, until: until, timeDelta: timeDelta, limit: limit, filters: filters)
        )
    }
}

extension Cloudflare.Path.Account.Stream {
    public struct Watermarks: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Stream {
    public var watermarks: Cloudflare.Path.Account.Stream.Watermarks { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Stream.Watermarks {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.StreamWatermarkResponseCollection { try await self.contract.accounts.stream.watermarks.list(accountId: self.accountId) }

    public func create(
        name: String? = nil,
        opacity: Double? = nil,
        padding: Double? = nil,
        position: String? = nil,
        scale: Double? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.StreamWatermarkResponseSingle {
        try await self.contract.accounts.stream.watermarks.create(
            accountId: self.accountId,
            CloudflareContracts28.Accounts.Stream.Watermarks.Request.Create(name: name, opacity: opacity, padding: padding, position: position, scale: scale, url: url)
        )
    }
}

extension Cloudflare.Path.Account.Stream {
    public struct Webhook: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Stream {
    public var webhook: Cloudflare.Path.Account.Stream.Webhook { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Stream.Webhook {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.StreamWebhookResponseSingle { try await self.contract.accounts.stream.webhook.get(accountId: self.accountId) }

    public func replace(
        notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        notificationUrl2: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.StreamWebhookResponseSingle {
        try await self.contract.accounts.stream.webhook.replace(
            accountId: self.accountId,
            CloudflareContracts28.Accounts.Stream.Webhook.Request.Replace(notificationUrl: notificationUrl, notificationUrl2: notificationUrl2)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.StreamDeletedResponse { try await self.contract.accounts.stream.webhook.delete(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Stream {
    public struct Key: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identifier: String
    }
}

extension Cloudflare.Path.Account.Stream {
    public func key(_ identifier: String) -> Cloudflare.Path.Account.Stream.Key { .init(contract: contract, accountId: accountId, identifier: identifier) }
}

extension Cloudflare.Path.Account.Stream.Key {
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.StreamDeletedResponse {
        try await self.contract.accounts.stream.keys.delete(accountId: self.accountId, identifier: self.identifier)
    }
}

extension Cloudflare.Path.Account.Stream {
    public struct LiveInput: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let liveInputIdentifier: String
    }
}

extension Cloudflare.Path.Account.Stream {
    public func liveInput(_ liveInputIdentifier: String) -> Cloudflare.Path.Account.Stream.LiveInput { .init(contract: contract, accountId: accountId, liveInputIdentifier: liveInputIdentifier) }
}

extension Cloudflare.Path.Account.Stream.LiveInput {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.StreamLiveInputResponseSingle {
        try await self.contract.accounts.stream.liveInputs.get(accountId: self.accountId, liveInputIdentifier: self.liveInputIdentifier)
    }

    public func replace(
        defaultCreator: String? = nil,
        deleteRecordingAfterDays: Int64? = nil,
        enabled: Bool? = nil,
        meta: JSON? = nil,
        preferLowLatency: Bool? = nil,
        recording: Cloudflare.StreamLiveInputRecordingSettings? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.StreamLiveInputResponseSingle {
        try await self.contract.accounts.stream.liveInputs.replace(
            accountId: self.accountId,
            liveInputIdentifier: self.liveInputIdentifier,
            CloudflareContracts28.Accounts.Stream.LiveInputs.Request.Replace(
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
        try await self.contract.accounts.stream.liveInputs.delete(accountId: self.accountId, liveInputIdentifier: self.liveInputIdentifier)
    }

    public func disable() async throws(Cloudflare.Failure) -> Cloudflare.StreamLiveInputResponseSingle {
        try await self.contract.accounts.stream.liveInputs.disable(accountId: self.accountId, liveInputIdentifier: self.liveInputIdentifier)
    }

    public func enable() async throws(Cloudflare.Failure) -> Cloudflare.StreamLiveInputResponseSingle {
        try await self.contract.accounts.stream.liveInputs.enable(accountId: self.accountId, liveInputIdentifier: self.liveInputIdentifier)
    }

    public func rotateKeys() async throws(Cloudflare.Failure) -> Cloudflare.StreamLiveInputResponseSingle {
        try await self.contract.accounts.stream.liveInputs.rotateKeys(accountId: self.accountId, liveInputIdentifier: self.liveInputIdentifier)
    }
}

extension Cloudflare.Path.Account.Stream.LiveInput {
    public struct Outputs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let liveInputIdentifier: String
    }
}

extension Cloudflare.Path.Account.Stream.LiveInput {
    public var outputs: Cloudflare.Path.Account.Stream.LiveInput.Outputs { .init(contract: contract, accountId: accountId, liveInputIdentifier: liveInputIdentifier) }
}

extension Cloudflare.Path.Account.Stream.LiveInput.Outputs {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.StreamOutputResponseCollection {
        try await self.contract.accounts.stream.liveInputs.outputs.list(accountId: self.accountId, liveInputIdentifier: self.liveInputIdentifier)
    }

    public func create(streamKey: String, url: String, enabled: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.StreamOutputResponseSingle {
        try await self.contract.accounts.stream.liveInputs.outputs.create(
            accountId: self.accountId,
            liveInputIdentifier: self.liveInputIdentifier,
            CloudflareContracts28.Accounts.Stream.LiveInputs.Outputs.Request.Create(streamKey: streamKey, url: url, enabled: enabled)
        )
    }
}

extension Cloudflare.Path.Account.Stream.LiveInput {
    public struct Output: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let liveInputIdentifier: String
        package let outputIdentifier: String
    }
}

extension Cloudflare.Path.Account.Stream.LiveInput {
    public func output(_ outputIdentifier: String) -> Cloudflare.Path.Account.Stream.LiveInput.Output {
        .init(contract: contract, accountId: accountId, liveInputIdentifier: liveInputIdentifier, outputIdentifier: outputIdentifier)
    }
}

extension Cloudflare.Path.Account.Stream.LiveInput.Output {
    public func replace(enabled: Bool) async throws(Cloudflare.Failure) -> Cloudflare.StreamOutputResponseSingle {
        try await self.contract.accounts.stream.liveInputs.outputs.replace(
            accountId: self.accountId,
            liveInputIdentifier: self.liveInputIdentifier,
            outputIdentifier: self.outputIdentifier,
            CloudflareContracts28.Accounts.Stream.LiveInputs.Outputs.Request.Replace(enabled: enabled)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> JSON {
        try await self.contract.accounts.stream.liveInputs.outputs.delete(accountId: self.accountId, liveInputIdentifier: self.liveInputIdentifier, outputIdentifier: self.outputIdentifier)
    }
}

extension Cloudflare.Path.Account.Stream {
    public struct Watermark: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identifier: String
    }
}

extension Cloudflare.Path.Account.Stream {
    public func watermark(_ identifier: String) -> Cloudflare.Path.Account.Stream.Watermark { .init(contract: contract, accountId: accountId, identifier: identifier) }
}

extension Cloudflare.Path.Account.Stream.Watermark {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.StreamWatermarkResponseSingle {
        try await self.contract.accounts.stream.watermarks.get(accountId: self.accountId, identifier: self.identifier)
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Stream.Watermarks.Reply.Delete {
        try await self.contract.accounts.stream.watermarks.delete(accountId: self.accountId, identifier: self.identifier)
    }
}

extension Cloudflare.Path.Account.Stream {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identifier: String
    }
}

extension Cloudflare.Path.Account.Stream {
    public func callAsFunction(_ identifier: String) -> Cloudflare.Path.Account.Stream.Item { .init(contract: contract, accountId: accountId, identifier: identifier) }
}

extension Cloudflare.Path.Account.Stream.Item {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.StreamVideoResponseSingle { try await self.contract.accounts.stream.get(accountId: self.accountId, identifier: self.identifier) }

    public func update(
        allowedOrigins: [String]? = nil,
        creator: String? = nil,
        maxDurationSeconds: Int64? = nil,
        meta: JSON? = nil,
        publicDetails: CloudflareContracts28.Accounts.Stream.Request.Update.PublicDetails? = nil,
        requireSignedUrls: Bool? = nil,
        scheduledDeletion: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        thumbnailTimestampPct: Double? = nil,
        uid: String? = nil,
        uploadExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.StreamVideoResponseSingle {
        try await self.contract.accounts.stream.update(
            accountId: self.accountId,
            identifier: self.identifier,
            CloudflareContracts28.Accounts.Stream.Request.Update(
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

    public func delete() async throws(Cloudflare.Failure) { try await self.contract.accounts.stream.delete(accountId: self.accountId, identifier: self.identifier) }

    public func token(
        accessRules: [Cloudflare.StreamAccessRules]? = nil,
        downloadable: Bool? = nil,
        exp: Int64? = nil,
        flags: CloudflareContracts28.Accounts.Stream.Request.Token.Flags? = nil,
        id: String? = nil,
        nbf: Int64? = nil,
        pem: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.StreamSignedTokenResponse {
        try await self.contract.accounts.stream.token(
            accountId: self.accountId,
            identifier: self.identifier,
            CloudflareContracts28.Accounts.Stream.Request.Token(accessRules: accessRules, downloadable: downloadable, exp: exp, flags: flags, id: id, nbf: nbf, pem: pem)
        )
    }
}

extension Cloudflare.Path.Account.Stream.Item {
    public struct Audio: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identifier: String
    }
}

extension Cloudflare.Path.Account.Stream.Item {
    public var audio: Cloudflare.Path.Account.Stream.Item.Audio { .init(contract: contract, accountId: accountId, identifier: identifier) }
}

extension Cloudflare.Path.Account.Stream.Item.Audio {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.StreamListAudioTrackResponse {
        try await self.contract.accounts.stream.audio.get(accountId: self.accountId, identifier: self.identifier)
    }
}

extension Cloudflare.Path.Account.Stream.Item.Audio {
    public struct Copy: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identifier: String
    }
}

extension Cloudflare.Path.Account.Stream.Item.Audio {
    public var copy: Cloudflare.Path.Account.Stream.Item.Audio.Copy { .init(contract: contract, accountId: accountId, identifier: identifier) }
}

extension Cloudflare.Path.Account.Stream.Item.Audio.Copy {
    public func create(label: String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) async throws(Cloudflare.Failure) -> Cloudflare.StreamAddAudioTrackResponse {
        try await self.contract.accounts.stream.audio.copy.create(
            accountId: self.accountId,
            identifier: self.identifier,
            CloudflareContracts28.Accounts.Stream.Audio.Copy.Request.Create(label: label, url: url)
        )
    }
}

extension Cloudflare.Path.Account.Stream.Item {
    public struct Captions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identifier: String
    }
}

extension Cloudflare.Path.Account.Stream.Item {
    public var captions: Cloudflare.Path.Account.Stream.Item.Captions { .init(contract: contract, accountId: accountId, identifier: identifier) }
}

extension Cloudflare.Path.Account.Stream.Item.Captions {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.StreamLanguageResponseCollection {
        try await self.contract.accounts.stream.captions.list(accountId: self.accountId, identifier: self.identifier)
    }
}

extension Cloudflare.Path.Account.Stream.Item {
    public struct Downloads: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identifier: String
    }
}

extension Cloudflare.Path.Account.Stream.Item {
    public var downloads: Cloudflare.Path.Account.Stream.Item.Downloads { .init(contract: contract, accountId: accountId, identifier: identifier) }
}

extension Cloudflare.Path.Account.Stream.Item.Downloads {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.StreamDownloadsResponse {
        try await self.contract.accounts.stream.downloads.get(accountId: self.accountId, identifier: self.identifier)
    }

    public func create() async throws(Cloudflare.Failure) -> Cloudflare.StreamDownloadsResponse {
        try await self.contract.accounts.stream.downloads.create(accountId: self.accountId, identifier: self.identifier)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.StreamDeletedResponse {
        try await self.contract.accounts.stream.downloads.delete(accountId: self.accountId, identifier: self.identifier)
    }
}

extension Cloudflare.Path.Account.Stream.Item {
    public struct Embed: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identifier: String
    }
}

extension Cloudflare.Path.Account.Stream.Item {
    public var embed: Cloudflare.Path.Account.Stream.Item.Embed { .init(contract: contract, accountId: accountId, identifier: identifier) }
}

extension Cloudflare.Path.Account.Stream.Item.Embed {
    public func get() async throws(Cloudflare.Failure) -> String { try await self.contract.accounts.stream.embedValue.get(accountId: self.accountId, identifier: self.identifier) }
}

extension Cloudflare.Path.Account.Stream.Item {
    public struct AudioIdentifier: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identifier: String
        package let audioIdentifier: String
    }
}

extension Cloudflare.Path.Account.Stream.Item {
    public func audioIdentifier(_ audioIdentifier: String) -> Cloudflare.Path.Account.Stream.Item.AudioIdentifier {
        .init(contract: contract, accountId: accountId, identifier: identifier, audioIdentifier: audioIdentifier)
    }
}

extension Cloudflare.Path.Account.Stream.Item.AudioIdentifier {
    public func update(default: Bool? = nil, label: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.StreamAddAudioTrackResponse {
        try await self.contract.accounts.stream.audio.update(
            accountId: self.accountId,
            identifier: self.identifier,
            audioIdentifier: self.audioIdentifier,
            CloudflareContracts28.Accounts.Stream.Audio.Request.Update(default: `default`, label: label)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.StreamDeletedResponse {
        try await self.contract.accounts.stream.audio.delete(accountId: self.accountId, identifier: self.identifier, audioIdentifier: self.audioIdentifier)
    }
}

extension Cloudflare.Path.Account.Stream.Item {
    public struct Language: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identifier: String
        package let language: String
    }
}

extension Cloudflare.Path.Account.Stream.Item {
    public func language(_ language: String) -> Cloudflare.Path.Account.Stream.Item.Language { .init(contract: contract, accountId: accountId, identifier: identifier, language: language) }
}

extension Cloudflare.Path.Account.Stream.Item.Language {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.StreamLanguageResponseSingle {
        try await self.contract.accounts.stream.captions.get(accountId: self.accountId, identifier: self.identifier, language: self.language)
    }

    public func replace(file: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamLanguageResponseSingle {
        try await self.contract.accounts.stream.captions.replace(
            accountId: self.accountId,
            identifier: self.identifier,
            language: self.language,
            CloudflareContracts28.Accounts.Stream.Captions.Request.Replace(file: file)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Stream.Captions.Reply.Delete {
        try await self.contract.accounts.stream.captions.delete(accountId: self.accountId, identifier: self.identifier, language: self.language)
    }

    public func generate() async throws(Cloudflare.Failure) -> Cloudflare.StreamLanguageResponseSingle {
        try await self.contract.accounts.stream.captions.generate(accountId: self.accountId, identifier: self.identifier, language: self.language)
    }
}

extension Cloudflare.Path.Account.Stream.Item.Language {
    public struct Vtt: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identifier: String
        package let language: String
    }
}

extension Cloudflare.Path.Account.Stream.Item.Language {
    public var vtt: Cloudflare.Path.Account.Stream.Item.Language.Vtt { .init(contract: contract, accountId: accountId, identifier: identifier, language: language) }
}

extension Cloudflare.Path.Account.Stream.Item.Language.Vtt {
    public func get() async throws(Cloudflare.Failure) -> String {
        try await self.contract.accounts.stream.captions.vtt.get(accountId: self.accountId, identifier: self.identifier, language: self.language)
    }
}

extension Cloudflare.Path.Account.Stream.Item {
    public struct DownloadType: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identifier: String
        package let downloadType: String
    }
}

extension Cloudflare.Path.Account.Stream.Item {
    public func downloadType(_ downloadType: String) -> Cloudflare.Path.Account.Stream.Item.DownloadType {
        .init(contract: contract, accountId: accountId, identifier: identifier, downloadType: downloadType)
    }
}

extension Cloudflare.Path.Account.Stream.Item.DownloadType {
    public func update() async throws(Cloudflare.Failure) -> Cloudflare.StreamDownloadsResponse {
        try await self.contract.accounts.stream.downloads.update(accountId: self.accountId, identifier: self.identifier, downloadType: self.downloadType)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.StreamDeletedResponse {
        try await self.contract.accounts.stream.downloads.delete(accountId: self.accountId, identifier: self.identifier, downloadType: self.downloadType)
    }
}

extension Cloudflare.Path.Account {
    public struct Subscriptions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var subscriptions: Cloudflare.Path.Account.Subscriptions { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Subscriptions {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsAccountSubscriptionResponseCollection {
        try await self.contract.accounts.subscriptions.list(accountId: self.accountId, CloudflareContracts28.Accounts.Subscriptions.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(
        app: CloudflareContracts28.Accounts.Subscriptions.Request.Create.App? = nil,
        componentValues: [Cloudflare.BillSubsComponentValue]? = nil,
        currency: String? = nil,
        currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        frequency: CloudflareContracts28.Accounts.Subscriptions.Request.Create.Frequency? = nil,
        id: String? = nil,
        price: Double? = nil,
        ratePlan: Cloudflare.BillSubsRatePlan? = nil,
        state: CloudflareContracts28.Accounts.Subscriptions.Request.Create.State? = nil,
        zone: CloudflareContracts28.Accounts.Subscriptions.Request.Create.Zone? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsAccountSubscriptionResponseSingle {
        try await self.contract.accounts.subscriptions.create(
            accountId: self.accountId,
            CloudflareContracts28.Accounts.Subscriptions.Request.Create(
                app: app,
                componentValues: componentValues,
                currency: currency,
                currentPeriodEnd: currentPeriodEnd,
                currentPeriodStart: currentPeriodStart,
                frequency: frequency,
                id: id,
                price: price,
                ratePlan: ratePlan,
                state: state,
                zone: zone
            )
        )
    }
}

extension Cloudflare.Path.Account.Subscriptions {
    public struct CancelDowngrade: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Subscriptions {
    public var cancelDowngrade: Cloudflare.Path.Account.Subscriptions.CancelDowngrade { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Subscriptions.CancelDowngrade {
    public func create(subscriptionIds: [String]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsApiResponseSingle? {
        try await self.contract.accounts.subscriptions.cancelDowngrade.create(
            accountId: self.accountId,
            CloudflareContracts28.Accounts.Subscriptions.CancelDowngrade.Request.Create(subscriptionIds: subscriptionIds)
        ).body
    }

    public func createReply(subscriptionIds: [String]? = nil) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Cloudflare.BillSubsApiResponseSingle?> {
        try await self.contract.accounts.subscriptions.cancelDowngrade.create(
            accountId: self.accountId,
            CloudflareContracts28.Accounts.Subscriptions.CancelDowngrade.Request.Create(subscriptionIds: subscriptionIds)
        )
    }
}
