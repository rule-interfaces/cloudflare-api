public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snapshot: Snapshot.Interface, Sendable {
        public protocol Interface {
            func replace(
                accountId: String,
                feedId: Int64,
                _ headers: CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Request.ReplaceHeaders,
                _ request: CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Request.Replace
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Reply.ReplaceReply>
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "intel/indicator-feeds"
        \.feedId
        "snapshot"
        HTTP.Header.record(CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Request.ReplaceHeaders.self)
        HTTP.Body.multipart(CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Reply.ReplaceReply>>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Reply.ReplaceReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Request {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {
        public var cfAsyncUpload: String?

        public init(cfAsyncUpload: String? = nil) {
            self.cfAsyncUpload = cfAsyncUpload
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var source: HTTP.Body.Multipart.File?

        public init(source: HTTP.Body.Multipart.File? = nil) {
            self.source = source
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot {
    public enum Reply {}
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Reply {
    public enum ReplaceReply: Hashable, Sendable {
        case ok(Cloudflare.CustomIndicatorFeedsUpdateFeedResponse)
        case accepted(Cloudflare.CustomIndicatorFeedsEnqueueUploadResponse)
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Request.ReplaceHeaders {
    public static var names: [String] { ["Cf-Async-Upload"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfAsyncUpload: values.cfAsyncUpload)
    }

    public var values: Values { .init(cfAsyncUpload: cfAsyncUpload) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Cf-Async-Upload")
        public var cfAsyncUpload: String?

        public init(cfAsyncUpload: String? = nil) {
            self.cfAsyncUpload = cfAsyncUpload
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(source: files["source"]?.first)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["source"] = source.map { [$0] }
        return parts
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Reply.ReplaceReply {
    static var coder: HTTP.Reply.Cases<CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Reply.ReplaceReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(Cloudflare.CustomIndicatorFeedsUpdateFeedResponse.coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(Cloudflare.CustomIndicatorFeedsEnqueueUploadResponse.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Reply.ReplaceReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(Cloudflare.CustomIndicatorFeedsUpdateFeedResponse.coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(Cloudflare.CustomIndicatorFeedsEnqueueUploadResponse.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Uploads: Uploads.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, feedId: Int64, uploadId: Int64) async throws(Cloudflare.Failure) -> Cloudflare.CustomIndicatorFeedsUploadStatusResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Uploads: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Uploads.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "intel/indicator-feeds"
        \.feedId
        "uploads"
        \.uploadId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomIndicatorFeedsUploadStatusResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomIndicatorFeedsUploadStatusResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IndicatorFeeds: IndicatorFeeds.Interface, Sendable {
        public protocol Interface {
            var permissions: CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions { get }
            var data: CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Data { get }
            var download: CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Download { get }
            var snapshot: CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot { get }
            var uploads: CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Uploads { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.CustomIndicatorFeedsIndicatorFeedResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.CustomIndicatorFeedsCreateFeedResponse
            func get(accountId: String, feedId: Int64) async throws(Cloudflare.Failure) -> Cloudflare.CustomIndicatorFeedsIndicatorFeedMetadataResponse
            func replace(
                accountId: String,
                feedId: Int64,
                _ request: CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CustomIndicatorFeedsUpdatePublicFieldResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "intel/indicator-feeds"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomIndicatorFeedsIndicatorFeedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomIndicatorFeedsIndicatorFeedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "intel/indicator-feeds"
        HTTP.Body.json(CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomIndicatorFeedsCreateFeedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomIndicatorFeedsCreateFeedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "intel/indicator-feeds"
        \.feedId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomIndicatorFeedsIndicatorFeedMetadataResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomIndicatorFeedsIndicatorFeedMetadataResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "intel/indicator-feeds"
        \.feedId
        HTTP.Body.json(CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomIndicatorFeedsUpdatePublicFieldResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomIndicatorFeedsUpdatePublicFieldResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?

        public init(description: String? = nil, name: String? = nil) {
            self.description = description
            self.name = name
        }
    }
}

extension CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var isAttributable: Bool?
        public var isDownloadable: Bool?
        public var isPublic: Bool?
        public var name: String?

        public init(description: String? = nil, isAttributable: Bool? = nil, isDownloadable: Bool? = nil, isPublic: Bool? = nil, name: String? = nil) {
            self.description = description
            self.isAttributable = isAttributable
            self.isDownloadable = isDownloadable
            self.isPublic = isPublic
            self.name = name
        }
    }
}
