public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_7
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connectivity: Connectivity.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, sourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitConnectivityCheckResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Connectivity: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Connectivity.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "images/v2/sourcingkit/sources"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "connectivity"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesSourcingkitConnectivityCheckResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesSourcingkitConnectivityCheckResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sources: Sources.Interface, Sendable {
        public protocol Interface {
            var connectivityPrecheck: CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.ConnectivityPrecheck { get }
            var connectivity: CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Connectivity { get }
            func get(
                accountId: String,
                _ query: CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Request.GetAccountIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitSourceListResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitSourceCreateResponse
            func get(accountId: String, sourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitSourceSingleResponse
            func update(
                accountId: String,
                sourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitSourceUpdateResponse
            func delete(accountId: String, sourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.ImagesDeletedResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.GetAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "images/v2/sourcingkit/sources"
        HTTP.Query.form(CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Request.GetAccountIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesSourcingkitSourceListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesSourcingkitSourceListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "images/v2/sourcingkit/sources"
        HTTP.Body.json(CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesSourcingkitSourceCreateResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesSourcingkitSourceCreateResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.GetAccountIdSourceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "images/v2/sourcingkit/sources"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesSourcingkitSourceSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesSourcingkitSourceSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "images/v2/sourcingkit/sources"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesSourcingkitSourceUpdateResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesSourcingkitSourceUpdateResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "images/v2/sourcingkit/sources"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesDeletedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesDeletedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?
        public var name: String?

        public init(offset: Int64? = nil, limit: Int64? = nil, name: String? = nil) {
            self.offset = offset
            self.limit = limit
            self.name = name
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var name: String
        public var secret: JSON
        public var vendor: CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Request.Create.Vendor
        public var account: String?

        public init(bucket: String, name: String, secret: JSON, vendor: CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Request.Create.Vendor, account: String? = nil) {
            self.bucket = bucket
            self.name = name
            self.secret = secret
            self.vendor = vendor
            self.account = account
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Request.Create.Vendor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "s3": .s3
            case "r2": .r2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .s3: "s3"
        case .r2: "r2"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Request.Create {
    public enum Vendor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case s3
        case r2
        case other(String)
    }
}

extension CloudflareContracts21.Accounts.Images.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sourcingkit: Sourcingkit.Interface, Sendable {
        public protocol Interface {
            var migrations: CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations { get }
            var sources: CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources { get }
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Images {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var directUpload: CloudflareContracts21.Accounts.Images.V2.DirectUpload { get }
            var metadata: CloudflareContracts21.Accounts.Images.V2.Metadata { get }
            var sourcingkit: CloudflareContracts21.Accounts.Images.V2.Sourcingkit { get }
            func list(accountId: String, _ query: CloudflareContracts21.Accounts.Images.V2.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImagesListResponseV2
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V2: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Images.V2.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "images/v2"
        HTTP.Query.form(CloudflareContracts21.Accounts.Images.V2.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesImagesListResponseV2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesImagesListResponseV2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V2 {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Images.V2.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var continuationToken: String?
        public var perPage: Int64?
        public var sortOrder: CloudflareContracts21.Accounts.Images.V2.Request.ListQuery.SortOrder?
        public var creator: String?
        @Named("meta.<field>[<operator>]")
        public var metaFieldOperator: String?

        public init(
            continuationToken: String? = nil,
            perPage: Int64? = nil,
            sortOrder: CloudflareContracts21.Accounts.Images.V2.Request.ListQuery.SortOrder? = nil,
            creator: String? = nil,
            metaFieldOperator: String? = nil
        ) {
            self.continuationToken = continuationToken
            self.perPage = perPage
            self.sortOrder = sortOrder
            self.creator = creator
            self.metaFieldOperator = metaFieldOperator
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension CloudflareContracts21.Accounts.Images.V2.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
