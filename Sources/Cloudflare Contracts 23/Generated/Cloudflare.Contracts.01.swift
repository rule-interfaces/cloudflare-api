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

extension CloudflareContracts23.Accounts.Media {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clip: Clip.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, _ request: CloudflareContracts23.Accounts.Media.Clip.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.StreamClipResponseSingle
        }
    }
}

extension CloudflareContracts23.Accounts.Media.Clip: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Media.Clip.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "media/clip"
        HTTP.Body.json(CloudflareContracts23.Accounts.Media.Clip.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamClipResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamClipResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Media.Clip {
    public enum Request {}
}

extension CloudflareContracts23.Accounts.Media.Clip.Request {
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

extension CloudflareContracts23.Accounts.Media {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Copy: Copy.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ headers: CloudflareContracts23.Accounts.Media.Copy.Request.CreateHeaders,
                _ request: CloudflareContracts23.Accounts.Media.Copy.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.StreamVideoResponseSingle
        }
    }
}

extension CloudflareContracts23.Accounts.Media.Copy: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Media.Copy.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "media/copy"
        HTTP.Header.record(CloudflareContracts23.Accounts.Media.Copy.Request.CreateHeaders.self)
        HTTP.Body.json(CloudflareContracts23.Accounts.Media.Copy.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamVideoResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamVideoResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Media.Copy {
    public enum Request {}
}

extension CloudflareContracts23.Accounts.Media.Copy.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var uploadCreator: String?

        public init(uploadCreator: String? = nil) {
            self.uploadCreator = uploadCreator
        }
    }
}

extension CloudflareContracts23.Accounts.Media.Copy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("allowedOrigins")
        public var allowedOrigins: [String]?
        public var creator: String?
        @Named("encodingMode")
        public var encodingMode: CloudflareContracts23.Accounts.Media.Copy.Request.Create.EncodingMode?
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
            encodingMode: CloudflareContracts23.Accounts.Media.Copy.Request.Create.EncodingMode? = nil,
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

extension CloudflareContracts23.Accounts.Media.Copy.Request.CreateHeaders {
    public static var names: [String] { ["Upload-Creator"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(uploadCreator: values.uploadCreator)
    }

    public var values: Values { .init(uploadCreator: uploadCreator) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts23.Accounts.Media.Copy.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Upload-Creator")
        public var uploadCreator: String?

        public init(uploadCreator: String? = nil) {
            self.uploadCreator = uploadCreator
        }
    }
}

extension CloudflareContracts23.Accounts.Media.Copy.Request.Create.EncodingMode {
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

extension CloudflareContracts23.Accounts.Media.Copy.Request.Create {
    public enum EncodingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case previewFirst
        case other(String)
    }
}

extension CloudflareContracts23.Accounts.Media {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DirectUpload: DirectUpload.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ headers: CloudflareContracts23.Accounts.Media.DirectUpload.Request.CreateHeaders,
                _ request: CloudflareContracts23.Accounts.Media.DirectUpload.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.StreamDirectUploadResponse
        }
    }
}

extension CloudflareContracts23.Accounts.Media.DirectUpload: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Media.DirectUpload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "media/direct_upload"
        HTTP.Header.record(CloudflareContracts23.Accounts.Media.DirectUpload.Request.CreateHeaders.self)
        HTTP.Body.json(CloudflareContracts23.Accounts.Media.DirectUpload.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.StreamDirectUploadResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.StreamDirectUploadResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Media.DirectUpload {
    public enum Request {}
}

extension CloudflareContracts23.Accounts.Media.DirectUpload.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var uploadCreator: String?

        public init(uploadCreator: String? = nil) {
            self.uploadCreator = uploadCreator
        }
    }
}

extension CloudflareContracts23.Accounts.Media.DirectUpload.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("maxDurationSeconds")
        public var maxDurationSeconds: Int64
        @Named("allowedOrigins")
        public var allowedOrigins: [String]?
        public var creator: String?
        @Named("encodingMode")
        public var encodingMode: CloudflareContracts23.Accounts.Media.DirectUpload.Request.Create.EncodingMode?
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
            encodingMode: CloudflareContracts23.Accounts.Media.DirectUpload.Request.Create.EncodingMode? = nil,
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

extension CloudflareContracts23.Accounts.Media.DirectUpload.Request.CreateHeaders {
    public static var names: [String] { ["Upload-Creator"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(uploadCreator: values.uploadCreator)
    }

    public var values: Values { .init(uploadCreator: uploadCreator) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts23.Accounts.Media.DirectUpload.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Upload-Creator")
        public var uploadCreator: String?

        public init(uploadCreator: String? = nil) {
            self.uploadCreator = uploadCreator
        }
    }
}

extension CloudflareContracts23.Accounts.Media.DirectUpload.Request.Create.EncodingMode {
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

extension CloudflareContracts23.Accounts.Media.DirectUpload.Request.Create {
    public enum EncodingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case previewFirst
        case other(String)
    }
}
