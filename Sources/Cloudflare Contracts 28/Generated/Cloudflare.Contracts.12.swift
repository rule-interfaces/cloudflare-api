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

extension CloudflareContracts28.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stream: Stream.Interface, Sendable {
        public protocol Interface {
            var clip: CloudflareContracts28.Accounts.Stream.Clip { get }
            var copy: CloudflareContracts28.Accounts.Stream.Copy { get }
            var directUpload: CloudflareContracts28.Accounts.Stream.DirectUpload { get }
            var keys: CloudflareContracts28.Accounts.Stream.Keys { get }
            var liveInputs: CloudflareContracts28.Accounts.Stream.LiveInputs { get }
            var storageUsage: CloudflareContracts28.Accounts.Stream.StorageUsage { get }
            var usage: CloudflareContracts28.Accounts.Stream.Usage { get }
            var watermarks: CloudflareContracts28.Accounts.Stream.Watermarks { get }
            var webhook: CloudflareContracts28.Accounts.Stream.Webhook { get }
            var audio: CloudflareContracts28.Accounts.Stream.Audio { get }
            var captions: CloudflareContracts28.Accounts.Stream.Captions { get }
            var downloads: CloudflareContracts28.Accounts.Stream.Downloads { get }
            var embedValue: CloudflareContracts28.Accounts.Stream.EmbedValue { get }
            func list(accountId: String, _ query: CloudflareContracts28.Accounts.Stream.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.StreamVideoResponseCollection
            func create(
                accountId: String,
                _ query: CloudflareContracts28.Accounts.Stream.Request.CreateQuery,
                _ headers: CloudflareContracts28.Accounts.Stream.Request.CreateHeaders
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts28.Accounts.Stream.Reply.CreateHeaders, HTTP.Reply.Nothing>
            func get(accountId: String, identifier: String) async throws(Cloudflare.Failure) -> Cloudflare.StreamVideoResponseSingle
            func update(accountId: String, identifier: String, _ request: CloudflareContracts28.Accounts.Stream.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.StreamVideoResponseSingle
            func delete(accountId: String, identifier: String) async throws(Cloudflare.Failure)
            func token(accountId: String, identifier: String, _ request: CloudflareContracts28.Accounts.Stream.Request.Token) async throws(Cloudflare.Failure) -> Cloudflare.StreamSignedTokenResponse
        }
    }
}

extension CloudflareContracts28.Accounts.Stream: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Stream.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "stream"
        HTTP.Query.form(CloudflareContracts28.Accounts.Stream.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamVideoResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamVideoResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "stream"
        HTTP.Query.form(CloudflareContracts28.Accounts.Stream.Request.CreateQuery.self)
        HTTP.Header.record(CloudflareContracts28.Accounts.Stream.Request.CreateHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts28.Accounts.Stream.Reply.CreateHeaders>, HTTP.Reply.Nothing>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts28.Accounts.Stream.Reply.CreateHeaders.self), HTTP.Reply.Nothing()), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts28.Accounts.Stream.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/accounts/{}/stream/keys",
            "client/v4/accounts/{}/stream/live_inputs",
            "client/v4/accounts/{}/stream/storage-usage",
            "client/v4/accounts/{}/stream/usage",
            "client/v4/accounts/{}/stream/watermarks",
            "client/v4/accounts/{}/stream/webhook"
        )
        "client/v4/accounts"
        \.accountId
        "stream"
        \.identifier
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamVideoResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamVideoResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except(
            "client/v4/accounts/{}/stream/clip",
            "client/v4/accounts/{}/stream/copy",
            "client/v4/accounts/{}/stream/direct_upload",
            "client/v4/accounts/{}/stream/keys",
            "client/v4/accounts/{}/stream/live_inputs",
            "client/v4/accounts/{}/stream/watermarks"
        )
        "client/v4/accounts"
        \.accountId
        "stream"
        \.identifier
        HTTP.Body.json(CloudflareContracts28.Accounts.Stream.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamVideoResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamVideoResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("client/v4/accounts/{}/stream/webhook")
        "client/v4/accounts"
        \.accountId
        "stream"
        \.identifier
    }
}

