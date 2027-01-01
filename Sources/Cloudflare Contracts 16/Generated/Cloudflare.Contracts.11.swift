public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts16.Accounts.Containers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ImagePreparations: ImagePreparations.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts16.Accounts.Containers.ImagePreparations.Request.Create
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts16.Accounts.Containers.ImagePreparations.Reply.Create>
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.ImagePreparations: HTTP.Interface {}

extension CloudflareContracts16.Accounts.Containers.ImagePreparations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "containers/image-preparations"
        HTTP.Body.json(CloudflareContracts16.Accounts.Containers.ImagePreparations.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<CloudflareContracts16.Accounts.Containers.ImagePreparations.Reply.Create.Codec>>, Cloudflare.Failure.Refusal>
    {
        .init(
            HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(CloudflareContracts16.Accounts.Containers.ImagePreparations.Reply.Create.coder)),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts16.Accounts.Containers.ImagePreparations {
    public enum Request {}
}

extension CloudflareContracts16.Accounts.Containers.ImagePreparations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var image: String

        public init(image: String) {
            self.image = image
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.ImagePreparations {
    public enum Reply {}
}

extension CloudflareContracts16.Accounts.Containers.ImagePreparations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var success: Bool
        public var result: Cloudflare.CcContainerImagePreparation

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Bool, result: Cloudflare.CcContainerImagePreparation) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts.Containers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Registries: Registries.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Registries.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts16.Accounts.Containers.Registries.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Registries.Reply.Create
            func delete(accountId: String, domain: String) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Registries.Reply.Delete
            func credentials(
                accountId: String,
                domain: String,
                _ request: CloudflareContracts16.Accounts.Containers.Registries.Request.Credentials
            ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Registries.Reply.Credentials
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Registries: HTTP.Interface {}

extension CloudflareContracts16.Accounts.Containers.Registries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "containers/registries"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Containers.Registries.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Containers.Registries.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Containers.Registries.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "containers/registries"
        HTTP.Body.json(CloudflareContracts16.Accounts.Containers.Registries.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Containers.Registries.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Containers.Registries.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Containers.Registries.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "containers/registries"
        \.domain
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Containers.Registries.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Containers.Registries.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Containers.Registries.Credentials: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "containers/registries"
        \.domain
        "credentials"
        HTTP.Body.json(CloudflareContracts16.Accounts.Containers.Registries.Request.Credentials.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Containers.Registries.Reply.Credentials.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Containers.Registries.Reply.Credentials.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Containers.Registries {
    public enum Request {}
}

extension CloudflareContracts16.Accounts.Containers.Registries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var auth: Cloudflare.CcContainersImageRegistryAuth
        public var domain: String
        public var kind: CloudflareContracts16.Accounts.Containers.Registries.Request.Create.Kind
        public var isPublic: Bool?

        public init(auth: Cloudflare.CcContainersImageRegistryAuth, domain: String, kind: CloudflareContracts16.Accounts.Containers.Registries.Request.Create.Kind, isPublic: Bool? = nil) {
            self.auth = auth
            self.domain = domain
            self.kind = kind
            self.isPublic = isPublic
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Registries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Credentials: Hashable, Sendable, JSON.Coded {
        public var expirationMinutes: Int64?
        public var permissions: [CloudflareContracts16.Accounts.Containers.Registries.Request.Credentials.Permissions]?
        public var service: String?

        public init(expirationMinutes: Int64? = nil, permissions: [CloudflareContracts16.Accounts.Containers.Registries.Request.Credentials.Permissions]? = nil, service: String? = nil) {
            self.expirationMinutes = expirationMinutes
            self.permissions = permissions
            self.service = service
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Registries {
    public enum Reply {}
}

extension CloudflareContracts16.Accounts.Containers.Registries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var success: Bool
        public var result: [Cloudflare.CcCustomerImageRegistry]

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Bool, result: [Cloudflare.CcCustomerImageRegistry]) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Registries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var success: Bool
        public var result: Cloudflare.CcCustomerImageRegistry

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Bool, result: Cloudflare.CcCustomerImageRegistry) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Registries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var success: Bool
        public var result: Cloudflare.CcContainersDeleteImageRegistryResponseBody

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Bool, result: Cloudflare.CcContainersDeleteImageRegistryResponseBody) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Registries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Credentials: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var success: Bool
        public var result: Cloudflare.CcContainersAccountRegistryToken

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Bool, result: Cloudflare.CcContainersAccountRegistryToken) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Registries.Request.Create.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ECR": .ecr
            case "DockerHub": .dockerHub
            case "GAR": .gar
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ecr: "ECR"
        case .dockerHub: "DockerHub"
        case .gar: "GAR"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Registries.Request.Create {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecr
        case dockerHub
        case gar
        case other(String)
    }
}

extension CloudflareContracts16.Accounts.Containers.Registries.Request.Credentials.Permissions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pull": .pull
            case "push": .push
            case "list": .list
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pull: "pull"
        case .push: "push"
        case .list: "list"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Registries.Request.Credentials {
    public enum Permissions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pull
        case push
        case list
        case other(String)
    }
}
