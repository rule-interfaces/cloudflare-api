public import Cloudflare_Namespace
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddStyleTag: Hashable, Sendable, JSON.Coded {
        public var content: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(content: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.content = content
            self.url = url
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Authenticate: Hashable, Sendable, JSON.Coded {
        public var password: String
        public var username: String

        public init(password: String, username: String) {
            self.password = password
            self.username = username
        }
    }
}

extension Cloudflare.Authenticate: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "password": "hidden",
                "username": username as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrapiGetDevtoolsJsonBrowserRenderingDeprecatedReply: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var url: String
        public var description: String?
        @Named("devtoolsFrontendUrl")
        public var devtoolsFrontendUrl: String?
        public var title: String?
        @Named("webSocketDebuggerUrl")
        public var webSocketDebuggerUrl: String?

        public init(id: String, type: String, url: String, description: String? = nil, devtoolsFrontendUrl: String? = nil, title: String? = nil, webSocketDebuggerUrl: String? = nil) {
            self.id = id
            self.type = type
            self.url = url
            self.description = description
            self.devtoolsFrontendUrl = devtoolsFrontendUrl
            self.title = title
            self.webSocketDebuggerUrl = webSocketDebuggerUrl
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrapiGetDevtoolsJsonProtocolBrowserRenderingDeprecatedReply: Hashable, Sendable, JSON.Coded {
        public var domains: [Cloudflare.BrapiGetDevtoolsJsonProtocolBrowserRenderingDeprecatedReply.Domains]
        public var version: Cloudflare.BrapiGetDevtoolsJsonProtocolBrowserRenderingDeprecatedReply.Version?

        public init(
            domains: [Cloudflare.BrapiGetDevtoolsJsonProtocolBrowserRenderingDeprecatedReply.Domains],
            version: Cloudflare.BrapiGetDevtoolsJsonProtocolBrowserRenderingDeprecatedReply.Version? = nil
        ) {
            self.domains = domains
            self.version = version
        }
    }
}

extension Cloudflare.BrapiGetDevtoolsJsonProtocolBrowserRenderingDeprecatedReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var commands: [[String: JSON]]?
        public var dependencies: [String]?
        public var events: [[String: JSON]]?
        public var experimental: Bool?
        public var types: [[String: JSON]]?

        public init(domain: String, commands: [[String: JSON]]? = nil, dependencies: [String]? = nil, events: [[String: JSON]]? = nil, experimental: Bool? = nil, types: [[String: JSON]]? = nil) {
            self.domain = domain
            self.commands = commands
            self.dependencies = dependencies
            self.events = events
            self.experimental = experimental
            self.types = types
        }
    }
}

extension Cloudflare.BrapiGetDevtoolsJsonProtocolBrowserRenderingDeprecatedReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Version: Hashable, Sendable, JSON.Coded {
        public var major: String
        public var minor: String

