public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_4
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts23.Accounts.Media {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Downloads: Downloads.Interface, Sendable {
        public protocol Interface {
            func update(accountId: String, identifier: String, downloadType: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamDownloadsResponse
            func delete(accountId: String, identifier: String, downloadType: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamDeletedResponse
        }
    }
}

extension CloudflareContracts23.Accounts.Media.Downloads: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Media.Downloads.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except(
            "client/v4/accounts/{}/media/live_inputs/{}/disable",
            "client/v4/accounts/{}/media/live_inputs/{}/enable",
            "client/v4/accounts/{}/media/live_inputs/{}/outputs",
            "client/v4/accounts/{}/media/live_inputs/{}/rotate_keys"
        )
        "client/v4/accounts"
        \.accountId
        "media"
        \.identifier
        "downloads"
        \.downloadType
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamDownloadsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamDownloadsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Media.Downloads.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "media"
        \.identifier
        "downloads"
        \.downloadType
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamDeletedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamDeletedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Media: Media.Interface, Sendable {
        public protocol Interface {
            var clip: CloudflareContracts23.Accounts.Media.Clip { get }
            var copy: CloudflareContracts23.Accounts.Media.Copy { get }
            var directUpload: CloudflareContracts23.Accounts.Media.DirectUpload { get }
            var keys: CloudflareContracts23.Accounts.Media.Keys { get }
            var liveInputs: CloudflareContracts23.Accounts.Media.LiveInputs { get }
            var storageUsage: CloudflareContracts23.Accounts.Media.StorageUsage { get }
            var usage: CloudflareContracts23.Accounts.Media.Usage { get }
            var watermarks: CloudflareContracts23.Accounts.Media.Watermarks { get }
            var webhook: CloudflareContracts23.Accounts.Media.Webhook { get }
            var audio: CloudflareContracts23.Accounts.Media.Audio { get }
            var captions: CloudflareContracts23.Accounts.Media.Captions { get }
            var downloads: CloudflareContracts23.Accounts.Media.Downloads { get }
            func list(accountId: String, _ query: CloudflareContracts23.Accounts.Media.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.StreamVideoResponseCollection
            func create(
                accountId: String,
                _ query: CloudflareContracts23.Accounts.Media.Request.CreateQuery,
                _ headers: CloudflareContracts23.Accounts.Media.Request.CreateHeaders
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts23.Accounts.Media.Reply.CreateHeaders, HTTP.Reply.Nothing>
            func get(accountId: String, identifier: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamVideoResponseSingle
            func update(accountId: String, identifier: String, _ request: CloudflareContracts23.Accounts.Media.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.StreamVideoResponseSingle
            func delete(accountId: String, identifier: String) async throws(Cloudflare.Failure)
            func token(accountId: String, identifier: String, _ request: CloudflareContracts23.Accounts.Media.Request.Token) async throws(Cloudflare.Failure) -> Cloudflare.StreamSignedTokenResponse
        }
    }
}

extension CloudflareContracts23.Accounts.Media: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Media.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "media"
        HTTP.Query.form(CloudflareContracts23.Accounts.Media.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamVideoResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamVideoResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Media.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "media"
        HTTP.Query.form(CloudflareContracts23.Accounts.Media.Request.CreateQuery.self)
        HTTP.Header.record(CloudflareContracts23.Accounts.Media.Request.CreateHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts23.Accounts.Media.Reply.CreateHeaders>, HTTP.Reply.Nothing>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts23.Accounts.Media.Reply.CreateHeaders.self), HTTP.Reply.Nothing()), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts23.Accounts.Media.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/accounts/{}/media/keys",
            "client/v4/accounts/{}/media/live_inputs",
            "client/v4/accounts/{}/media/storage-usage",
            "client/v4/accounts/{}/media/usage",
            "client/v4/accounts/{}/media/watermarks",
            "client/v4/accounts/{}/media/webhook"
        )
        "client/v4/accounts"
        \.accountId
        "media"
        \.identifier
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamVideoResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamVideoResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Media.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except(
            "client/v4/accounts/{}/media/clip",
            "client/v4/accounts/{}/media/copy",
            "client/v4/accounts/{}/media/direct_upload",
            "client/v4/accounts/{}/media/keys",
            "client/v4/accounts/{}/media/live_inputs",
            "client/v4/accounts/{}/media/watermarks"
        )
        "client/v4/accounts"
        \.accountId
        "media"
        \.identifier
        HTTP.Body.json(CloudflareContracts23.Accounts.Media.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamVideoResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamVideoResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Media.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("client/v4/accounts/{}/media/webhook")
        "client/v4/accounts"
        \.accountId
        "media"
        \.identifier
    }
}

extension CloudflareContracts23.Accounts.Media.Token: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "media"
        \.identifier
        "token"
        HTTP.Body.json(CloudflareContracts23.Accounts.Media.Request.Token.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamSignedTokenResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamSignedTokenResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Media {
    public enum Request {}
}

extension CloudflareContracts23.Accounts.Media.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: CloudflareContracts23.Accounts.Media.Request.ListQuery.Status?
        public var creator: String?
        public var type: String?
        public var asc: Bool?
        public var videoName: String?
        public var search: String?
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var includeCounts: Bool?
        public var id: String?
        public var name: String?
        public var liveInputId: String?
        public var before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var limit: Int64?

        public init(
            status: CloudflareContracts23.Accounts.Media.Request.ListQuery.Status? = nil,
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
        ) {
            self.status = status
            self.creator = creator
            self.type = type
            self.asc = asc
            self.videoName = videoName
            self.search = search
            self.start = start
            self.end = end
            self.includeCounts = includeCounts
            self.id = id
            self.name = name
            self.liveInputId = liveInputId
            self.before = before
            self.after = after
            self.limit = limit
        }
    }
}

extension CloudflareContracts23.Accounts.Media.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var directUser: Bool?

        public init(directUser: Bool? = nil) {
            self.directUser = directUser
        }
    }
}

