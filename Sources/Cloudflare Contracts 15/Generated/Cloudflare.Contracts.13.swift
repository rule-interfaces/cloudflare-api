public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_6
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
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

extension CloudflareContracts15.Accounts.Builds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Builds: Builds.Interface, Sendable {
        public protocol Interface {
            var latest: CloudflareContracts15.Accounts.Builds.Builds.Latest { get }
            var cancel: CloudflareContracts15.Accounts.Builds.Builds.Cancel { get }
            var logs: CloudflareContracts15.Accounts.Builds.Builds.Logs { get }
            func get(
                accountId: String,
                _ query: CloudflareContracts15.Accounts.Builds.Builds.Request.GetAccountIdQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Builds.Reply.GetAccountIdQuery
            func get(accountId: String, buildUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Builds.Reply.GetAccountIdBuildUuid
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Builds: HTTP.Interface {}

extension CloudflareContracts15.Accounts.Builds.Builds.GetAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "builds/builds"
        HTTP.Query.form(CloudflareContracts15.Accounts.Builds.Builds.Request.GetAccountIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Builds.Reply.GetAccountIdQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Builds.Reply.GetAccountIdQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Builds.GetAccountIdBuildUuid: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/builds/builds/latest")
        "client/v4/accounts"
        \.accountId
        "builds/builds"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Builds.Reply.GetAccountIdBuildUuid.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Builds.Reply.GetAccountIdBuildUuid.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Builds {
    public enum Request {}
}

extension CloudflareContracts15.Accounts.Builds.Builds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdQuery: Hashable, Sendable, Form.Coded {
        public var versionIds: String

        public init(versionIds: String) {
            self.versionIds = versionIds
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Builds {
    public enum Reply {}
}

extension CloudflareContracts15.Accounts.Builds.Builds.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdQuery: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: Cloudflare.BuildsBuildsByVersionResponse
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: Cloudflare.BuildsBuildsByVersionResponse, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Builds.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdBuildUuid: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: Cloudflare.BuildsBuildResponse
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        @inline(never)
        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: Cloudflare.BuildsBuildResponse, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connections: Connections.Interface, Sendable {
        public protocol Interface {
            func replace(
                accountId: String,
                _ request: CloudflareContracts15.Accounts.Builds.Repos.Connections.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Repos.Connections.Reply.Replace
            func delete(accountId: String, repoConnectionUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.BuildsAPIResponse
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Repos.Connections: HTTP.Interface {}

extension CloudflareContracts15.Accounts.Builds.Repos.Connections.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "builds/repos/connections"
        HTTP.Body.json(CloudflareContracts15.Accounts.Builds.Repos.Connections.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Repos.Connections.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Repos.Connections.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Repos.Connections.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "builds/repos/connections"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BuildsAPIResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BuildsAPIResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Repos.Connections {
    public enum Request {}
}

extension CloudflareContracts15.Accounts.Builds.Repos.Connections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var providerAccountId: String
        public var providerAccountName: String
        public var providerType: CloudflareContracts15.Accounts.Builds.Repos.Connections.Request.Replace.ProviderType
        public var repoId: String
        public var repoName: String

        public init(
            providerAccountId: String,
            providerAccountName: String,
            providerType: CloudflareContracts15.Accounts.Builds.Repos.Connections.Request.Replace.ProviderType,
            repoId: String,
            repoName: String
        ) {
            self.providerAccountId = providerAccountId
            self.providerAccountName = providerAccountName
            self.providerType = providerType
            self.repoId = repoId
            self.repoName = repoName
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Repos.Connections {
    public enum Reply {}
}

extension CloudflareContracts15.Accounts.Builds.Repos.Connections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: Cloudflare.BuildsUpsertRepoConnectionResponse
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: Cloudflare.BuildsUpsertRepoConnectionResponse, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Repos.Connections.Request.Replace.ProviderType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "github": .github
            case "gitlab": .gitlab
            case "gitlab_internal": .gitlabInternal
            case "origin": .origin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .github: "github"
        case .gitlab: "gitlab"
        case .gitlabInternal: "gitlab_internal"
        case .origin: "origin"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Repos.Connections.Request.Replace {
    public enum ProviderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case github
        case gitlab
        case gitlabInternal
        case origin
        case other(String)
    }
}

extension CloudflareContracts15.Accounts.Builds.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConfigAutofill: ConfigAutofill.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                providerType: String,
                providerAccountId: String,
                repoId: String,
                _ query: CloudflareContracts15.Accounts.Builds.Repos.ConfigAutofill.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Repos.ConfigAutofill.Reply.Get
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Repos.ConfigAutofill: HTTP.Interface {}

extension CloudflareContracts15.Accounts.Builds.Repos.ConfigAutofill.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "builds/repos"
        \.providerType
        \.providerAccountId
        \.repoId
        "config_autofill"
        HTTP.Query.form(CloudflareContracts15.Accounts.Builds.Repos.ConfigAutofill.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Repos.ConfigAutofill.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Repos.ConfigAutofill.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Repos.ConfigAutofill {
    public enum Request {}
}

extension CloudflareContracts15.Accounts.Builds.Repos.ConfigAutofill.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var branch: String
        public var rootDirectory: String?

        public init(branch: String, rootDirectory: String? = nil) {
            self.branch = branch
            self.rootDirectory = rootDirectory
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Repos.ConfigAutofill {
    public enum Reply {}
}

extension CloudflareContracts15.Accounts.Builds.Repos.ConfigAutofill.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: Cloudflare.BuildsConfigAutofillResponse
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: Cloudflare.BuildsConfigAutofillResponse, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repos: Repos.Interface, Sendable {
        public protocol Interface {
            var connections: CloudflareContracts15.Accounts.Builds.Repos.Connections { get }
            var configAutofill: CloudflareContracts15.Accounts.Builds.Repos.ConfigAutofill { get }
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Repos: HTTP.Interface {}

extension CloudflareContracts15.Accounts.Builds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts15.Accounts.Builds.Tokens.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Tokens.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts15.Accounts.Builds.Tokens.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Tokens.Reply.Create
            func delete(accountId: String, buildTokenUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.BuildsAPIResponse
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Tokens: HTTP.Interface {}

extension CloudflareContracts15.Accounts.Builds.Tokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "builds/tokens"
        HTTP.Query.form(CloudflareContracts15.Accounts.Builds.Tokens.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Tokens.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Tokens.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Tokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "builds/tokens"
        HTTP.Body.json(CloudflareContracts15.Accounts.Builds.Tokens.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts15.Accounts.Builds.Tokens.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts15.Accounts.Builds.Tokens.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Tokens.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "builds/tokens"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BuildsAPIResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BuildsAPIResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.Builds.Tokens {
    public enum Request {}
}

extension CloudflareContracts15.Accounts.Builds.Tokens.Request {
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

extension CloudflareContracts15.Accounts.Builds.Tokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var buildTokenName: String
        public var buildTokenSecret: String
        public var cloudflareTokenId: String

        public init(buildTokenName: String, buildTokenSecret: String, cloudflareTokenId: String) {
            self.buildTokenName = buildTokenName
            self.buildTokenSecret = buildTokenSecret
            self.cloudflareTokenId = cloudflareTokenId
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Tokens {
    public enum Reply {}
}

extension CloudflareContracts15.Accounts.Builds.Tokens.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: [Cloudflare.BuildsListTokensResponse]
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: [Cloudflare.BuildsListTokensResponse], success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts15.Accounts.Builds.Tokens.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: Cloudflare.BuildsCreateBuildTokenResponse
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: Cloudflare.BuildsCreateBuildTokenResponse, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}
