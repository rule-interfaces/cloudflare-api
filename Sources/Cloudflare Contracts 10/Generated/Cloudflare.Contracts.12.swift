public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_3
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
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts10.Accounts.Workers.Workers.Versions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Latest: Latest.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                workerId: String,
                _ query: CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Reply.Get
            func update(
                accountId: String,
                workerId: String,
                _ query: CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.UpdateQuery,
                _ request: CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Reply.Update
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest: HTTP.Interface {}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        \.workerId
        "versions/latest"
        HTTP.Query.form(CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "workers/workers"
        \.workerId
        "versions/latest"
        HTTP.Query.form(CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.UpdateQuery.self)
        HTTP.Body.json(CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var include: CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.GetQuery.Include?

        public init(include: CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.GetQuery.Include? = nil) {
            self.include = include
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var deploy: Bool?

        public init(deploy: Bool? = nil) {
            self.deploy = deploy
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var number: Int64
        public var urls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]
        public var annotations: CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.Update.Annotations?
        public var assets: CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.Update.Assets?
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
        public var migrations: CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.Update.Migrations?
        public var modules: [Cloudflare.Modules]?
        public var packageDependencies: [Cloudflare.PackageDependencies]?
        public var placement: Cloudflare.WorkersPlacementInfoNoStatus?
        public var source: String?
        public var startupTimeMs: Int64?
        public var usageModel: CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.Update.UsageModel?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            number: Int64,
            urls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>],
            annotations: CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.Update.Annotations? = nil,
            assets: CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.Update.Assets? = nil,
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
            migrations: CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.Update.Migrations? = nil,
            modules: [Cloudflare.Modules]? = nil,
            packageDependencies: [Cloudflare.PackageDependencies]? = nil,
            placement: Cloudflare.WorkersPlacementInfoNoStatus? = nil,
            source: String? = nil,
            startupTimeMs: Int64? = nil,
            usageModel: CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.Update.UsageModel? = nil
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

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest {
    public enum Reply {}
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Reply.Get.Success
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
            success: CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Reply.Get.Success,
            result: Cloudflare.WorkersVersion
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Reply.Update.Success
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
            success: CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Reply.Update.Success,
            result: Cloudflare.WorkersVersion
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.GetQuery.Include {
    public var description: String { rawValue }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.GetQuery {
    public enum Include: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case modules
        case modulesSourcemaps = "modules,sourcemaps"
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Reply.Get.Success {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.Update.Assets: Swift.CustomReflectable {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.Update.Migrations {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.Update.UsageModel {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.Update {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.Update {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.Update {
    public enum Migrations: Hashable, Sendable, JSON.Coded {
        indirect case workersSingleStepMigrations(Cloudflare.WorkersSingleStepMigrations)
        indirect case workersMultipleStepMigrations(Cloudflare.WorkersMultipleStepMigrations)
        case other(JSON)
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.Update {
    public enum UsageModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case bundled
        case unbound
        case other(String)
    }
}

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Reply.Update.Success {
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

extension CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
