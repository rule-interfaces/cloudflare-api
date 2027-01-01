public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PagesProject: Hashable, Sendable, JSON.Coded {
        public var canonicalDeployment: Cloudflare.PagesProject.CanonicalDeployment
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deploymentConfigs: Cloudflare.PagesProject.DeploymentConfigs
        public var framework: String
        public var frameworkVersion: String
        public var id: String
        public var latestDeployment: Cloudflare.PagesProject.LatestDeployment
        public var name: String
        public var previewScriptName: String
        public var productionBranch: String
        public var productionScriptName: String
        public var buildConfig: Cloudflare.PagesBuildConfig?
        public var buildImageAutoUpgrade: Cloudflare.PagesProject.BuildImageAutoUpgrade?
        public var domains: [String]?
        public var source: Cloudflare.PagesSource?
        public var subdomain: String?
        public var usesFunctions: Bool?

        @inline(never)
        public init(
            canonicalDeployment: Cloudflare.PagesProject.CanonicalDeployment,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deploymentConfigs: Cloudflare.PagesProject.DeploymentConfigs,
            framework: String,
            frameworkVersion: String,
            id: String,
            latestDeployment: Cloudflare.PagesProject.LatestDeployment,
            name: String,
            previewScriptName: String,
            productionBranch: String,
            productionScriptName: String,
            buildConfig: Cloudflare.PagesBuildConfig? = nil,
            buildImageAutoUpgrade: Cloudflare.PagesProject.BuildImageAutoUpgrade? = nil,
            domains: [String]? = nil,
            source: Cloudflare.PagesSource? = nil,
            subdomain: String? = nil,
            usesFunctions: Bool? = nil
        ) {
            self.canonicalDeployment = canonicalDeployment
            self.createdOn = createdOn
            self.deploymentConfigs = deploymentConfigs
            self.framework = framework
            self.frameworkVersion = frameworkVersion
            self.id = id
            self.latestDeployment = latestDeployment
            self.name = name
            self.previewScriptName = previewScriptName
            self.productionBranch = productionBranch
            self.productionScriptName = productionScriptName
            self.buildConfig = buildConfig
            self.buildImageAutoUpgrade = buildImageAutoUpgrade
            self.domains = domains
            self.source = source
            self.subdomain = subdomain
            self.usesFunctions = usesFunctions
        }
    }
}

extension Cloudflare.PagesProject.CanonicalDeployment.DeploymentTrigger.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "github:push": .githubPush
            case "ad_hoc": .adHoc
            case "deploy_hook": .deployHook
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .githubPush: "github:push"
        case .adHoc: "ad_hoc"
        case .deployHook: "deploy_hook"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PagesProject.CanonicalDeployment.DeploymentTrigger {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var branch: String
        public var commitDirty: Bool
        public var commitHash: String
        public var commitMessage: String

        public init(branch: String, commitDirty: Bool, commitHash: String, commitMessage: String) {
            self.branch = branch
            self.commitDirty = commitDirty
            self.commitHash = commitHash
            self.commitMessage = commitMessage
        }
    }
}

extension Cloudflare.PagesProject.CanonicalDeployment.DeploymentTrigger {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case githubPush
        case adHoc
        case deployHook
        case other(String)
    }
}