extension CloudflareContracts28.Accounts.Stream.Token: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "stream"
        \.identifier
        "token"
        HTTP.Body.json(CloudflareContracts28.Accounts.Stream.Request.Token.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamSignedTokenResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamSignedTokenResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Stream.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: CloudflareContracts28.Accounts.Stream.Request.ListQuery.Status?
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

extension CloudflareContracts28.Accounts.Stream.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var directUser: Bool?

        public init(directUser: Bool? = nil) {
            self.directUser = directUser
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.Request {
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

extension CloudflareContracts28.Accounts.Stream.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("allowedOrigins")
        public var allowedOrigins: [String]?
        public var creator: String?
        @Named("maxDurationSeconds")
        public var maxDurationSeconds: Int64?
        public var meta: JSON?
        @Named("publicDetails")
        public var publicDetails: CloudflareContracts28.Accounts.Stream.Request.Update.PublicDetails?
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
            publicDetails: CloudflareContracts28.Accounts.Stream.Request.Update.PublicDetails? = nil,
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

extension CloudflareContracts28.Accounts.Stream.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Token: Hashable, Sendable, JSON.Coded {
        @Named("accessRules")
        public var accessRules: [Cloudflare.StreamAccessRules]?
        public var downloadable: Bool?
        public var exp: Int64?
        public var flags: CloudflareContracts28.Accounts.Stream.Request.Token.Flags?
        public var id: String?
        public var nbf: Int64?
        public var pem: String?

        public init(
            accessRules: [Cloudflare.StreamAccessRules]? = nil,
            downloadable: Bool? = nil,
            exp: Int64? = nil,
            flags: CloudflareContracts28.Accounts.Stream.Request.Token.Flags? = nil,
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

extension CloudflareContracts28.Accounts.Stream {
    public enum Reply {}
}

extension CloudflareContracts28.Accounts.Stream.Reply {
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

extension CloudflareContracts28.Accounts.Stream.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts28.Accounts.Stream.Request.ListQuery {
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

extension CloudflareContracts28.Accounts.Stream.Request.CreateHeaders.Values.TusResumable {
    public var description: String { rawValue }
}

extension CloudflareContracts28.Accounts.Stream.Request.CreateHeaders.Values {
    public enum TusResumable: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _100 = "1.0.0"
    }
}

extension CloudflareContracts28.Accounts.Stream.Request.CreateHeaders {
    public static var names: [String] { ["Tus-Resumable", "Upload-Creator", "Upload-Length", "Upload-Metadata"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(uploadLength: values.uploadLength, uploadCreator: values.uploadCreator, uploadMetadata: values.uploadMetadata)
    }

    public var values: Values { .init(uploadLength: uploadLength, uploadCreator: uploadCreator, uploadMetadata: uploadMetadata) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts28.Accounts.Stream.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Tus-Resumable")
        public let tusResumable: CloudflareContracts28.Accounts.Stream.Request.CreateHeaders.Values.TusResumable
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

        private init(tusResumable: CloudflareContracts28.Accounts.Stream.Request.CreateHeaders.Values.TusResumable, uploadLength: Int64, uploadCreator: String?, uploadMetadata: String?) {
            self.tusResumable = tusResumable
            self.uploadLength = uploadLength
            self.uploadCreator = uploadCreator
            self.uploadMetadata = uploadMetadata
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.Reply.CreateHeaders {
    public static var names: [String] { ["Location", "Stream-Media-ID", "Tus-Resumable"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location, streamMediaId: values.streamMediaId, tusResumable: values.tusResumable)
    }

    public var values: Values { .init(location: location, streamMediaId: streamMediaId, tusResumable: tusResumable) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts28.Accounts.Stream.Reply.CreateHeaders {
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

extension CloudflareContracts28.Accounts.Stream.Request.Update {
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

extension CloudflareContracts28.Accounts.Stream.Request.Token {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Flags: Hashable, Sendable, JSON.Coded {
        public var original: Bool?

        public init(original: Bool? = nil) {
            self.original = original
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.Request.Token: Swift.CustomReflectable {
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