extension CloudflareContracts23.Accounts.Media.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var uploadLength: Int64
        public var uploadCreator: String?
        public var uploadMetadata: String?

        public init(uploadLength: Int64, uploadCreator: String? = nil, uploadMetadata: String? = nil) {
            self.uploadLength = uploadLength
            self.uploadCreator = uploadCreator
            self.uploadMetadata = uploadMetadata
        }
    }
}

extension CloudflareContracts23.Accounts.Media.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("allowedOrigins")
        public var allowedOrigins: [String]?
        public var creator: String?
        @Named("maxDurationSeconds")
        public var maxDurationSeconds: Int64?
        public var meta: JSON?
        @Named("publicDetails")
        public var publicDetails: CloudflareContracts23.Accounts.Media.Request.Update.PublicDetails?
        @Named("requireSignedURLs")
        public var requireSignedUrls: Bool?
        @Named("scheduledDeletion")
        public var scheduledDeletion: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("thumbnailTimestampPct")
        public var thumbnailTimestampPct: Double?
        public var uid: String?
        @Named("uploadExpiry")
        public var uploadExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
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
        ) {
            self.allowedOrigins = allowedOrigins
            self.creator = creator
            self.maxDurationSeconds = maxDurationSeconds
            self.meta = meta
            self.publicDetails = publicDetails
            self.requireSignedUrls = requireSignedUrls
            self.scheduledDeletion = scheduledDeletion
            self.thumbnailTimestampPct = thumbnailTimestampPct
            self.uid = uid
            self.uploadExpiry = uploadExpiry
        }
    }
}

extension CloudflareContracts23.Accounts.Media.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Token: Hashable, Sendable, JSON.Coded {
        @Named("accessRules")
        public var accessRules: [Cloudflare.StreamAccessRules]?
        public var downloadable: Bool?
        public var exp: Int64?
        public var flags: CloudflareContracts23.Accounts.Media.Request.Token.Flags?
        public var id: String?
        public var nbf: Int64?
        public var pem: String?

        public init(
            accessRules: [Cloudflare.StreamAccessRules]? = nil,
            downloadable: Bool? = nil,
            exp: Int64? = nil,
            flags: CloudflareContracts23.Accounts.Media.Request.Token.Flags? = nil,
            id: String? = nil,
            nbf: Int64? = nil,
            pem: String? = nil
        ) {
            self.accessRules = accessRules
            self.downloadable = downloadable
            self.exp = exp
            self.flags = flags
            self.id = id
            self.nbf = nbf
            self.pem = pem
        }
    }
}

