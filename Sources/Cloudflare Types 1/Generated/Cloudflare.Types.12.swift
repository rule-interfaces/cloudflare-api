public import Cloudflare_Namespace
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clip: Hashable, Sendable, JSON.Coded {
        public var height: Double
        public var width: Double
        public var x: Double
        public var y: Double
        public var scale: Double?

        public init(height: Double, width: Double, x: Double, y: Double, scale: Double? = nil) {
            self.height = height
            self.width = width
            self.x = x
            self.y = y
            self.scale = scale
        }
    }
}

extension Cloudflare {
    public enum BrapiCrawlJsonValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case list([Cloudflare.BrapiCrawlJsonValue])
        indirect case object([String: Cloudflare.BrapiCrawlJsonValue])
        case other(JSON)
    }
}

extension Cloudflare.BrapiCrawlJsonValue {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cloudflare.BrapiCrawlJsonValue.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(Cloudflare.BrapiCrawlJsonValue.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .list(let value): try JSON.Array(Cloudflare.BrapiCrawlJsonValue.coder).json(value)
                case .object(let value): try JSON.Dictionary(Cloudflare.BrapiCrawlJsonValue.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsBuildTriggerMetadataResponse: Hashable, Sendable, JSON.Coded {
        public var author: String?
        public var branch: String?
        public var buildCommand: String?
        public var buildTokenName: String?
        public var buildTokenUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var buildTriggerSource: Cloudflare.BuildsBuildTriggerMetadataResponse.BuildTriggerSource?
        public var commitHash: String?
        public var commitMessage: String?
        public var deployCommand: String?
        public var environmentVariables: [String: String]?
        public var providerAccountName: String?
        public var providerType: Cloudflare.BuildsBuildTriggerMetadataResponse.ProviderType?
        public var repoName: String?
        public var rootDirectory: String?

        public init(
            author: String? = nil,
            branch: String? = nil,
            buildCommand: String? = nil,
            buildTokenName: String? = nil,
            buildTokenUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            buildTriggerSource: Cloudflare.BuildsBuildTriggerMetadataResponse.BuildTriggerSource? = nil,
            commitHash: String? = nil,
            commitMessage: String? = nil,
            deployCommand: String? = nil,
            environmentVariables: [String: String]? = nil,
            providerAccountName: String? = nil,
            providerType: Cloudflare.BuildsBuildTriggerMetadataResponse.ProviderType? = nil,
            repoName: String? = nil,
            rootDirectory: String? = nil
        ) {
            self.author = author
            self.branch = branch
            self.buildCommand = buildCommand
            self.buildTokenName = buildTokenName
            self.buildTokenUuid = buildTokenUuid
            self.buildTriggerSource = buildTriggerSource
            self.commitHash = commitHash
            self.commitMessage = commitMessage
            self.deployCommand = deployCommand
            self.environmentVariables = environmentVariables
            self.providerAccountName = providerAccountName
            self.providerType = providerType
            self.repoName = repoName
            self.rootDirectory = rootDirectory
        }
    }
}

extension Cloudflare.BuildsBuildTriggerMetadataResponse.BuildTriggerSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "push": .push
            case "pull_request": .pullRequest
            case "manual": .manual
            case "api": .api
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .push: "push"
        case .pullRequest: "pull_request"
        case .manual: "manual"
        case .api: "api"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BuildsBuildTriggerMetadataResponse.ProviderType {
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

extension Cloudflare.BuildsBuildTriggerMetadataResponse {
    public enum BuildTriggerSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case push
        case pullRequest
        case manual
        case api
        case other(String)
    }
}

extension Cloudflare.BuildsBuildTriggerMetadataResponse {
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
    public struct BuildsBuildSeedRepoInputFile: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var filename: String
        @Named("isBase64")
        public var isBase64: Bool?
        public var replace: String?

        public init(content: String, filename: String, isBase64: Bool? = nil, replace: String? = nil) {
            self.content = content
            self.filename = filename
            self.isBase64 = isBase64
            self.replace = replace
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsWorkerBuildSettings: Hashable, Sendable, JSON.Coded {
        public var buildCachingEnabled: Bool?
        public var buildCommand: String?
        public var buildTokenUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var deployCommand: String?
        public var environmentVariables: [String: Cloudflare.BuildsWorkerBuildSettings.EnvironmentVariables]?
        public var pathExcludes: [String]?
        public var pathIncludes: [String]?
        public var proposedDeployCommand: String?
        public var rootDirectory: String?

        public init(
            buildCachingEnabled: Bool? = nil,
            buildCommand: String? = nil,
            buildTokenUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            deployCommand: String? = nil,
            environmentVariables: [String: Cloudflare.BuildsWorkerBuildSettings.EnvironmentVariables]? = nil,
            pathExcludes: [String]? = nil,
            pathIncludes: [String]? = nil,
            proposedDeployCommand: String? = nil,
            rootDirectory: String? = nil
        ) {
            self.buildCachingEnabled = buildCachingEnabled
            self.buildCommand = buildCommand
            self.buildTokenUuid = buildTokenUuid
            self.deployCommand = deployCommand
            self.environmentVariables = environmentVariables
            self.pathExcludes = pathExcludes
            self.pathIncludes = pathIncludes
            self.proposedDeployCommand = proposedDeployCommand
            self.rootDirectory = rootDirectory
        }
    }
}

extension Cloudflare.BuildsWorkerBuildSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentVariables: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var isSecret: Bool
        public var value: String?

        public init(createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, isSecret: Bool, value: String? = nil) {
            self.createdOn = createdOn
            self.isSecret = isSecret
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsCreateWorkerGitRepositoryFunfettiInput: Hashable, Sendable, JSON.Coded {
        public var branch: String
        public var providerAccountId: String
        public var providerAccountName: String
        public var providerType: Cloudflare.BuildsCreateWorkerGitRepositoryFunfettiInput.ProviderType
        public var repoId: String
        public var repoName: String

        public init(
            branch: String,
            providerAccountId: String,
            providerAccountName: String,
            providerType: Cloudflare.BuildsCreateWorkerGitRepositoryFunfettiInput.ProviderType,
            repoId: String,
            repoName: String
        ) {
            self.branch = branch
            self.providerAccountId = providerAccountId
            self.providerAccountName = providerAccountName
            self.providerType = providerType
            self.repoId = repoId
            self.repoName = repoName
        }
    }
}

extension Cloudflare.BuildsCreateWorkerGitRepositoryFunfettiInput.ProviderType {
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

extension Cloudflare.BuildsCreateWorkerGitRepositoryFunfettiInput {
    public enum ProviderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case github
        case gitlab
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsCreateWorkerGitRepositoryGrantInput: Hashable, Sendable, JSON.Coded {
        public var branch: String
        public var grantId: String
        public var providerAccountId: String
        public var providerAccountName: String
        public var providerType: Cloudflare.BuildsCreateWorkerGitRepositoryGrantInput.ProviderType
        public var repoId: String
        public var repoName: String

        public init(
            branch: String,
            grantId: String,
            providerAccountId: String,
            providerAccountName: String,
            providerType: Cloudflare.BuildsCreateWorkerGitRepositoryGrantInput.ProviderType,
            repoId: String,
            repoName: String
        ) {
            self.branch = branch
            self.grantId = grantId
            self.providerAccountId = providerAccountId
            self.providerAccountName = providerAccountName
            self.providerType = providerType
            self.repoId = repoId
            self.repoName = repoName
        }
    }
}

extension Cloudflare.BuildsCreateWorkerGitRepositoryGrantInput.ProviderType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gitlab_internal": .gitlabInternal
            case "origin": .origin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gitlabInternal: "gitlab_internal"
        case .origin: "origin"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BuildsCreateWorkerGitRepositoryGrantInput {
    public enum ProviderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gitlabInternal
        case origin
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsWorkerGitRepository: Hashable, Sendable, JSON.Coded {
        public var branch: String?
        public var grantId: String?
        public var providerAccountId: String?
        public var providerAccountName: String?
        public var providerType: Cloudflare.BuildsWorkerGitRepository.ProviderType?
        public var repoId: String?
        public var repoName: String?

        public init(
            branch: String? = nil,
            grantId: String? = nil,
            providerAccountId: String? = nil,
            providerAccountName: String? = nil,
            providerType: Cloudflare.BuildsWorkerGitRepository.ProviderType? = nil,
            repoId: String? = nil,
            repoName: String? = nil
        ) {
            self.branch = branch
            self.grantId = grantId
            self.providerAccountId = providerAccountId
            self.providerAccountName = providerAccountName
            self.providerType = providerType
            self.repoId = repoId
            self.repoName = repoName
        }
    }
}

extension Cloudflare.BuildsWorkerGitRepository.ProviderType {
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

extension Cloudflare.BuildsWorkerGitRepository {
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
    public struct CallsApp: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var uid: String

        public init(created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, name: String, uid: String) {
            self.created = created
            self.modified = modified
            self.name = name
            self.uid = uid
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallsAppWithSecret: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var secret: String
        public var uid: String

        public init(created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, name: String, secret: String, uid: String) {
            self.created = created
            self.modified = modified
            self.name = name
            self.secret = secret
            self.uid = uid
        }
    }
}

extension Cloudflare.CallsAppWithSecret: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "created": created as Any,
                "modified": modified as Any,
                "name": name as Any,
                "secret": "hidden",
                "uid": uid as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallsTurnKeyObject: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var uid: String

        public init(created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, name: String, uid: String) {
            self.created = created
            self.modified = modified
            self.name = name
            self.uid = uid
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallsTurnKeyWithKey: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var secret: String
        public var uid: String

        public init(created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, name: String, secret: String, uid: String) {
            self.created = created
            self.modified = modified
            self.name = name
            self.secret = secret
            self.uid = uid
        }
    }
}

extension Cloudflare.CallsTurnKeyWithKey: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "created": created as Any,
                "modified": modified as Any,
                "name": name as Any,
                "secret": "hidden",
                "uid": uid as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct Account2: Hashable, Sendable, JSON.Coded {
        @Named("datasetIds")
        public var datasetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        @Named("mixesDatasetKinds")
        public var mixesDatasetKinds: Bool
        @Named("unresolvableDatasetIds")
        public var unresolvableDatasetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedBy")
        public var updatedBy: String?

        public init(
            datasetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            mixesDatasetKinds: Bool,
            unresolvableDatasetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedBy: String? = nil
        ) {
            self.datasetIds = datasetIds
            self.mixesDatasetKinds = mixesDatasetKinds
            self.unresolvableDatasetIds = unresolvableDatasetIds
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActorCategoryAnnotated: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var confidence: Double?
        public var tlp: String?

        public init(value: String, confidence: Double? = nil, tlp: String? = nil) {
            self.value = value
            self.confidence = confidence
            self.tlp = tlp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attacker2: Hashable, Sendable, JSON.Coded {
        public var buckets: [Cloudflare.Attacker2.Buckets]
        public var distinctValues: Int64
        public var withoutValue: Int64

        public init(buckets: [Cloudflare.Attacker2.Buckets], distinctValues: Int64, withoutValue: Int64) {
            self.buckets = buckets
            self.distinctValues = distinctValues
            self.withoutValue = withoutValue
        }
    }
}

extension Cloudflare.Attacker2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Buckets: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var value: String

        public init(count: Int64, value: String) {
            self.count = count
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcContainerInstanceConfiguration: Hashable, Sendable, JSON.Coded {
        public var disk: Int64
        public var memory: Int64
        public var vcpu: Double

        public init(disk: Int64, memory: Int64, vcpu: Double) {
            self.disk = disk
            self.memory = memory
            self.vcpu = vcpu
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcContainerInstanceTermination: Hashable, Sendable, JSON.Coded {
        public var placementId: String
        public var stoppedAt: String
        public var exitCode: Int64?
        public var lastSignal: Cloudflare.CcContainerInstanceTermination.LastSignal?
        public var requestedStopReason: String?
        public var runtimeReason: String?
        public var shutdownSignal: Int64?
        public var shutdownTrigger: String?

        public init(
            placementId: String,
            stoppedAt: String,
            exitCode: Int64? = nil,
            lastSignal: Cloudflare.CcContainerInstanceTermination.LastSignal? = nil,
            requestedStopReason: String? = nil,
            runtimeReason: String? = nil,
            shutdownSignal: Int64? = nil,
            shutdownTrigger: String? = nil
        ) {
            self.placementId = placementId
            self.stoppedAt = stoppedAt
            self.exitCode = exitCode
            self.lastSignal = lastSignal
            self.requestedStopReason = requestedStopReason
            self.runtimeReason = runtimeReason
            self.shutdownSignal = shutdownSignal
            self.shutdownTrigger = shutdownTrigger
        }
    }
}

extension Cloudflare.CcContainerInstanceTermination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LastSignal: Hashable, Sendable, JSON.Coded {
        public var requestedAt: String
        public var signal: Int64

        public init(requestedAt: String, signal: Int64) {
            self.requestedAt = requestedAt
            self.signal = signal
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcContainerInstanceLocation: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var region: String

        public init(name: String, region: String) {
            self.name = name
            self.region = region
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcContainerInstanceStatus: Hashable, Sendable, JSON.Coded {
        public var state: Cloudflare.CcContainerInstanceStatus.State
        public var updatedAt: String
        public var exitCode: Int64?

        public init(state: Cloudflare.CcContainerInstanceStatus.State, updatedAt: String, exitCode: Int64? = nil) {
            self.state = state
            self.updatedAt = updatedAt
            self.exitCode = exitCode
        }
    }
}

extension Cloudflare.CcContainerInstanceStatus.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "provisioning": .provisioning
            case "running": .running
            case "failed": .failed
            case "stopping": .stopping
            case "stopped": .stopped
            case "unhealthy": .unhealthy
            case "inactive": .inactive
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .provisioning: "provisioning"
        case .running: "running"
        case .failed: "failed"
        case .stopping: "stopping"
        case .stopped: "stopped"
        case .unhealthy: "unhealthy"
        case .inactive: "inactive"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CcContainerInstanceStatus {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provisioning
        case running
        case failed
        case stopping
        case stopped
        case unhealthy
        case inactive
        case unknown
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcUserSSHPublicKey: Hashable, Sendable, JSON.Coded {
        public var publicKey: String
        public var name: String?

        public init(publicKey: String, name: String? = nil) {
            self.publicKey = publicKey
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcWranglerSSHConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var port: Int64?

        public init(enabled: Bool? = nil, port: Int64? = nil) {
            self.enabled = enabled
            self.port = port
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcObservabilityLogs: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcEnvironmentVariable: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcApplicationRolloutProgress: Hashable, Sendable, JSON.Coded {
        public var currentStep: Int64
        public var totalInstances: Int64
        public var totalSteps: Int64
        public var updatedInstances: Int64
        public var versionDistribution: Cloudflare.CcApplicationRolloutProgress.VersionDistribution?

        public init(currentStep: Int64, totalInstances: Int64, totalSteps: Int64, updatedInstances: Int64, versionDistribution: Cloudflare.CcApplicationRolloutProgress.VersionDistribution? = nil) {
            self.currentStep = currentStep
            self.totalInstances = totalInstances
            self.totalSteps = totalSteps
            self.updatedInstances = updatedInstances
            self.versionDistribution = versionDistribution
        }
    }
}

extension Cloudflare.CcApplicationRolloutProgress {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VersionDistribution: Hashable, Sendable, JSON.Coded {
        public var currentVersionInstances: Int64?
        public var currentVersionPercentage: Int64?
        public var targetVersionInstances: Int64?
        public var targetVersionPercentage: Int64?

        public init(currentVersionInstances: Int64? = nil, currentVersionPercentage: Int64? = nil, targetVersionInstances: Int64? = nil, targetVersionPercentage: Int64? = nil) {
            self.currentVersionInstances = currentVersionInstances
            self.currentVersionPercentage = currentVersionPercentage
            self.targetVersionInstances = targetVersionInstances
            self.targetVersionPercentage = targetVersionPercentage
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcSecretsStoreRef: Hashable, Sendable, JSON.Coded {
        public var secretName: String
        public var storeId: String

        public init(secretName: String, storeId: String) {
            self.secretName = secretName
            self.storeId = storeId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcAccountUsageMaximum: Hashable, Sendable, JSON.Coded {
        public var diskMb: Int64
        public var memoryMib: Int64
        public var vcpus: Double

        public init(diskMb: Int64, memoryMib: Int64, vcpus: Double) {
            self.diskMb = diskMb
            self.memoryMib = memoryMib
            self.vcpus = vcpus
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcAccountUsageResources: Hashable, Sendable, JSON.Coded {
        public var diskMb: Int64
        public var instances: Int64
        public var memoryMib: Int64
        public var vcpus: Double

        public init(diskMb: Int64, instances: Int64, memoryMib: Int64, vcpus: Double) {
            self.diskMb = diskMb
            self.instances = instances
            self.memoryMib = memoryMib
            self.vcpus = vcpus
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcAccountUsageUtilization: Hashable, Sendable, JSON.Coded {
        public var diskMb: Double?
        public var memoryMib: Double?
        public var vcpus: Double?

        public init(diskMb: Double? = nil, memoryMib: Double? = nil, vcpus: Double? = nil) {
            self.diskMb = diskMb
            self.memoryMib = memoryMib
            self.vcpus = vcpus
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareK2K2StreamCorsOptions: Hashable, Sendable, JSON.Coded {
        public var origins: [String]?

        public init(origins: [String]? = nil) {
            self.origins = origins
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaAuditLogsV2HistoryResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var historyStatus: Cloudflare.AaaAuditLogsV2HistoryResultInfo.HistoryStatus
        public var cursor: String?

        public init(count: Int64, historyStatus: Cloudflare.AaaAuditLogsV2HistoryResultInfo.HistoryStatus, cursor: String? = nil) {
            self.count = count
            self.historyStatus = historyStatus
            self.cursor = cursor
        }
    }
}

extension Cloudflare.AaaAuditLogsV2HistoryResultInfo.HistoryStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exact": .exact
            case "approximate": .approximate
            case "unavailable": .unavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exact: "exact"
        case .approximate: "approximate"
        case .unavailable: "unavailable"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AaaAuditLogsV2HistoryResultInfo {
    public enum HistoryStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case approximate
        case unavailable
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: String?
        public var cursor: String?

        public init(count: String? = nil, cursor: String? = nil) {
            self.count = count
            self.cursor = cursor
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedDdosProtectionDnsProtectionRule: Hashable, Sendable, JSON.Coded {
        public var blockAnyQueries: Bool
        public var burstSensitivity: String
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var mode: String
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var profileSensitivity: String
        public var rateSensitivity: String
        public var scope: String

        public init(
            blockAnyQueries: Bool,
            burstSensitivity: String,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            mode: String,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            profileSensitivity: String,
            rateSensitivity: String,
            scope: String
        ) {
            self.blockAnyQueries = blockAnyQueries
            self.burstSensitivity = burstSensitivity
            self.createdOn = createdOn
            self.id = id
            self.mode = mode
            self.modifiedOn = modifiedOn
            self.name = name
            self.profileSensitivity = profileSensitivity
            self.rateSensitivity = rateSensitivity
            self.scope = scope
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedDdosProtectionInfraPrefix: Hashable, Sendable, JSON.Coded {
        public var comment: String
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var enabled: Bool
        public var id: String
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var prefix: String

        public init(comment: String, createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, enabled: Bool, id: String, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, prefix: String) {
            self.comment = comment
            self.createdOn = createdOn
            self.enabled = enabled
            self.id = id
            self.modifiedOn = modifiedOn
            self.prefix = prefix
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedDdosProtectionPrefix: Hashable, Sendable, JSON.Coded {
        public var comment: String
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var excluded: Bool
        public var id: String
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var prefix: String

        public init(comment: String, createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, excluded: Bool, id: String, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, prefix: String) {
            self.comment = comment
            self.createdOn = createdOn
            self.excluded = excluded
            self.id = id
            self.modifiedOn = modifiedOn
            self.prefix = prefix
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedDdosProtectionExpressionFilter: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var expression: String
        public var id: String
        public var mode: String
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, expression: String, id: String, mode: String, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.createdOn = createdOn
            self.expression = expression
            self.id = id
            self.mode = mode
            self.modifiedOn = modifiedOn
        }
    }
}