extension Cloudflare.PagesProject.CanonicalDeployment.EnvVars {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("plain_text") { return .pagesPlainTextEnvVar(try Cloudflare.PagesPlainTextEnvVar.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("secret_text") { return .pagesSecretTextEnvVar(try Cloudflare.PagesSecretTextEnvVar.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .pagesPlainTextEnvVar(let value): try Cloudflare.PagesPlainTextEnvVar.coder.json(value)
                case .pagesSecretTextEnvVar(let value): try Cloudflare.PagesSecretTextEnvVar.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.PagesProject.CanonicalDeployment.Environment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PagesProject.CanonicalDeployment.SkipReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "commit_message": .commitMessage
            case "preview_deployments_disabled": .previewDeploymentsDisabled
            case "production_deployments_disabled": .productionDeploymentsDisabled
            case "path_config": .pathConfig
            case "branch_config": .branchConfig
            case "pages_to_workers_conversion": .pagesToWorkersConversion
            case "superseded_queued_build": .supersededQueuedBuild
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .commitMessage: "commit_message"
        case .previewDeploymentsDisabled: "preview_deployments_disabled"
        case .productionDeploymentsDisabled: "production_deployments_disabled"
        case .pathConfig: "path_config"
        case .branchConfig: "branch_config"
        case .pagesToWorkersConversion: "pages_to_workers_conversion"
        case .supersededQueuedBuild: "superseded_queued_build"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PagesProject.CanonicalDeployment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentTrigger: Hashable, Sendable, JSON.Coded {
        public var metadata: Cloudflare.PagesProject.CanonicalDeployment.DeploymentTrigger.Metadata
        public var type: Cloudflare.PagesProject.CanonicalDeployment.DeploymentTrigger.TypeValue

        public init(metadata: Cloudflare.PagesProject.CanonicalDeployment.DeploymentTrigger.Metadata, type: Cloudflare.PagesProject.CanonicalDeployment.DeploymentTrigger.TypeValue) {
            self.metadata = metadata
            self.type = type
        }
    }
}

extension Cloudflare.PagesProject.CanonicalDeployment {
    public enum EnvVars: Hashable, Sendable, JSON.Coded {
        indirect case pagesPlainTextEnvVar(Cloudflare.PagesPlainTextEnvVar)
        indirect case pagesSecretTextEnvVar(Cloudflare.PagesSecretTextEnvVar)
        case other(JSON)
    }
}

extension Cloudflare.PagesProject.CanonicalDeployment {
    public enum Environment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension Cloudflare.PagesProject.CanonicalDeployment {
    public enum SkipReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commitMessage
        case previewDeploymentsDisabled
        case productionDeploymentsDisabled
        case pathConfig
        case branchConfig
        case pagesToWorkersConversion
        case supersededQueuedBuild
        case other(String)
    }
}

extension Cloudflare.PagesProject.LatestDeployment.DeploymentTrigger.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "github:push": .githubPush
            case "ad_hoc": .adHoc
            case "deploy_hook": .deployHook
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .githubPush: "github:push"
        case .adHoc: "ad_hoc"
        case .deployHook: "deploy_hook"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PagesProject.LatestDeployment.DeploymentTrigger {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var branch: String
        public var commitDirty: Bool
        public var commitHash: String
        public var commitMessage: String

        public init(branch: String, commitDirty: Bool, commitHash: String, commitMessage: String) {
            self.branch = branch
            self.commitDirty = commitDirty
            self.commitHash = commitHash
            self.commitMessage = commitMessage
        }
    }
}

extension Cloudflare.PagesProject.LatestDeployment.DeploymentTrigger {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case githubPush
        case adHoc
        case deployHook
        case other(String)
    }
}

extension Cloudflare.PagesProject.LatestDeployment.EnvVars {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("plain_text") { return .pagesPlainTextEnvVar(try Cloudflare.PagesPlainTextEnvVar.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("secret_text") { return .pagesSecretTextEnvVar(try Cloudflare.PagesSecretTextEnvVar.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .pagesPlainTextEnvVar(let value): try Cloudflare.PagesPlainTextEnvVar.coder.json(value)
                case .pagesSecretTextEnvVar(let value): try Cloudflare.PagesSecretTextEnvVar.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.PagesProject.LatestDeployment.Environment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PagesProject.LatestDeployment.SkipReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "commit_message": .commitMessage
            case "preview_deployments_disabled": .previewDeploymentsDisabled
            case "production_deployments_disabled": .productionDeploymentsDisabled
            case "path_config": .pathConfig
            case "branch_config": .branchConfig
            case "pages_to_workers_conversion": .pagesToWorkersConversion
            case "superseded_queued_build": .supersededQueuedBuild
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .commitMessage: "commit_message"
        case .previewDeploymentsDisabled: "preview_deployments_disabled"
        case .productionDeploymentsDisabled: "production_deployments_disabled"
        case .pathConfig: "path_config"
        case .branchConfig: "branch_config"
        case .pagesToWorkersConversion: "pages_to_workers_conversion"
        case .supersededQueuedBuild: "superseded_queued_build"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PagesProject.LatestDeployment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentTrigger: Hashable, Sendable, JSON.Coded {
        public var metadata: Cloudflare.PagesProject.LatestDeployment.DeploymentTrigger.Metadata
        public var type: Cloudflare.PagesProject.LatestDeployment.DeploymentTrigger.TypeValue

        public init(metadata: Cloudflare.PagesProject.LatestDeployment.DeploymentTrigger.Metadata, type: Cloudflare.PagesProject.LatestDeployment.DeploymentTrigger.TypeValue) {
            self.metadata = metadata
            self.type = type
        }
    }
}

extension Cloudflare.PagesProject.LatestDeployment {
    public enum EnvVars: Hashable, Sendable, JSON.Coded {
        indirect case pagesPlainTextEnvVar(Cloudflare.PagesPlainTextEnvVar)
        indirect case pagesSecretTextEnvVar(Cloudflare.PagesSecretTextEnvVar)
        case other(JSON)
    }
}

extension Cloudflare.PagesProject.LatestDeployment {
    public enum Environment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension Cloudflare.PagesProject.LatestDeployment {
    public enum SkipReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commitMessage
        case previewDeploymentsDisabled
        case productionDeploymentsDisabled
        case pathConfig
        case branchConfig
        case pagesToWorkersConversion
        case supersededQueuedBuild
        case other(String)
    }
}

extension Cloudflare.PagesProject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildImageAutoUpgrade: Hashable, Sendable, JSON.Coded {
        public var fromVersion: Int64
        public var toVersion: Int64

        public init(fromVersion: Int64, toVersion: Int64) {
            self.fromVersion = fromVersion
            self.toVersion = toVersion
        }
    }
}

extension Cloudflare.PagesProject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CanonicalDeployment: Hashable, Sendable, JSON.Coded {
        public var buildConfig: Cloudflare.PagesBuildConfig
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deploymentTrigger: Cloudflare.PagesProject.CanonicalDeployment.DeploymentTrigger
        public var environment: Cloudflare.PagesProject.CanonicalDeployment.Environment
        public var id: String
        public var isSkipped: Bool
        public var latestStage: Cloudflare.PagesStage
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var projectId: String
        public var projectName: String
        public var shortId: String
        public var source: Cloudflare.PagesSource
        public var stages: [Cloudflare.PagesStage]
        public var url: String
        public var aliases: [String]?
        public var envVars: [String: Cloudflare.PagesProject.CanonicalDeployment.EnvVars?]?
        public var skipReason: Cloudflare.PagesProject.CanonicalDeployment.SkipReason?
        public var usesFunctions: Bool?

        @inline(never)
        public init(
            buildConfig: Cloudflare.PagesBuildConfig,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deploymentTrigger: Cloudflare.PagesProject.CanonicalDeployment.DeploymentTrigger,
            environment: Cloudflare.PagesProject.CanonicalDeployment.Environment,
            id: String,
            isSkipped: Bool,
            latestStage: Cloudflare.PagesStage,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            projectId: String,
            projectName: String,
            shortId: String,
            source: Cloudflare.PagesSource,
            stages: [Cloudflare.PagesStage],
            url: String,
            aliases: [String]? = nil,
            envVars: [String: Cloudflare.PagesProject.CanonicalDeployment.EnvVars?]? = nil,
            skipReason: Cloudflare.PagesProject.CanonicalDeployment.SkipReason? = nil,
            usesFunctions: Bool? = nil
        ) {
            self.buildConfig = buildConfig
            self.createdOn = createdOn
            self.deploymentTrigger = deploymentTrigger
            self.environment = environment
            self.id = id
            self.isSkipped = isSkipped
            self.latestStage = latestStage
            self.modifiedOn = modifiedOn
            self.projectId = projectId
            self.projectName = projectName
            self.shortId = shortId
            self.source = source
            self.stages = stages
            self.url = url
            self.aliases = aliases
            self.envVars = envVars
            self.skipReason = skipReason
            self.usesFunctions = usesFunctions
        }
    }
}

extension Cloudflare.PagesProject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentConfigs: Hashable, Sendable, JSON.Coded {
        public var preview: Cloudflare.PagesDeploymentConfigValues
        public var production: Cloudflare.PagesDeploymentConfigValues

