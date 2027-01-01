public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_7
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts21.Accounts.Images.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Blob: Blob.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, imageId: String) async throws(Cloudflare.Failure) -> [Byte]
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V1.Blob: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Images.V1.Blob.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/images/v1/variants/{}")
        "client/v4/accounts"
        \.accountId
        "images/v1"
        \.imageId
        "blob"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts21.Accounts.Images {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var config: CloudflareContracts21.Accounts.Images.V1.Config { get }
            var directUpload: CloudflareContracts21.Accounts.Images.V1.DirectUpload { get }
            var keys: CloudflareContracts21.Accounts.Images.V1.Keys { get }
            var stats: CloudflareContracts21.Accounts.Images.V1.Stats { get }
            var variants: CloudflareContracts21.Accounts.Images.V1.Variants { get }
            var blob: CloudflareContracts21.Accounts.Images.V1.Blob { get }
            func list(accountId: String, _ query: CloudflareContracts21.Accounts.Images.V1.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImagesListResponse
            func create(accountId: String, _ request: CloudflareContracts21.Accounts.Images.V1.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageResponseSingle
            func get(accountId: String, imageId: String) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageResponseSingle
            func update(accountId: String, imageId: String, _ request: CloudflareContracts21.Accounts.Images.V1.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageResponseSingle
            func delete(accountId: String, imageId: String) async throws(Cloudflare.Failure) -> Cloudflare.ImagesDeletedResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V1: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Images.V1.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "images/v1"
        HTTP.Query.form(CloudflareContracts21.Accounts.Images.V1.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesImagesListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesImagesListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V1.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "images/v1"
        HTTP.Body.multipart(CloudflareContracts21.Accounts.Images.V1.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesImageResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesImageResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V1.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/images/v1/config", "client/v4/accounts/{}/images/v1/keys", "client/v4/accounts/{}/images/v1/stats", "client/v4/accounts/{}/images/v1/variants")
        "client/v4/accounts"
        \.accountId
        "images/v1"
        \.imageId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesImageResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesImageResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V1.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        HTTP.Segments.Except("client/v4/accounts/{}/images/v1/config")
        "client/v4/accounts"
        \.accountId
        "images/v1"
        \.imageId
        HTTP.Body.json(CloudflareContracts21.Accounts.Images.V1.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesImageResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesImageResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V1.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "images/v1"
        \.imageId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesDeletedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesDeletedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V1 {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Images.V1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var creator: String?

        public init(page: Int64? = nil, perPage: Int64? = nil, creator: String? = nil) {
            self.page = page
            self.perPage = perPage
            self.creator = creator
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V1.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File?
        public var creator: String?
        public var id: String?
        public var metadata: Cloudflare.Encoded<JSON>?
        public var requireSignedUrls: Bool?
        public var url: String?

        public init(file: HTTP.Body.Multipart.File? = nil, creator: String? = nil, id: String? = nil, metadata: Cloudflare.Encoded<JSON>? = nil, requireSignedUrls: Bool? = nil, url: String? = nil) {
            self.file = file
            self.creator = creator
            self.id = id
            self.metadata = metadata
            self.requireSignedUrls = requireSignedUrls
            self.url = url
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var creator: String?
        public var metadata: JSON?
        @Named("requireSignedURLs")
        public var requireSignedUrls: Bool?

        public init(creator: String? = nil, metadata: JSON? = nil, requireSignedUrls: Bool? = nil) {
            self.creator = creator
            self.metadata = metadata
            self.requireSignedUrls = requireSignedUrls
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V1.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(file: files["file"]?.first, creator: values.creator, id: values.id, metadata: values.metadata, requireSignedUrls: values.requireSignedUrls, url: values.url)
    }

    public var values: Values { .init(creator: creator, id: id, metadata: metadata, requireSignedUrls: requireSignedUrls, url: url) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = file.map { [$0] }
        return parts
    }

    public static var contentTypes: [String: String] { ["metadata": "application/json"] }
}

extension CloudflareContracts21.Accounts.Images.V1.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var creator: String?
        public var id: String?
        public var metadata: Cloudflare.Encoded<JSON>?
        @Named("requireSignedURLs")
        public var requireSignedUrls: Bool?
        public var url: String?

        public init(creator: String? = nil, id: String? = nil, metadata: Cloudflare.Encoded<JSON>? = nil, requireSignedUrls: Bool? = nil, url: String? = nil) {
            self.creator = creator
            self.id = id
            self.metadata = metadata
            self.requireSignedUrls = requireSignedUrls
            self.url = url
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DirectUpload: DirectUpload.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts21.Accounts.Images.V2.DirectUpload.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageDirectUploadResponseV2
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V2.DirectUpload: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Images.V2.DirectUpload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "images/v2/direct_upload"
        HTTP.Body.multipart(CloudflareContracts21.Accounts.Images.V2.DirectUpload.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesImageDirectUploadResponseV2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesImageDirectUploadResponseV2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V2.DirectUpload {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Images.V2.DirectUpload.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var creator: String?
        public var expiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var metadata: Cloudflare.Encoded<JSON>?
        public var requireSignedUrls: Bool?

        public init(creator: String? = nil, expiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, id: String? = nil, metadata: Cloudflare.Encoded<JSON>? = nil, requireSignedUrls: Bool? = nil) {
            self.creator = creator
            self.expiry = expiry
            self.id = id
            self.metadata = metadata
            self.requireSignedUrls = requireSignedUrls
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V2.DirectUpload.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(creator: values.creator, expiry: values.expiry, id: values.id, metadata: values.metadata, requireSignedUrls: values.requireSignedUrls)
    }

    public var values: Values { .init(creator: creator, expiry: expiry, id: id, metadata: metadata, requireSignedUrls: requireSignedUrls) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }

    public static var contentTypes: [String: String] { ["metadata": "application/json"] }
}

extension CloudflareContracts21.Accounts.Images.V2.DirectUpload.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var creator: String?
        public var expiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var metadata: Cloudflare.Encoded<JSON>?
        @Named("requireSignedURLs")
        public var requireSignedUrls: Bool?

        public init(creator: String? = nil, expiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, id: String? = nil, metadata: Cloudflare.Encoded<JSON>? = nil, requireSignedUrls: Bool? = nil) {
            self.creator = creator
            self.expiry = expiry
            self.id = id
            self.metadata = metadata
            self.requireSignedUrls = requireSignedUrls
        }
    }
}