extension CloudflareContracts23.Accounts.Media {
    public enum Reply {}
}

extension CloudflareContracts23.Accounts.Media.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var location: String?
        public var streamMediaId: String?
        public var tusResumable: String?

        public init(location: String? = nil, streamMediaId: String? = nil, tusResumable: String? = nil) {
            self.location = location
            self.streamMediaId = streamMediaId
            self.tusResumable = tusResumable
        }
    }
}

extension CloudflareContracts23.Accounts.Media.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts23.Accounts.Media.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pendingupload
        case downloading
        case queued
        case inprogress
        case ready
        case error
        case liveInprogress = "live-inprogress"
    }
}

extension CloudflareContracts23.Accounts.Media.Request.CreateHeaders.Values.TusResumable {
    public var description: String { rawValue }
}

extension CloudflareContracts23.Accounts.Media.Request.CreateHeaders.Values {
    public enum TusResumable: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _100 = "1.0.0"
    }
}

extension CloudflareContracts23.Accounts.Media.Request.CreateHeaders {
    public static var names: [String] { ["Tus-Resumable", "Upload-Creator", "Upload-Length", "Upload-Metadata"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(uploadLength: values.uploadLength, uploadCreator: values.uploadCreator, uploadMetadata: values.uploadMetadata)
    }

    public var values: Values { .init(uploadLength: uploadLength, uploadCreator: uploadCreator, uploadMetadata: uploadMetadata) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts23.Accounts.Media.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Tus-Resumable")
        public let tusResumable: CloudflareContracts23.Accounts.Media.Request.CreateHeaders.Values.TusResumable
        @Named("Upload-Length")
        public var uploadLength: Int64
        @Named("Upload-Creator")
        public var uploadCreator: String?
        @Named("Upload-Metadata")
        public var uploadMetadata: String?

        public init(uploadLength: Int64, uploadCreator: String? = nil, uploadMetadata: String? = nil) {
            self.uploadLength = uploadLength
            self.uploadCreator = uploadCreator
            self.uploadMetadata = uploadMetadata
            self.tusResumable = ._100
        }

        private init(tusResumable: CloudflareContracts23.Accounts.Media.Request.CreateHeaders.Values.TusResumable, uploadLength: Int64, uploadCreator: String?, uploadMetadata: String?) {
            self.tusResumable = tusResumable
            self.uploadLength = uploadLength
            self.uploadCreator = uploadCreator
            self.uploadMetadata = uploadMetadata
        }
    }
}

extension CloudflareContracts23.Accounts.Media.Reply.CreateHeaders {
    public static var names: [String] { ["Location", "Stream-Media-ID", "Tus-Resumable"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location, streamMediaId: values.streamMediaId, tusResumable: values.tusResumable)
    }

    public var values: Values { .init(location: location, streamMediaId: streamMediaId, tusResumable: tusResumable) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts23.Accounts.Media.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?
        @Named("Stream-Media-ID")
        public var streamMediaId: String?
        @Named("Tus-Resumable")
        public var tusResumable: String?

        public init(location: String? = nil, streamMediaId: String? = nil, tusResumable: String? = nil) {
            self.location = location
            self.streamMediaId = streamMediaId
            self.tusResumable = tusResumable
        }
    }
}

extension CloudflareContracts23.Accounts.Media.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicDetails: Hashable, Sendable, JSON.Coded {
        public var channelLink: String?
        public var logo: String?
        public var shareLink: String?
        public var title: String?

        public init(channelLink: String? = nil, logo: String? = nil, shareLink: String? = nil, title: String? = nil) {
            self.channelLink = channelLink
            self.logo = logo
            self.shareLink = shareLink
            self.title = title
        }
    }
}

extension CloudflareContracts23.Accounts.Media.Request.Token {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Flags: Hashable, Sendable, JSON.Coded {
        public var original: Bool?

        public init(original: Bool? = nil) {
            self.original = original
        }
    }
}

extension CloudflareContracts23.Accounts.Media.Request.Token: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "accessRules": accessRules as Any,
                "downloadable": downloadable as Any,
                "exp": exp as Any,
                "flags": flags as Any,
                "id": id as Any,
                "nbf": nbf as Any,
                "pem": pem.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