        public init(preview: Cloudflare.PagesDeploymentConfigValues, production: Cloudflare.PagesDeploymentConfigValues) {
            self.preview = preview
            self.production = production
        }
    }
}

extension Cloudflare.PagesProject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LatestDeployment: Hashable, Sendable, JSON.Coded {
        public var buildConfig: Cloudflare.PagesBuildConfig
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deploymentTrigger: Cloudflare.PagesProject.LatestDeployment.DeploymentTrigger
        public var environment: Cloudflare.PagesProject.LatestDeployment.Environment
        public var id: String
        public var isSkipped: Bool
        public var latestStage: Cloudflare.PagesStage
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var projectId: String
        public var projectName: String
        public var shortId: String
        public var source: Cloudflare.PagesSource
        public var stages: [Cloudflare.PagesStage]
        public var url: String
        public var aliases: [String]?
        public var envVars: [String: Cloudflare.PagesProject.LatestDeployment.EnvVars?]?
        public var skipReason: Cloudflare.PagesProject.LatestDeployment.SkipReason?
        public var usesFunctions: Bool?

        @inline(never)
        public init(
            buildConfig: Cloudflare.PagesBuildConfig,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deploymentTrigger: Cloudflare.PagesProject.LatestDeployment.DeploymentTrigger,
            environment: Cloudflare.PagesProject.LatestDeployment.Environment,
            id: String,
            isSkipped: Bool,
            latestStage: Cloudflare.PagesStage,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            projectId: String,
            projectName: String,
            shortId: String,
            source: Cloudflare.PagesSource,
            stages: [Cloudflare.PagesStage],
            url: String,
            aliases: [String]? = nil,
            envVars: [String: Cloudflare.PagesProject.LatestDeployment.EnvVars?]? = nil,
            skipReason: Cloudflare.PagesProject.LatestDeployment.SkipReason? = nil,
            usesFunctions: Bool? = nil
        ) {
            self.buildConfig = buildConfig
            self.createdOn = createdOn
            self.deploymentTrigger = deploymentTrigger
            self.environment = environment
            self.id = id
            self.isSkipped = isSkipped
            self.latestStage = latestStage
            self.modifiedOn = modifiedOn
            self.projectId = projectId
            self.projectName = projectName
            self.shortId = shortId
            self.source = source
            self.stages = stages
            self.url = url
            self.aliases = aliases
            self.envVars = envVars
            self.skipReason = skipReason
            self.usesFunctions = usesFunctions
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlGetStripeConfigResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Error]?
        public var messages: [Cloudflare.Error]?
        public var result: Cloudflare.PayPerCrawlStripeConnection?
        public var resultInfo: Cloudflare.PayPerCrawlResultInfo?
        public var success: Bool?

