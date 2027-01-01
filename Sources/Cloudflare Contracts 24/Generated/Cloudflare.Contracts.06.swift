public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts24.Accounts.Pages.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Source: Source.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                projectName: String,
                _ request: CloudflareContracts24.Accounts.Pages.Projects.Source.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Source.Reply.Create
            func delete(accountId: String, projectName: String) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Source.Reply.Delete
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Source: HTTP.Interface {}

extension CloudflareContracts24.Accounts.Pages.Projects.Source.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "pages/projects"
        \.projectName
        "source"
        HTTP.Body.json(CloudflareContracts24.Accounts.Pages.Projects.Source.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pages.Projects.Source.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pages.Projects.Source.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Source.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "pages/projects"
        \.projectName
        "source"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pages.Projects.Source.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pages.Projects.Source.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Source {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.Pages.Projects.Source.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var config: CloudflareContracts24.Accounts.Pages.Projects.Source.Request.Create.Config
        public var type: CloudflareContracts24.Accounts.Pages.Projects.Source.Request.Create.TypeValue

        public init(config: CloudflareContracts24.Accounts.Pages.Projects.Source.Request.Create.Config, type: CloudflareContracts24.Accounts.Pages.Projects.Source.Request.Create.TypeValue) {
            self.config = config
            self.type = type
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Source {
    public enum Reply {}
}

extension CloudflareContracts24.Accounts.Pages.Projects.Source.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts24.Accounts.Pages.Projects.Source.Reply.Create.Success
        public var result: Cloudflare.PagesProject

        @inline(never)
        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.PagesProject) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts24.Accounts.Pages.Projects.Source.Reply.Create.Success,
            result: Cloudflare.PagesProject
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Source.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts24.Accounts.Pages.Projects.Source.Reply.Delete.Success
        public var result: Cloudflare.PagesProject

        @inline(never)
        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.PagesProject) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts24.Accounts.Pages.Projects.Source.Reply.Delete.Success,
            result: Cloudflare.PagesProject
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Source.Request.Create.Config.PreviewDeploymentSetting {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "none": .none
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .none: "none"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Source.Request.Create.Config {
    public enum PreviewDeploymentSetting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case none
        case custom
        case other(String)
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Source.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "github": .github
            case "gitlab": .gitlab
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .github: "github"
        case .gitlab: "gitlab"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Source.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var deploymentsEnabled: Bool
        public var owner: String
        public var ownerId: String
        public var pathExcludes: [String]
        public var pathIncludes: [String]
        public var prCommentsEnabled: Bool
        public var previewBranchExcludes: [String]
        public var previewBranchIncludes: [String]
        public var previewDeploymentSetting: CloudflareContracts24.Accounts.Pages.Projects.Source.Request.Create.Config.PreviewDeploymentSetting
        public var productionBranch: String
        public var productionDeploymentsEnabled: Bool
        public var repoId: String
        public var repoName: String

        public init(
            deploymentsEnabled: Bool,
            owner: String,
            ownerId: String,
            pathExcludes: [String],
            pathIncludes: [String],
            prCommentsEnabled: Bool,
            previewBranchExcludes: [String],
            previewBranchIncludes: [String],
            previewDeploymentSetting: CloudflareContracts24.Accounts.Pages.Projects.Source.Request.Create.Config.PreviewDeploymentSetting,
            productionBranch: String,
            productionDeploymentsEnabled: Bool,
            repoId: String,
            repoName: String
        ) {
            self.deploymentsEnabled = deploymentsEnabled
            self.owner = owner
            self.ownerId = ownerId
            self.pathExcludes = pathExcludes
            self.pathIncludes = pathIncludes
            self.prCommentsEnabled = prCommentsEnabled
            self.previewBranchExcludes = previewBranchExcludes
            self.previewBranchIncludes = previewBranchIncludes
            self.previewDeploymentSetting = previewDeploymentSetting
            self.productionBranch = productionBranch
            self.productionDeploymentsEnabled = productionDeploymentsEnabled
            self.repoId = repoId
            self.repoName = repoName
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Source.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case github
        case gitlab
        case other(String)
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Source.Reply.Create.Success {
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

extension CloudflareContracts24.Accounts.Pages.Projects.Source.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Source.Reply.Delete.Success {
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

extension CloudflareContracts24.Accounts.Pages.Projects.Source.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UploadToken: UploadToken.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, projectName: String) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.UploadToken.Reply.Get
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.UploadToken: HTTP.Interface {}

extension CloudflareContracts24.Accounts.Pages.Projects.UploadToken.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pages/projects"
        \.projectName
        "upload-token"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pages.Projects.UploadToken.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pages.Projects.UploadToken.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.UploadToken {
    public enum Reply {}
}

extension CloudflareContracts24.Accounts.Pages.Projects.UploadToken.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts24.Accounts.Pages.Projects.UploadToken.Reply.Get.Success
        public var result: Cloudflare.PagesPagesUploadTokenResponse

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.PagesPagesUploadTokenResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts24.Accounts.Pages.Projects.UploadToken.Reply.Get.Success,
            result: Cloudflare.PagesPagesUploadTokenResponse
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.UploadToken.Reply.Get.Success {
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

extension CloudflareContracts24.Accounts.Pages.Projects.UploadToken.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
