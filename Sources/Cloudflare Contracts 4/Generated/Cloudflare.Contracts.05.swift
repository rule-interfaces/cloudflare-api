public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import Cloudflare_Types_7
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Types: Types.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, projectType: String) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Types.Reply.Get
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Types: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Types.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/requests"
        \.projectType
        "types"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Types.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Types.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Types {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Types.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Types.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Types.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Types.Reply.Get.Result {
    @Coded(keys: .snake)
    public struct RequestTypes: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: String
        public var messageTokens: Int64
        public var name: String
        public var requestTokens: Int64
        public var responseTokens: Int64
        public var source: String
        public var category: String?
        public var result: String?

        public init(description: String, id: String, messageTokens: Int64, name: String, requestTokens: Int64, responseTokens: Int64, source: String, category: String? = nil, result: String? = nil) {
            self.description = description
            self.id = id
            self.messageTokens = messageTokens
            self.name = name
            self.requestTokens = requestTokens
            self.responseTokens = responseTokens
            self.source = source
            self.category = category
            self.result = result
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Types.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var projectType: String
        public var requestTypes: [CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Types.Reply.Get.Result.RequestTypes]
        public var total: Double

        public init(projectType: String, requestTypes: [CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Types.Reply.Get.Result.RequestTypes], total: Double) {
            self.projectType = projectType
            self.requestTypes = requestTypes
            self.total = total
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Me: Me.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, projectType: String) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.User.Me.Reply.Get
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.User.Me: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.User.Me.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/requests"
        \.projectType
        "user/me"
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.User.Me {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.User.Me.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var displayName: String?

        public init(id: String, displayName: String? = nil) {
            self.id = id
            self.displayName = displayName
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            var me: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.User.Me { get }
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.User: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, projectType: String, requestId: String) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.List.Reply.Get
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.List: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.List.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/requests"
        \.projectType
        \.requestId
        "assets/list"
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.List {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.List.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var properties: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.List.Reply.Get.Properties
        public var type: String

        public init(properties: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.List.Reply.Get.Properties, type: String) {
            self.properties = properties
            self.type = type
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.List.Reply.Get.Properties.Assets.Items {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var description: Cloudflare.Items
        @Named("contentType")
        public var contentType: Cloudflare.Items
        public var downloadable: Cloudflare.Properties2
        @Named("expiresAt")
        public var expiresAt: Cloudflare.ExpiresAt
        @Named("fileName")
        public var fileName: Cloudflare.Items
        @Named("fileSize")
        public var fileSize: Cloudflare.Items
        public var id: Cloudflare.Items
        public var isCloudflareTeam: Cloudflare.Properties2
        public var metadata: Cloudflare.Metadata5
        public var origin: Cloudflare.Items
        public var state: Cloudflare.Items
        public var tlp: Cloudflare.Tlp
        @Named("uploadedAt")
        public var uploadedAt: Cloudflare.Items
        @Named("uploadedBy")
        public var uploadedBy: Cloudflare.Properties2

        public init(
            description: Cloudflare.Items,
            contentType: Cloudflare.Items,
            downloadable: Cloudflare.Properties2,
            expiresAt: Cloudflare.ExpiresAt,
            fileName: Cloudflare.Items,
            fileSize: Cloudflare.Items,
            id: Cloudflare.Items,
            isCloudflareTeam: Cloudflare.Properties2,
            metadata: Cloudflare.Metadata5,
            origin: Cloudflare.Items,
            state: Cloudflare.Items,
            tlp: Cloudflare.Tlp,
            uploadedAt: Cloudflare.Items,
            uploadedBy: Cloudflare.Properties2
        ) {
            self.description = description
            self.contentType = contentType
            self.downloadable = downloadable
            self.expiresAt = expiresAt
            self.fileName = fileName
            self.fileSize = fileSize
            self.id = id
            self.isCloudflareTeam = isCloudflareTeam
            self.metadata = metadata
            self.origin = origin
            self.state = state
            self.tlp = tlp
            self.uploadedAt = uploadedAt
            self.uploadedBy = uploadedBy
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.List.Reply.Get.Properties.Assets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var properties: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.List.Reply.Get.Properties.Assets.Items.Properties
        public var type: String

        public init(properties: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.List.Reply.Get.Properties.Assets.Items.Properties, type: String) {
            self.properties = properties
            self.type = type
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.List.Reply.Get.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Assets: Hashable, Sendable, JSON.Coded {
        public var items: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.List.Reply.Get.Properties.Assets.Items
        public var type: String

        public init(items: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.List.Reply.Get.Properties.Assets.Items, type: String) {
            self.items = items
            self.type = type
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.List.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var assets: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.List.Reply.Get.Properties.Assets
        public var count: Cloudflare.Items

        public init(assets: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.List.Reply.Get.Properties.Assets, count: Cloudflare.Items) {
            self.assets = assets
            self.count = count
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Abort: Abort.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                projectType: String,
                requestId: String,
                _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort.Reply.Create
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/requests"
        \.projectType
        \.requestId
        "assets/multipart/abort"
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var uploadId: String

        public init(key: String, uploadId: String) {
            self.key = key
            self.uploadId = uploadId
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Messages2]
        public var messages: [Cloudflare.Messages2]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort.Reply.Create.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort.Reply.Create.Success

        public init(errors: [Cloudflare.Messages2], messages: [Cloudflare.Messages2], result: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort.Reply.Create.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Messages2],
            messages: [Cloudflare.Messages2],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort.Reply.Create.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort.Reply.Create.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort.Reply.Create.Result.Aborted {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort.Reply.Create.Result {
    public enum Aborted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort.Reply.Create.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public let aborted: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort.Reply.Create.Result.Aborted

        public init() {
            self.aborted = .`true`
        }

        private init(aborted: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort.Reply.Create.Result.Aborted) {
            self.aborted = aborted
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Abort.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Complete: Complete.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                projectType: String,
                requestId: String,
                _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Reply.Create
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/requests"
        \.projectType
        \.requestId
        "assets/multipart/complete"
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var parts: [CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Request.Create.Parts]
        public var uploadId: String
        public var description: String?
        public var metadata: [String: String]?

        public init(
            key: String,
            parts: [CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Request.Create.Parts],
            uploadId: String,
            description: String? = nil,
            metadata: [String: String]? = nil
        ) {
            self.key = key
            self.parts = parts
            self.uploadId = uploadId
            self.description = description
            self.metadata = metadata
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Messages2]
        public var messages: [Cloudflare.Messages2]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Reply.Create.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Reply.Create.Success

        public init(errors: [Cloudflare.Messages2], messages: [Cloudflare.Messages2], result: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Reply.Create.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Messages2],
            messages: [Cloudflare.Messages2],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Reply.Create.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Reply.Create.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parts: Hashable, Sendable, JSON.Coded {
        public var etag: String
        public var partNumber: Int64

        public init(etag: String, partNumber: Int64) {
            self.etag = etag
            self.partNumber = partNumber
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Reply.Create.Result.Tlp {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Reply.Create.Result {
    public enum Tlp: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clear
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Reply.Create.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("contentType")
        public var contentType: String
        public var downloadable: Bool
        @Named("fileName")
        public var fileName: String
        @Named("fileSize")
        public var fileSize: Double
        public var id: String
        public var isCloudflareTeam: Bool
        public var origin: String
        public var state: String
        public let tlp: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Reply.Create.Result.Tlp
        @Named("uploadedAt")
        public var uploadedAt: String
        @Named("expiresAt")
        public var expiresAt: String?
        public var metadata: [String: String]?

        public init(
            contentType: String,
            downloadable: Bool,
            fileName: String,
            fileSize: Double,
            id: String,
            isCloudflareTeam: Bool,
            origin: String,
            state: String,
            uploadedAt: String,
            expiresAt: String? = nil,
            metadata: [String: String]? = nil
        ) {
            self.contentType = contentType
            self.downloadable = downloadable
            self.fileName = fileName
            self.fileSize = fileSize
            self.id = id
            self.isCloudflareTeam = isCloudflareTeam
            self.origin = origin
            self.state = state
            self.uploadedAt = uploadedAt
            self.expiresAt = expiresAt
            self.metadata = metadata
            self.tlp = .clear
        }

        private init(
            contentType: String,
            downloadable: Bool,
            fileName: String,
            fileSize: Double,
            id: String,
            isCloudflareTeam: Bool,
            origin: String,
            state: String,
            tlp: CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Reply.Create.Result.Tlp,
            uploadedAt: String,
            expiresAt: String?,
            metadata: [String: String]?
        ) {
            self.contentType = contentType
            self.downloadable = downloadable
            self.fileName = fileName
            self.fileSize = fileSize
            self.id = id
            self.isCloudflareTeam = isCloudflareTeam
            self.origin = origin
            self.state = state
            self.tlp = tlp
            self.uploadedAt = uploadedAt
            self.expiresAt = expiresAt
            self.metadata = metadata
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.Requests.Assets.Multipart.Complete.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