        public init(
            errors: [Cloudflare.Error]? = nil,
            messages: [Cloudflare.Error]? = nil,
            result: Cloudflare.PayPerCrawlStripeConnection? = nil,
            resultInfo: Cloudflare.PayPerCrawlResultInfo? = nil,
            success: Bool? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlCreateStripeConfigResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Error]?
        public var messages: [Cloudflare.Error]?
        public var result: Cloudflare.PayPerCrawlStripeConnectResp?
        public var resultInfo: Cloudflare.PayPerCrawlResultInfo?
        public var success: Bool?

        public init(
            errors: [Cloudflare.Error]? = nil,
            messages: [Cloudflare.Error]? = nil,
            result: Cloudflare.PayPerCrawlStripeConnectResp? = nil,
            resultInfo: Cloudflare.PayPerCrawlResultInfo? = nil,
            success: Bool? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlApiNoResultResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Error]?
        public var messages: [Cloudflare.Error]?
        public var resultInfo: Cloudflare.PayPerCrawlResultInfo?
        public var success: Bool?

        public init(errors: [Cloudflare.Error]? = nil, messages: [Cloudflare.Error]? = nil, resultInfo: Cloudflare.PayPerCrawlResultInfo? = nil, success: Bool? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlListCrawlersResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Error]?
        public var messages: [Cloudflare.Error]?
        public var result: Cloudflare.PayPerCrawlListCrawlersResponse.Result?
        public var resultInfo: Cloudflare.PayPerCrawlResultInfo?
        public var success: Bool?

