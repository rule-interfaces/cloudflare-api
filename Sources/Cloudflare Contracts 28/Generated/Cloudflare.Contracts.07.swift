public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_4
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CloudflareContracts28.Accounts.Storage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Kv: Kv.Interface, Sendable {
        public protocol Interface {
            var namespaces: CloudflareContracts28.Accounts.Storage.Kv.Namespaces { get }
        }
    }
}

extension CloudflareContracts28.Accounts.Storage.Kv: HTTP.Interface {}

extension CloudflareContracts28.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Storage: Storage.Interface, Sendable {
        public protocol Interface {
            var kv: CloudflareContracts28.Accounts.Storage.Kv { get }
        }
    }
}

extension CloudflareContracts28.Accounts.Storage: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clip: Clip.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, _ request: CloudflareContracts28.Accounts.Stream.Clip.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.StreamClipResponseSingle
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.Clip: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Stream.Clip.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "stream/clip"
        HTTP.Body.json(CloudflareContracts28.Accounts.Stream.Clip.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamClipResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamClipResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Clip {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Stream.Clip.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("clippedFromVideoUID")
        public var clippedFromVideoUid: String
        @Named("endTimeSeconds")
        public var endTimeSeconds: Int64
        @Named("startTimeSeconds")
        public var startTimeSeconds: Int64
        @Named("allowedOrigins")
        public var allowedOrigins: [String]?
        public var creator: String?
        public var input: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var meta: JSON?
        public var name: String?
        @Named("requireSignedURLs")
        public var requireSignedUrls: Bool?
        @Named("scheduledDeletion")
        public var scheduledDeletion: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("thumbnailTimestampPct")
        public var thumbnailTimestampPct: Double?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var watermark: Cloudflare.StreamWatermarkAtUpload?

        public init(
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
        ) {
            self.clippedFromVideoUid = clippedFromVideoUid
            self.endTimeSeconds = endTimeSeconds
            self.startTimeSeconds = startTimeSeconds
            self.allowedOrigins = allowedOrigins
            self.creator = creator
            self.input = input
            self.meta = meta
            self.name = name
            self.requireSignedUrls = requireSignedUrls
            self.scheduledDeletion = scheduledDeletion
            self.thumbnailTimestampPct = thumbnailTimestampPct
            self.url = url
            self.watermark = watermark
        }
    }
}