        public init(major: String, minor: String) {
            self.major = major
            self.minor = minor
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrapiGetDevtoolsJsonVersionBrowserRenderingDeprecatedReply: Hashable, Sendable, JSON.Coded {
        @Named("Browser")
        public var browser: String
        @Named("Protocol-Version")
        public var protocolVersion: String
        @Named("User-Agent")
        public var userAgent: String
        @Named("V8-Version")
        public var v8Version: String
        @Named("WebKit-Version")
        public var webKitVersion: String
        @Named("webSocketDebuggerUrl")
        public var webSocketDebuggerUrl: String

        public init(browser: String, protocolVersion: String, userAgent: String, v8Version: String, webKitVersion: String, webSocketDebuggerUrl: String) {
            self.browser = browser
            self.protocolVersion = protocolVersion
            self.userAgent = userAgent
            self.v8Version = v8Version
            self.webKitVersion = webKitVersion
            self.webSocketDebuggerUrl = webSocketDebuggerUrl
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrapiPostDevtoolsAcquireBrowserRenderingDeprecatedReply: Hashable, Sendable, JSON.Coded {
        @Named("sessionId")
        public var sessionId: String
        @Named("webSocketDebuggerUrl")
        public var webSocketDebuggerUrl: String?

        public init(sessionId: String, webSocketDebuggerUrl: String? = nil) {
            self.sessionId = sessionId
            self.webSocketDebuggerUrl = webSocketDebuggerUrl
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrapiDeleteDevtoolsBrowserDeleteBrowserRenderingDeprecatedReply: Hashable, Sendable, JSON.Coded {
        public var status: Cloudflare.BrapiDeleteDevtoolsBrowserDeleteBrowserRenderingDeprecatedReply.Status

        public init(status: Cloudflare.BrapiDeleteDevtoolsBrowserDeleteBrowserRenderingDeprecatedReply.Status) {
            self.status = status
        }
    }
}

extension Cloudflare.BrapiDeleteDevtoolsBrowserDeleteBrowserRenderingDeprecatedReply.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "closing": .closing
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .closing: "closing"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BrapiDeleteDevtoolsBrowserDeleteBrowserRenderingDeprecatedReply {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closing
        case closed
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrapiGetDevtoolsSessionListBrowserRenderingDeprecatedReply: Hashable, Sendable, JSON.Coded {
        @Named("sessionId")
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("closeReason")
        public var closeReason: Double?
        @Named("closeReasonText")
        public var closeReasonText: String?
        @Named("connectionEndTime")
        public var connectionEndTime: Double?
        @Named("connectionId")
        public var connectionId: String?
        @Named("connectionStartTime")
        public var connectionStartTime: Double?
        @Named("devtoolsFrontendUrl")
        public var devtoolsFrontendUrl: String?
        @Named("endTime")
        public var endTime: Double?
        @Named("lastUpdated")
        public var lastUpdated: Double?
        @Named("startTime")
        public var startTime: Double?
        @Named("webSocketDebuggerUrl")
        public var webSocketDebuggerUrl: String?

        public init(
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            closeReason: Double? = nil,
            closeReasonText: String? = nil,
            connectionEndTime: Double? = nil,
            connectionId: String? = nil,
            connectionStartTime: Double? = nil,
            devtoolsFrontendUrl: String? = nil,
            endTime: Double? = nil,
            lastUpdated: Double? = nil,
            startTime: Double? = nil,
            webSocketDebuggerUrl: String? = nil
        ) {
            self.sessionId = sessionId
            self.closeReason = closeReason
            self.closeReasonText = closeReasonText
            self.connectionEndTime = connectionEndTime
            self.connectionId = connectionId
            self.connectionStartTime = connectionStartTime
            self.devtoolsFrontendUrl = devtoolsFrontendUrl
            self.endTime = endTime
            self.lastUpdated = lastUpdated
            self.startTime = startTime
            self.webSocketDebuggerUrl = webSocketDebuggerUrl
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrapiGetDevtoolsSessionDetailsBrowserRenderingDeprecatedReply: Hashable, Sendable, JSON.Coded {
        @Named("sessionId")
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("closeReason")
        public var closeReason: Double?
        @Named("closeReasonText")
        public var closeReasonText: String?
        @Named("connectionEndTime")
        public var connectionEndTime: Double?
        @Named("connectionId")
        public var connectionId: String?
        @Named("connectionStartTime")
        public var connectionStartTime: Double?
        @Named("devtoolsFrontendUrl")
        public var devtoolsFrontendUrl: String?
        @Named("endTime")
        public var endTime: Double?
        @Named("lastUpdated")
        public var lastUpdated: Double?
        @Named("startTime")
        public var startTime: Double?
        @Named("webSocketDebuggerUrl")
        public var webSocketDebuggerUrl: String?

        public init(
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            closeReason: Double? = nil,
            closeReasonText: String? = nil,
            connectionEndTime: Double? = nil,
            connectionId: String? = nil,
            connectionStartTime: Double? = nil,
            devtoolsFrontendUrl: String? = nil,
            endTime: Double? = nil,
            lastUpdated: Double? = nil,
            startTime: Double? = nil,
            webSocketDebuggerUrl: String? = nil
        ) {
            self.sessionId = sessionId
            self.closeReason = closeReason
            self.closeReasonText = closeReasonText
            self.connectionEndTime = connectionEndTime
            self.connectionId = connectionId
            self.connectionStartTime = connectionStartTime
            self.devtoolsFrontendUrl = devtoolsFrontendUrl
            self.endTime = endTime
            self.lastUpdated = lastUpdated
            self.startTime = startTime
            self.webSocketDebuggerUrl = webSocketDebuggerUrl
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsApiError: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsGetAccountLimitResponse: Hashable, Sendable, JSON.Coded {
        public var buildMinutesRefreshOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var hasReachedBuildMinutesLimit: Bool?

        public init(buildMinutesRefreshOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, hasReachedBuildMinutesLimit: Bool? = nil) {
            self.buildMinutesRefreshOn = buildMinutesRefreshOn
            self.hasReachedBuildMinutesLimit = hasReachedBuildMinutesLimit
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsPaginationInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var page: Int64?
        public var perPage: Int64?
        public var totalCount: Int64?
        public var totalPages: Int64?

        public init(count: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil, totalCount: Int64? = nil, totalPages: Int64? = nil) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
            self.totalPages = totalPages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsCanceledBuildResponse: Hashable, Sendable, JSON.Coded {
        public var buildOutcome: Cloudflare.BuildsCanceledBuildResponse.BuildOutcome?
        public var buildUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var stoppedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            buildOutcome: Cloudflare.BuildsCanceledBuildResponse.BuildOutcome? = nil,
            buildUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            stoppedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.buildOutcome = buildOutcome
            self.buildUuid = buildUuid
            self.stoppedOn = stoppedOn
        }
    }
}

extension Cloudflare.BuildsCanceledBuildResponse.BuildOutcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "fail": .fail
            case "skipped": .skipped
            case "cancelled": .cancelled
            case "terminated": .terminated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .fail: "fail"
        case .skipped: "skipped"
        case .cancelled: "cancelled"
        case .terminated: "terminated"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BuildsCanceledBuildResponse {
    public enum BuildOutcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case fail
        case skipped
        case cancelled
        case terminated
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsBuildLogsResponse: Hashable, Sendable, JSON.Coded {
        public var cursor: String?
        public var lines: [[Cloudflare.BuildsBuildLogsResponse.Lines]]?
        public var truncated: Bool?

        public init(cursor: String? = nil, lines: [[Cloudflare.BuildsBuildLogsResponse.Lines]]? = nil, truncated: Bool? = nil) {
            self.cursor = cursor
            self.lines = lines
            self.truncated = truncated
        }
    }
}

extension Cloudflare.BuildsBuildLogsResponse.Lines {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.BuildsBuildLogsResponse {
    public enum Lines: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsUpsertRepoConnectionResponse: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var providerAccountId: String?
        public var providerAccountName: String?
        public var providerType: Cloudflare.BuildsUpsertRepoConnectionResponse.ProviderType?
        public var repoConnectionUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var repoId: String?
        public var repoName: String?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            providerAccountId: String? = nil,
            providerAccountName: String? = nil,
            providerType: Cloudflare.BuildsUpsertRepoConnectionResponse.ProviderType? = nil,
            repoConnectionUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            repoId: String? = nil,
            repoName: String? = nil
        ) {
            self.createdOn = createdOn
            self.deletedOn = deletedOn
            self.modifiedOn = modifiedOn
            self.providerAccountId = providerAccountId
            self.providerAccountName = providerAccountName
            self.providerType = providerType
            self.repoConnectionUuid = repoConnectionUuid
            self.repoId = repoId
            self.repoName = repoName
        }
    }
}

extension Cloudflare.BuildsUpsertRepoConnectionResponse.ProviderType {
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

extension Cloudflare.BuildsUpsertRepoConnectionResponse {
    public enum ProviderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case github
        case gitlab
        case gitlabInternal
        case origin
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsConfigAutofillResponse: Hashable, Sendable, JSON.Coded {
        public var configFile: String?
        public var defaultWorkerName: String?
        public var deployTool: Cloudflare.BuildsConfigAutofillResponse.DeployTool?
        public var envWorkerNames: [String: String]?
        public var packageManager: Cloudflare.BuildsConfigAutofillResponse.PackageManager?
        public var scripts: [String: String]?

        public init(
            configFile: String? = nil,
            defaultWorkerName: String? = nil,
            deployTool: Cloudflare.BuildsConfigAutofillResponse.DeployTool? = nil,
            envWorkerNames: [String: String]? = nil,
            packageManager: Cloudflare.BuildsConfigAutofillResponse.PackageManager? = nil,
            scripts: [String: String]? = nil
        ) {
            self.configFile = configFile
            self.defaultWorkerName = defaultWorkerName
            self.deployTool = deployTool
            self.envWorkerNames = envWorkerNames
            self.packageManager = packageManager
            self.scripts = scripts
        }
    }
}

extension Cloudflare.BuildsConfigAutofillResponse.DeployTool {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cf": .cf
            case "wrangler": .wrangler
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cf: "cf"
        case .wrangler: "wrangler"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BuildsConfigAutofillResponse.PackageManager {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "npm": .npm
            case "yarn": .yarn
            case "pnpm": .pnpm
            case "bun": .bun
            case "uv": .uv
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .npm: "npm"
        case .yarn: "yarn"
        case .pnpm: "pnpm"
        case .bun: "bun"
        case .uv: "uv"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BuildsConfigAutofillResponse {
    public enum DeployTool: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cf
        case wrangler
        case other(String)
    }
}

extension Cloudflare.BuildsConfigAutofillResponse {
    public enum PackageManager: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case npm
        case yarn
        case pnpm
        case bun
        case uv
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsListTokensResponse: Hashable, Sendable, JSON.Coded {
        public var buildTokenName: String?
        public var buildTokenUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var cloudflareTokenId: String?
        public var ownerType: String?

        public init(buildTokenName: String? = nil, buildTokenUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, cloudflareTokenId: String? = nil, ownerType: String? = nil) {
            self.buildTokenName = buildTokenName
            self.buildTokenUuid = buildTokenUuid
            self.cloudflareTokenId = cloudflareTokenId
            self.ownerType = ownerType
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsCreateBuildTokenResponse: Hashable, Sendable, JSON.Coded {
        public var buildTokenName: String?
        public var buildTokenUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var cloudflareTokenId: String?
        public var ownerType: String?

        public init(buildTokenName: String? = nil, buildTokenUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, cloudflareTokenId: String? = nil, ownerType: String? = nil) {
            self.buildTokenName = buildTokenName
            self.buildTokenUuid = buildTokenUuid
            self.cloudflareTokenId = cloudflareTokenId
            self.ownerType = ownerType
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsDetailedDeployHookResponse: Hashable, Sendable, JSON.Coded {
        public var branch: String?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deployHookName: String?
        public var deployHookUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var externalScriptId: String?
        public var latestBuild: Cloudflare.BuildsDetailedDeployHookResponse.LatestBuild?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            branch: String? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deployHookName: String? = nil,
            deployHookUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            externalScriptId: String? = nil,
            latestBuild: Cloudflare.BuildsDetailedDeployHookResponse.LatestBuild? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.branch = branch
            self.createdOn = createdOn
            self.deployHookName = deployHookName
            self.deployHookUuid = deployHookUuid
            self.externalScriptId = externalScriptId
            self.latestBuild = latestBuild
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.BuildsDetailedDeployHookResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LatestBuild: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.createdOn = createdOn
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsDeployHookResponse: Hashable, Sendable, JSON.Coded {
        public var branch: String?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deployHookName: String?
        public var deployHookUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var externalScriptId: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            branch: String? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deployHookName: String? = nil,
            deployHookUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            externalScriptId: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.branch = branch
            self.createdOn = createdOn
            self.deployHookName = deployHookName
            self.deployHookUuid = deployHookUuid
            self.externalScriptId = externalScriptId
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsPreviewSummary: Hashable, Sendable, JSON.Coded {
        public var autoBuild: Bool?
        public var autoDelete: Bool?
        public var branch: String?
        public var previewId: String?

        public init(autoBuild: Bool? = nil, autoDelete: Bool? = nil, branch: String? = nil, previewId: String? = nil) {
            self.autoBuild = autoBuild
            self.autoDelete = autoDelete
            self.branch = branch
            self.previewId = previewId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsUpdateWorkerBuildSettingsInput: Hashable, Sendable, JSON.Coded {
        public var buildCachingEnabled: Bool?
        public var buildCommand: String?
        public var buildTokenUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var deployCommand: String?
        public var environmentVariables: [String: Cloudflare.BuildsUpdateWorkerBuildSettingsInput.EnvironmentVariables?]?
        public var pathExcludes: [String]?
        public var pathIncludes: [String]?
        public var rootDirectory: String?

        public init(
            buildCachingEnabled: Bool? = nil,
            buildCommand: String? = nil,
            buildTokenUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            deployCommand: String? = nil,
            environmentVariables: [String: Cloudflare.BuildsUpdateWorkerBuildSettingsInput.EnvironmentVariables?]? = nil,
            pathExcludes: [String]? = nil,
            pathIncludes: [String]? = nil,
            rootDirectory: String? = nil
        ) {
            self.buildCachingEnabled = buildCachingEnabled
            self.buildCommand = buildCommand
            self.buildTokenUuid = buildTokenUuid
            self.deployCommand = deployCommand
            self.environmentVariables = environmentVariables
            self.pathExcludes = pathExcludes
            self.pathIncludes = pathIncludes
            self.rootDirectory = rootDirectory
        }
    }
}

extension Cloudflare.BuildsUpdateWorkerBuildSettingsInput {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentVariables: Hashable, Sendable, JSON.Coded {
        public var isSecret: Bool
        public var value: String

        public init(isSecret: Bool, value: String) {
            self.isSecret = isSecret
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsCreateWorkerBuildSettingsInput: Hashable, Sendable, JSON.Coded {
        public var buildCommand: String
        public var buildTokenUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var deployCommand: String
        public var buildCachingEnabled: Bool?
        public var environmentVariables: [String: Cloudflare.BuildsCreateWorkerBuildSettingsInput.EnvironmentVariables]?
        public var pathExcludes: [String]?
        public var pathIncludes: [String]?
        public var rootDirectory: String?

        public init(
            buildCommand: String,
            buildTokenUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            deployCommand: String,
            buildCachingEnabled: Bool? = nil,
            environmentVariables: [String: Cloudflare.BuildsCreateWorkerBuildSettingsInput.EnvironmentVariables]? = nil,
            pathExcludes: [String]? = nil,
            pathIncludes: [String]? = nil,
            rootDirectory: String? = nil
        ) {
            self.buildCommand = buildCommand
            self.buildTokenUuid = buildTokenUuid
            self.deployCommand = deployCommand
            self.buildCachingEnabled = buildCachingEnabled
            self.environmentVariables = environmentVariables
            self.pathExcludes = pathExcludes
            self.pathIncludes = pathIncludes
            self.rootDirectory = rootDirectory
        }
    }
}

extension Cloudflare.BuildsCreateWorkerBuildSettingsInput {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentVariables: Hashable, Sendable, JSON.Coded {
        public var isSecret: Bool
        public var value: String

        public init(isSecret: Bool, value: String) {
            self.isSecret = isSecret
            self.value = value
        }
    }
}

extension Cloudflare {
    public enum ActiveDuration: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(Cloudflare.ActiveDuration.Object)
        case other(JSON)
    }
}

extension Cloudflare.ActiveDuration {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["value"]) { return .object(try Cloudflare.ActiveDuration.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try Cloudflare.ActiveDuration.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.ActiveDuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var confidence: Int64?
        public var tlp: String?

        public init(value: String, confidence: Int64? = nil, tlp: String? = nil) {
            self.value = value
            self.confidence = confidence
            self.tlp = tlp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Aliases: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var confidence: Int64?
        public var tlp: String?

        public init(value: String, confidence: Int64? = nil, tlp: String? = nil) {
            self.value = value
            self.confidence = confidence
            self.tlp = tlp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct Attacker: Hashable, Sendable, JSON.Coded {
        public var distinctValuesTruncated: Bool
        public var distinctValues: Int64?

        public init(distinctValuesTruncated: Bool, distinctValues: Int64? = nil) {
            self.distinctValuesTruncated = distinctValuesTruncated
            self.distinctValues = distinctValues
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct BasedOn: Hashable, Sendable, JSON.Coded {
        public var profileRevision: Int64
        public var topicFingerprint: String?

        public init(profileRevision: Int64, topicFingerprint: String? = nil) {
            self.profileRevision = profileRevision
            self.topicFingerprint = topicFingerprint
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clauses: Hashable, Sendable, JSON.Coded {
        public var actors: [String]
        public var attackerCountries: [String]
        public var categories: [String]
        public var cves: [String]
        public var keywords: [String]
        public var targetCountries: [String]
        public var targetIndustries: [String]
        public var techniques: [String]

        public init(
            actors: [String],
            attackerCountries: [String],
            categories: [String],
            cves: [String],
            keywords: [String],
            targetCountries: [String],
            targetIndustries: [String],
            techniques: [String]
        ) {
            self.actors = actors
            self.attackerCountries = attackerCountries
            self.categories = categories
            self.cves = cves
            self.keywords = keywords
            self.targetCountries = targetCountries
            self.targetIndustries = targetIndustries
            self.techniques = techniques
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Articles: Hashable, Sendable, JSON.Coded {
        public var high: Int64
        public var low: Int64
        public var medium: Int64

        public init(high: Int64, low: Int64, medium: Int64) {
            self.high = high
            self.low = low
            self.medium = medium
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Articles2: Hashable, Sendable, JSON.Coded {
        public var critical: Int64
        public var high: Int64
        public var informational: Int64
        public var low: Int64
        public var medium: Int64

        public init(critical: Int64, high: Int64, informational: Int64, low: Int64, medium: Int64) {
            self.critical = critical
            self.high = high
            self.informational = informational
            self.low = low
            self.medium = medium
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulletPoints: Hashable, Sendable, JSON.Coded {
        public var impact: String
        public var whatHappened: String
        public var whoAffected: String

        public init(impact: String, whatHappened: String, whoAffected: String) {
            self.impact = impact
            self.whatHappened = whatHappened
            self.whoAffected = whoAffected
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcV4PaginatedResultInfo: Hashable, Sendable, JSON.Coded {
        public var nextPageToken: String?
        public var pageToken: String?
        public var perPage: Int64?

        public init(nextPageToken: String? = nil, pageToken: String? = nil, perPage: Int64? = nil) {
            self.nextPageToken = nextPageToken
            self.pageToken = pageToken
            self.perPage = perPage
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcApplicationConstraints: Hashable, Sendable, JSON.Coded {
        public var jurisdiction: String?
        public var regions: [String]?

        public init(jurisdiction: String? = nil, regions: [String]? = nil) {
            self.jurisdiction = jurisdiction
            self.regions = regions
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcContainersDeleteApplicationResponseBody: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}