        public init(
            errors: [Cloudflare.Error]? = nil,
            messages: [Cloudflare.Error]? = nil,
            result: Cloudflare.PayPerCrawlListCrawlersResponse.Result? = nil,
            resultInfo: Cloudflare.PayPerCrawlResultInfo? = nil,
            success: Bool? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare.PayPerCrawlListCrawlersResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var crawlers: [Cloudflare.PayPerCrawlCrawlerEntry]?

        public init(crawlers: [Cloudflare.PayPerCrawlCrawlerEntry]? = nil) {
            self.crawlers = crawlers
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlGetTermsSignatureLinkResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Error]?
        public var messages: [Cloudflare.Error]?
        public var result: Cloudflare.PayPerCrawlSignatureLinkResponse?
        public var resultInfo: Cloudflare.PayPerCrawlResultInfo?
        public var success: Bool?

        public init(
            errors: [Cloudflare.Error]? = nil,
            messages: [Cloudflare.Error]? = nil,
            result: Cloudflare.PayPerCrawlSignatureLinkResponse? = nil,
            resultInfo: Cloudflare.PayPerCrawlResultInfo? = nil,
            success: Bool? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlGetTermsSignatureResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Error]?
        public var messages: [Cloudflare.Error]?
        public var result: String?
        public var resultInfo: Cloudflare.PayPerCrawlResultInfo?
        public var success: Bool?

        public init(errors: [Cloudflare.Error]? = nil, messages: [Cloudflare.Error]? = nil, result: String? = nil, resultInfo: Cloudflare.PayPerCrawlResultInfo? = nil, success: Bool? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlGetTermsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Error]?
        public var messages: [Cloudflare.Error]?
        public var result: Cloudflare.PayPerCrawlIronCladContract?
        public var resultInfo: Cloudflare.PayPerCrawlResultInfo?
        public var success: Bool?

        public init(
            errors: [Cloudflare.Error]? = nil,
            messages: [Cloudflare.Error]? = nil,
            result: Cloudflare.PayPerCrawlIronCladContract? = nil,
            resultInfo: Cloudflare.PayPerCrawlResultInfo? = nil,
            success: Bool? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlQueryZonesCanBeEnabledResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Error]?
        public var messages: [Cloudflare.Error]?
        public var result: Cloudflare.PayPerCrawlZonesCanBeEnabledPayload?
        public var resultInfo: Cloudflare.PayPerCrawlResultInfo?
        public var success: Bool?

        public init(
            errors: [Cloudflare.Error]? = nil,
            messages: [Cloudflare.Error]? = nil,
            result: Cloudflare.PayPerCrawlZonesCanBeEnabledPayload? = nil,
            resultInfo: Cloudflare.PayPerCrawlResultInfo? = nil,
            success: Bool? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUOperatorConfigurationResultResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Error]?
        public var messages: [Cloudflare.Error]?
        public var result: Cloudflare.PayPerCrawlPPUOperatorConfigurationResult?
        public var resultInfo: Cloudflare.PayPerCrawlResultInfo?
        public var success: Bool?

        public init(
            errors: [Cloudflare.Error]? = nil,
            messages: [Cloudflare.Error]? = nil,
            result: Cloudflare.PayPerCrawlPPUOperatorConfigurationResult? = nil,
            resultInfo: Cloudflare.PayPerCrawlResultInfo? = nil,
            success: Bool? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUOperatorConfigurationResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Error]?
        public var messages: [Cloudflare.Error]?
        public var result: Cloudflare.PayPerCrawlPPUOperatorConfigurationStatus?
        public var resultInfo: Cloudflare.PayPerCrawlResultInfo?
        public var success: Bool?

        public init(
            errors: [Cloudflare.Error]? = nil,
            messages: [Cloudflare.Error]? = nil,
            result: Cloudflare.PayPerCrawlPPUOperatorConfigurationStatus? = nil,
            resultInfo: Cloudflare.PayPerCrawlResultInfo? = nil,
            success: Bool? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUDealResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Error]?
        public var messages: [Cloudflare.Error]?
        public var result: Cloudflare.PayPerCrawlPPUDeal?
        public var resultInfo: Cloudflare.PayPerCrawlResultInfo?
        public var success: Bool?

        public init(
            errors: [Cloudflare.Error]? = nil,
            messages: [Cloudflare.Error]? = nil,
            result: Cloudflare.PayPerCrawlPPUDeal? = nil,
            resultInfo: Cloudflare.PayPerCrawlResultInfo? = nil,
            success: Bool? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUPublisherBalanceResponse: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.PayPerCrawlPPUPublisherBalance
        public var success: Bool
        public var resultInfo: Cloudflare.PayPerCrawlPPUPublisherBalanceResponse.ResultInfo?

        public init(result: Cloudflare.PayPerCrawlPPUPublisherBalance, success: Bool, resultInfo: Cloudflare.PayPerCrawlPPUPublisherBalanceResponse.ResultInfo? = nil) {
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.PayPerCrawlPPUPublisherBalanceResponse {
    @Coded(keys: .snake)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var perPage: Int64
        public var cursor: String?

        public init(perPage: Int64, cursor: String? = nil) {
            self.perPage = perPage
            self.cursor = cursor
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUPublisherConfigurationResponse: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.PayPerCrawlPPUPublisherConfiguration
        public var success: Bool

        public init(result: Cloudflare.PayPerCrawlPPUPublisherConfiguration, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUPublisherSuggestedPricingResponse: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.PayPerCrawlPPUPublisherSuggestedPricing
        public var success: Bool

        public init(result: Cloudflare.PayPerCrawlPPUPublisherSuggestedPricing, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUPublisherCatalogResponse: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.PayPerCrawlPPUPublisherCatalogResponse.Result
        public var success: Bool

        public init(result: Cloudflare.PayPerCrawlPPUPublisherCatalogResponse.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.PayPerCrawlPPUPublisherCatalogResponse {
    @Coded(keys: .snake)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var publishers: [Cloudflare.PayPerCrawlPPUCatalogPublisher]
        public var cursor: String?

        public init(publishers: [Cloudflare.PayPerCrawlPPUCatalogPublisher], cursor: String? = nil) {
            self.publishers = publishers
            self.cursor = cursor
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicVisibilityPcapsPcapsCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.MagicVisibilityPcapsPcapsCollectionResponse.Result]
        public let success: Cloudflare.MagicVisibilityPcapsPcapsCollectionResponse.Success
        public var resultInfo: Cloudflare.MagicVisibilityPcapsResultInfo?

        public init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.MagicVisibilityPcapsPcapsCollectionResponse.Result],
            resultInfo: Cloudflare.MagicVisibilityPcapsResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.MagicVisibilityPcapsPcapsCollectionResponse.Result],
            success: Cloudflare.MagicVisibilityPcapsPcapsCollectionResponse.Success,
            resultInfo: Cloudflare.MagicVisibilityPcapsResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.MagicVisibilityPcapsPcapsCollectionResponse.Result {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .magicVisibilityPcapsPcapsResponseSimple(try Cloudflare.MagicVisibilityPcapsPcapsResponseSimple.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .magicVisibilityPcapsPcapsResponseFull(try Cloudflare.MagicVisibilityPcapsPcapsResponseFull.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .magicVisibilityPcapsPcapsResponseSimple(let value): try Cloudflare.MagicVisibilityPcapsPcapsResponseSimple.coder.json(value)
                case .magicVisibilityPcapsPcapsResponseFull(let value): try Cloudflare.MagicVisibilityPcapsPcapsResponseFull.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.MagicVisibilityPcapsPcapsCollectionResponse.Success {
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

extension Cloudflare.MagicVisibilityPcapsPcapsCollectionResponse {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case magicVisibilityPcapsPcapsResponseSimple(Cloudflare.MagicVisibilityPcapsPcapsResponseSimple)
        indirect case magicVisibilityPcapsPcapsResponseFull(Cloudflare.MagicVisibilityPcapsPcapsResponseFull)
        case other(JSON)
    }
}

extension Cloudflare.MagicVisibilityPcapsPcapsCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
