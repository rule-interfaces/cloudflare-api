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

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Migrations: Migrations.Interface, Sendable {
        public protocol Interface {
            var lifecycle: CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Lifecycle { get }
            var logs: CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Logs { get }
            func get(
                accountId: String,
                _ query: CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Request.GetAccountIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitMigrationListResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitMigrationCreateResponse
            func get(accountId: String, migrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitMigrationSingleResponse
            func delete(accountId: String, migrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.ImagesDeletedResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.GetAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "images/v2/sourcingkit/migrations"
        HTTP.Query.form(CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Request.GetAccountIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesSourcingkitMigrationListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesSourcingkitMigrationListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "images/v2/sourcingkit/migrations"
        HTTP.Body.json(CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesSourcingkitMigrationCreateResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesSourcingkitMigrationCreateResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.GetAccountIdMigrationId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "images/v2/sourcingkit/migrations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesSourcingkitMigrationSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesSourcingkitMigrationSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "images/v2/sourcingkit/migrations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesDeletedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesDeletedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?

        public init(offset: Int64? = nil, limit: Int64? = nil) {
            self.offset = offset
            self.limit = limit
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("sourceId")
        public var sourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("conflictBehaviour")
        public var conflictBehaviour: CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Request.Create.ConflictBehaviour?
        @Named("excludedContentTypes")
        public var excludedContentTypes: [CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Request.Create.ExcludedContentTypes]?
        @Named("pathPrefix")
        public var pathPrefix: String?
        @Named("rootDirectory")
        public var rootDirectory: String?

        public init(
            sourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            conflictBehaviour: CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Request.Create.ConflictBehaviour? = nil,
            excludedContentTypes: [CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Request.Create.ExcludedContentTypes]? = nil,
            pathPrefix: String? = nil,
            rootDirectory: String? = nil
        ) {
            self.sourceId = sourceId
            self.conflictBehaviour = conflictBehaviour
            self.excludedContentTypes = excludedContentTypes
            self.pathPrefix = pathPrefix
            self.rootDirectory = rootDirectory
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Request.Create.ConflictBehaviour {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "skip": .skip
            case "overwrite": .overwrite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .skip: "skip"
        case .overwrite: "overwrite"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Request.Create.ExcludedContentTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "image/jpeg": .imageJpeg
            case "image/png": .imagePng
            case "image/webp": .imageWebp
            case "image/gif": .imageGif
            case "image/avif": .imageAvif
            case "image/heic": .imageHeic
            case "image/svg+xml": .imageSvgXml
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .imageJpeg: "image/jpeg"
        case .imagePng: "image/png"
        case .imageWebp: "image/webp"
        case .imageGif: "image/gif"
        case .imageAvif: "image/avif"
        case .imageHeic: "image/heic"
        case .imageSvgXml: "image/svg+xml"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Request.Create {
    public enum ConflictBehaviour: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skip
        case overwrite
        case other(String)
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Request.Create {
    public enum ExcludedContentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case imageJpeg
        case imagePng
        case imageWebp
        case imageGif
        case imageAvif
        case imageHeic
        case imageSvgXml
        case other(String)
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConnectivityPrecheck: ConnectivityPrecheck.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.ConnectivityPrecheck.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitConnectivityCheckResponse
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.ConnectivityPrecheck: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.ConnectivityPrecheck.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "images/v2/sourcingkit/sources/connectivity-precheck"
        HTTP.Body.json(CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.ConnectivityPrecheck.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ImagesSourcingkitConnectivityCheckResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ImagesSourcingkitConnectivityCheckResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.ConnectivityPrecheck {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.ConnectivityPrecheck.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var secret: JSON
        public var vendor: CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.ConnectivityPrecheck.Request.Create.Vendor
        public var account: String?
        public var region: String?

        public init(
            bucket: String,
            secret: JSON,
            vendor: CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.ConnectivityPrecheck.Request.Create.Vendor,
            account: String? = nil,
            region: String? = nil
        ) {
            self.bucket = bucket
            self.secret = secret
            self.vendor = vendor
            self.account = account
            self.region = region
        }
    }
}

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.ConnectivityPrecheck.Request.Create.Vendor {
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

extension CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.ConnectivityPrecheck.Request.Create {
    public enum Vendor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case s3
        case r2
        case other(String)
    }
}