extension CloudflareContracts28.Accounts.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Copy: Copy.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ headers: CloudflareContracts28.Accounts.Stream.Copy.Request.CreateHeaders,
                _ request: CloudflareContracts28.Accounts.Stream.Copy.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.StreamVideoResponseSingle
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.Copy: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Stream.Copy.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "stream/copy"
        HTTP.Header.record(CloudflareContracts28.Accounts.Stream.Copy.Request.CreateHeaders.self)
        HTTP.Body.json(CloudflareContracts28.Accounts.Stream.Copy.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamVideoResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamVideoResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.Copy {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Stream.Copy.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var uploadCreator: String?

        public init(uploadCreator: String? = nil) {
            self.uploadCreator = uploadCreator
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.Copy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("allowedOrigins")
        public var allowedOrigins: [String]?
        public var creator: String?
        @Named("encodingMode")
        public var encodingMode: CloudflareContracts28.Accounts.Stream.Copy.Request.Create.EncodingMode?
        public var input: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var meta: JSON?
        public var name: String?
        @Named("requireSignedURLs")
        public var requireSignedUrls: Bool?
        @Named("scheduledDeletion")
        public var scheduledDeletion: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("thumbnailTimestampPct")
        public var thumbnailTimestampPct: Double?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var watermark: Cloudflare.StreamWatermarkAtUpload?

        public init(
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
            watermark: Cloudflare.StreamWatermarkAtUpload? = nil
        ) {
            self.allowedOrigins = allowedOrigins
            self.creator = creator
            self.encodingMode = encodingMode
            self.input = input
            self.meta = meta
            self.name = name
            self.requireSignedUrls = requireSignedUrls
            self.scheduledDeletion = scheduledDeletion
            self.thumbnailTimestampPct = thumbnailTimestampPct
            self.url = url
            self.watermark = watermark
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.Copy.Request.CreateHeaders {
    public static var names: [String] { ["Upload-Creator"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(uploadCreator: values.uploadCreator)
    }

    public var values: Values { .init(uploadCreator: uploadCreator) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts28.Accounts.Stream.Copy.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Upload-Creator")
        public var uploadCreator: String?

        public init(uploadCreator: String? = nil) {
            self.uploadCreator = uploadCreator
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.Copy.Request.Create.EncodingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "previewFirst": .previewFirst
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .previewFirst: "previewFirst"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.Copy.Request.Create {
    public enum EncodingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case previewFirst
        case other(String)
    }
}

extension CloudflareContracts28.Accounts.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DirectUpload: DirectUpload.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ headers: CloudflareContracts28.Accounts.Stream.DirectUpload.Request.CreateHeaders,
                _ request: CloudflareContracts28.Accounts.Stream.DirectUpload.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.StreamDirectUploadResponse
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.DirectUpload: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Stream.DirectUpload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "stream/direct_upload"
        HTTP.Header.record(CloudflareContracts28.Accounts.Stream.DirectUpload.Request.CreateHeaders.self)
        HTTP.Body.json(CloudflareContracts28.Accounts.Stream.DirectUpload.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamDirectUploadResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamDirectUploadResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Stream.DirectUpload {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Stream.DirectUpload.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var uploadCreator: String?

        public init(uploadCreator: String? = nil) {
            self.uploadCreator = uploadCreator
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.DirectUpload.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("maxDurationSeconds")
        public var maxDurationSeconds: Int64
        @Named("allowedOrigins")
        public var allowedOrigins: [String]?
        public var creator: String?
        @Named("encodingMode")
        public var encodingMode: CloudflareContracts28.Accounts.Stream.DirectUpload.Request.Create.EncodingMode?
        public var expiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var meta: JSON?
        @Named("requireSignedURLs")
        public var requireSignedUrls: Bool?
        @Named("scheduledDeletion")
        public var scheduledDeletion: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("thumbnailTimestampPct")
        public var thumbnailTimestampPct: Double?
        public var watermark: Cloudflare.StreamWatermarkAtUpload?

        public init(
            maxDurationSeconds: Int64,
            allowedOrigins: [String]? = nil,
            creator: String? = nil,
            encodingMode: CloudflareContracts28.Accounts.Stream.DirectUpload.Request.Create.EncodingMode? = nil,
            expiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            meta: JSON? = nil,
            requireSignedUrls: Bool? = nil,
            scheduledDeletion: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            thumbnailTimestampPct: Double? = nil,
            watermark: Cloudflare.StreamWatermarkAtUpload? = nil
        ) {
            self.maxDurationSeconds = maxDurationSeconds
            self.allowedOrigins = allowedOrigins
            self.creator = creator
            self.encodingMode = encodingMode
            self.expiry = expiry
            self.meta = meta
            self.requireSignedUrls = requireSignedUrls
            self.scheduledDeletion = scheduledDeletion
            self.thumbnailTimestampPct = thumbnailTimestampPct
            self.watermark = watermark
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.DirectUpload.Request.CreateHeaders {
    public static var names: [String] { ["Upload-Creator"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(uploadCreator: values.uploadCreator)
    }

    public var values: Values { .init(uploadCreator: uploadCreator) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts28.Accounts.Stream.DirectUpload.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Upload-Creator")
        public var uploadCreator: String?

        public init(uploadCreator: String? = nil) {
            self.uploadCreator = uploadCreator
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.DirectUpload.Request.Create.EncodingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "previewFirst": .previewFirst
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .previewFirst: "previewFirst"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts28.Accounts.Stream.DirectUpload.Request.Create {
    public enum EncodingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case previewFirst
        case other(String)
    }
}
