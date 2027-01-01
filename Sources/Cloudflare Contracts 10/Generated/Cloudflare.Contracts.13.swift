public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts10.Accounts.Workers.Workers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            var latest: CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest { get }
            func list(
                accountId: String,
                workerId: String,
                _ query: CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.List
            func create(
                accountId: String,
                workerId: String,
                _ query: CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.CreateQuery,
                _ request: CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.Create
            func get(
                accountId: String,
                workerId: String,
                versionId: String,
                _ query: CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.Get
            func delete(accountId: String, workerId: String, versionId: String) async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseCommon
            func profile(
                accountId: String,
                workerId: String,
                versionId: String,
                _ request: CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Profile
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.ProfileHeaders, [Byte]>
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions: HTTP.Interface {}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        \.workerId
        "versions"
        HTTP.Query.form(CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        \.workerId
        "versions"
        HTTP.Query.form(CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.CreateQuery.self)
        HTTP.Body.json(CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/workers/workers/{}/versions/latest")
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        \.workerId
        "versions"
        \.versionId
        HTTP.Query.form(CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        \.workerId
        "versions"
        \.versionId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Profile: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        \.workerId
        "versions"
        \.versionId
        "profile"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/protobuf"))
        HTTP.Body.json(CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Profile.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.ProfileHeaders>, HTTP.Reply.Octets>,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.ProfileHeaders.self), HTTP.Reply.Octets(type: "application", subtype: "protobuf")),
            or: Cloudflare.Failure.refusal
        )
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var deploy: Bool?

        public init(deploy: Bool? = nil) {
            self.deploy = deploy
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var number: Int64
        public var urls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]
        public var annotations: CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Create.Annotations?
        public var assets: CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Create.Assets?
        public var authorEmail: Coder::Coder.Text<Email::Email.Address>?
        public var authorId: String?
        public var bindings: [Cloudflare.WorkersBindingItem]?
        public var cacheOptions: Cloudflare.WorkersCacheOptions?
        public var compatibilityDate: String?
        public var compatibilityFlags: [String]?
        public var containers: [Cloudflare.WorkersContainerItem]?
        public var env: [String: Cloudflare.WorkersEnvBindingItem]?
        public var exports: [String: Cloudflare.WorkersExportConfig]?
        public var exportsReconciliation: Cloudflare.WorkersExportsReconciliationResult?
        public var limits: Cloudflare.Limits2?
        public var mainModule: String?
        public var migrationTag: String?
        public var migrations: CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Create.Migrations?
        public var modules: [Cloudflare.Modules]?
        public var packageDependencies: [Cloudflare.PackageDependencies]?
        public var placement: Cloudflare.WorkersPlacementInfoNoStatus?
        public var source: String?
        public var startupTimeMs: Int64?
        public var usageModel: CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Create.UsageModel?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            number: Int64,
            urls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>],
            annotations: CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Create.Annotations? = nil,
            assets: CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Create.Assets? = nil,
            authorEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
            authorId: String? = nil,
            bindings: [Cloudflare.WorkersBindingItem]? = nil,
            cacheOptions: Cloudflare.WorkersCacheOptions? = nil,
            compatibilityDate: String? = nil,
            compatibilityFlags: [String]? = nil,
            containers: [Cloudflare.WorkersContainerItem]? = nil,
            env: [String: Cloudflare.WorkersEnvBindingItem]? = nil,
            exports: [String: Cloudflare.WorkersExportConfig]? = nil,
            exportsReconciliation: Cloudflare.WorkersExportsReconciliationResult? = nil,
            limits: Cloudflare.Limits2? = nil,
            mainModule: String? = nil,
            migrationTag: String? = nil,
            migrations: CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Create.Migrations? = nil,
            modules: [Cloudflare.Modules]? = nil,
            packageDependencies: [Cloudflare.PackageDependencies]? = nil,
            placement: Cloudflare.WorkersPlacementInfoNoStatus? = nil,
            source: String? = nil,
            startupTimeMs: Int64? = nil,
            usageModel: CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Create.UsageModel? = nil
        ) {
            self.createdOn = createdOn
            self.id = id
            self.number = number
            self.urls = urls
            self.annotations = annotations
            self.assets = assets
            self.authorEmail = authorEmail
            self.authorId = authorId
            self.bindings = bindings
            self.cacheOptions = cacheOptions
            self.compatibilityDate = compatibilityDate
            self.compatibilityFlags = compatibilityFlags
            self.containers = containers
            self.env = env
            self.exports = exports
            self.exportsReconciliation = exportsReconciliation
            self.limits = limits
            self.mainModule = mainModule
            self.migrationTag = migrationTag
            self.migrations = migrations
            self.modules = modules
            self.packageDependencies = packageDependencies
            self.placement = placement
            self.source = source
            self.startupTimeMs = startupTimeMs
            self.usageModel = usageModel
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var include: CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.GetQuery.Include?

        public init(include: CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.GetQuery.Include? = nil) {
            self.include = include
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Profile: Hashable, Sendable, JSON.Coded {
        public var durationMs: Int32
        public var actorId: String?
        public var namespaceId: String?
        public var profileType: CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Profile.ProfileType?

        public init(durationMs: Int32, actorId: String? = nil, namespaceId: String? = nil, profileType: CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Profile.ProfileType? = nil) {
            self.durationMs = durationMs
            self.actorId = actorId
            self.namespaceId = namespaceId
            self.profileType = profileType
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions {
    public enum Reply {}
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.List.Success
        public var result: [Cloudflare.WorkersVersion]
        public var resultInfo: Cloudflare.ResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.WorkersVersion], resultInfo: Cloudflare.ResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.List.Success,
            result: [Cloudflare.WorkersVersion],
            resultInfo: Cloudflare.ResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.Create.Success
        public var result: Cloudflare.WorkersVersion

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersVersion) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.Create.Success,
            result: Cloudflare.WorkersVersion
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.Get.Success
        public var result: Cloudflare.WorkersVersion

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersVersion) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.Get.Success,
            result: Cloudflare.WorkersVersion
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply {
    public struct ProfileHeaders: Hashable, HTTP.Header.Record {
        public var contentDisposition: String?
        public var contentEncoding: String?

        public init(contentDisposition: String? = nil, contentEncoding: String? = nil) {
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.List.Success {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Create.Assets: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "config": config as Any,
                "jwt": jwt.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Create.Migrations {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .workersSingleStepMigrations(try Cloudflare.WorkersSingleStepMigrations.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .workersMultipleStepMigrations(try Cloudflare.WorkersMultipleStepMigrations.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workersSingleStepMigrations(let value): try Cloudflare.WorkersSingleStepMigrations.coder.json(value)
                case .workersMultipleStepMigrations(let value): try Cloudflare.WorkersMultipleStepMigrations.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Create.UsageModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "bundled": .bundled
            case "unbound": .unbound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .bundled: "bundled"
        case .unbound: "unbound"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Annotations: Hashable, Sendable, JSON.Coded {
        @Named("workers/message")
        public var workersMessage: String?
        @Named("workers/tag")
        public var workersTag: String?
        @Named("workers/triggered_by")
        public var workersTriggeredBy: String?

        public init(workersMessage: String? = nil, workersTag: String? = nil, workersTriggeredBy: String? = nil) {
            self.workersMessage = workersMessage
            self.workersTag = workersTag
            self.workersTriggeredBy = workersTriggeredBy
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Assets: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.Config4?
        public var jwt: String?

        public init(config: Cloudflare.Config4? = nil, jwt: String? = nil) {
            self.config = config
            self.jwt = jwt
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Create {
    public enum Migrations: Hashable, Sendable, JSON.Coded {
        indirect case workersSingleStepMigrations(Cloudflare.WorkersSingleStepMigrations)
        indirect case workersMultipleStepMigrations(Cloudflare.WorkersMultipleStepMigrations)
        case other(JSON)
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Create {
    public enum UsageModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case bundled
        case unbound
        case other(String)
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.Create.Success {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.GetQuery.Include {
    public var description: String { rawValue }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.GetQuery {
    public enum Include: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case modules
        case modulesSourcemaps = "modules,sourcemaps"
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.Get.Success {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Profile.ProfileType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cpu": .cpu
            case "heap": .heap
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cpu: "cpu"
        case .heap: "heap"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Profile {
    public enum ProfileType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cpu
        case heap
        case other(String)
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.ProfileHeaders {
    public static var names: [String] { ["Content-Disposition", "Content-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentDisposition: values.contentDisposition, contentEncoding: values.contentEncoding)
    }

    public var values: Values { .init(contentDisposition: contentDisposition, contentEncoding: contentEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.ProfileHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Disposition")
        public var contentDisposition: String?
        @Named("Content-Encoding")
        public var contentEncoding: String?

        public init(contentDisposition: String? = nil, contentEncoding: String? = nil) {
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
        }
    }
}
