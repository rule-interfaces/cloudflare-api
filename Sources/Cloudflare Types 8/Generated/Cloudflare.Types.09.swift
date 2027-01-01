public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamVideos: Hashable, Sendable, JSON.Coded {
        @Named("allowedOrigins")
        public var allowedOrigins: [String]?
        @Named("clippedFrom")
        public var clippedFrom: String?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var creator: String?
        @Named("customerCode")
        public var customerCode: String?
        public var duration: Double?
        @Named("encodingMode")
        public var encodingMode: Cloudflare.StreamVideos.EncodingMode?
        public var input: Cloudflare.StreamInput?
        @Named("liveInput")
        public var liveInput: String?
        @Named("maxDurationSeconds")
        public var maxDurationSeconds: Int64?
        @Named("maxSizeBytes")
        public var maxSizeBytes: Int64?
        public var meta: JSON?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var playback: Cloudflare.StreamPlayback?
        public var preview: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("previewStatus")
        public var previewStatus: Cloudflare.StreamVideos.PreviewStatus?
        @Named("publicDetails")
        public var publicDetails: Cloudflare.StreamVideos.PublicDetails?
        @Named("readyToStream")
        public var readyToStream: Bool?
        @Named("readyToStreamAt")
        public var readyToStreamAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("requireSignedURLs")
        public var requireSignedUrls: Bool?
        @Named("scheduledDeletion")
        public var scheduledDeletion: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var size: Double?
        public var status: Cloudflare.StreamMediaStatus?
        public var thumbnail: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("thumbnailTimestampPct")
        public var thumbnailTimestampPct: Double?
        public var uid: String?
        @Named("uploadExpiry")
        public var uploadExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var uploaded: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var watermark: Cloudflare.StreamWatermarks?

        @inline(never)
        public init(
            allowedOrigins: [String]? = nil,
            clippedFrom: String? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            creator: String? = nil,
            customerCode: String? = nil,
            duration: Double? = nil,
            encodingMode: Cloudflare.StreamVideos.EncodingMode? = nil,
            input: Cloudflare.StreamInput? = nil,
            liveInput: String? = nil,
            maxDurationSeconds: Int64? = nil,
            maxSizeBytes: Int64? = nil,
            meta: JSON? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            playback: Cloudflare.StreamPlayback? = nil,
            preview: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            previewStatus: Cloudflare.StreamVideos.PreviewStatus? = nil,
            publicDetails: Cloudflare.StreamVideos.PublicDetails? = nil,
            readyToStream: Bool? = nil,
            readyToStreamAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            requireSignedUrls: Bool? = nil,
            scheduledDeletion: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            size: Double? = nil,
            status: Cloudflare.StreamMediaStatus? = nil,
            thumbnail: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            thumbnailTimestampPct: Double? = nil,
            uid: String? = nil,
            uploadExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            uploaded: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            watermark: Cloudflare.StreamWatermarks? = nil
        ) {
            self.allowedOrigins = allowedOrigins
            self.clippedFrom = clippedFrom
            self.created = created
            self.creator = creator
            self.customerCode = customerCode
            self.duration = duration
            self.encodingMode = encodingMode
            self.input = input
            self.liveInput = liveInput
            self.maxDurationSeconds = maxDurationSeconds
            self.maxSizeBytes = maxSizeBytes
            self.meta = meta
            self.modified = modified
            self.playback = playback
            self.preview = preview
            self.previewStatus = previewStatus
            self.publicDetails = publicDetails
            self.readyToStream = readyToStream
            self.readyToStreamAt = readyToStreamAt
            self.requireSignedUrls = requireSignedUrls
            self.scheduledDeletion = scheduledDeletion
            self.size = size
            self.status = status
            self.thumbnail = thumbnail
            self.thumbnailTimestampPct = thumbnailTimestampPct
            self.uid = uid
            self.uploadExpiry = uploadExpiry
            self.uploaded = uploaded
            self.watermark = watermark
        }
    }
}

extension Cloudflare.StreamVideos.EncodingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "previewFirst": .previewFirst
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .previewFirst: "previewFirst"
        case .other(let value): value
        }
    }
}

extension Cloudflare.StreamVideos.PreviewStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "ready": .ready
            case "error": .error
            case "not-eligible-container": .notEligibleContainer
            case "not-eligible-video-codec": .notEligibleVideoCodec
            case "not-eligible-audio-codec": .notEligibleAudioCodec
            case "not-eligible-resolution": .notEligibleResolution
            case "not-eligible-bitrate": .notEligibleBitrate
            case "not-eligible-gop": .notEligibleGop
            case "not-eligible-pixel-format": .notEligiblePixelFormat
            case "not-eligible-edit-list": .notEligibleEditList
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .ready: "ready"
        case .error: "error"
        case .notEligibleContainer: "not-eligible-container"
        case .notEligibleVideoCodec: "not-eligible-video-codec"
        case .notEligibleAudioCodec: "not-eligible-audio-codec"
        case .notEligibleResolution: "not-eligible-resolution"
        case .notEligibleBitrate: "not-eligible-bitrate"
        case .notEligibleGop: "not-eligible-gop"
        case .notEligiblePixelFormat: "not-eligible-pixel-format"
        case .notEligibleEditList: "not-eligible-edit-list"
        case .other(let value): value
        }
    }
}

extension Cloudflare.StreamVideos {
    public enum EncodingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case previewFirst
        case other(String)
    }
}

extension Cloudflare.StreamVideos {
    public enum PreviewStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case ready
        case error
        case notEligibleContainer
        case notEligibleVideoCodec
        case notEligibleAudioCodec
        case notEligibleResolution
        case notEligibleBitrate
        case notEligibleGop
        case notEligiblePixelFormat
        case notEligibleEditList
        case other(String)
    }
}

extension Cloudflare.StreamVideos {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicDetails: Hashable, Sendable, JSON.Coded {
        public var channelLink: String?
        public var logo: String?
        public var mediaId: Int64?
        public var shareLink: String?
        public var title: String?

        public init(channelLink: String? = nil, logo: String? = nil, mediaId: Int64? = nil, shareLink: String? = nil, title: String? = nil) {
            self.channelLink = channelLink
            self.logo = logo
            self.mediaId = mediaId
            self.shareLink = shareLink
            self.title = title
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamLiveInput2: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deleteRecordingAfterDays")
        public var deleteRecordingAfterDays: Int64?
        public var enabled: Bool?
        @Named("keysRotatedAt")
        public var keysRotatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var meta: JSON?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var playback: Cloudflare.StreamLiveInputPlayback?
        @Named("preferLowLatency")
        public var preferLowLatency: Bool?
        public var recording: Cloudflare.StreamLiveInputRecordingSettings?
        public var rtmps: Cloudflare.StreamInputRtmps?
        @Named("rtmpsPlayback")
        public var rtmpsPlayback: Cloudflare.StreamPlaybackRtmps?
        public var srt: Cloudflare.StreamInputSrt?
        @Named("srtPlayback")
        public var srtPlayback: Cloudflare.StreamPlaybackSrt?
        public var status: Cloudflare.StreamLiveInput2.Status?
        public var uid: String?
        @Named("webRTC")
        public var webRtc: Cloudflare.StreamInputWebrtc?
        @Named("webRTCPlayback")
        public var webRtcPlayback: Cloudflare.StreamPlaybackWebrtc?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deleteRecordingAfterDays: Int64? = nil,
            enabled: Bool? = nil,
            keysRotatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            meta: JSON? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            playback: Cloudflare.StreamLiveInputPlayback? = nil,
            preferLowLatency: Bool? = nil,
            recording: Cloudflare.StreamLiveInputRecordingSettings? = nil,
            rtmps: Cloudflare.StreamInputRtmps? = nil,
            rtmpsPlayback: Cloudflare.StreamPlaybackRtmps? = nil,
            srt: Cloudflare.StreamInputSrt? = nil,
            srtPlayback: Cloudflare.StreamPlaybackSrt? = nil,
            status: Cloudflare.StreamLiveInput2.Status? = nil,
            uid: String? = nil,
            webRtc: Cloudflare.StreamInputWebrtc? = nil,
            webRtcPlayback: Cloudflare.StreamPlaybackWebrtc? = nil
        ) {
            self.created = created
            self.deleteRecordingAfterDays = deleteRecordingAfterDays
            self.enabled = enabled
            self.keysRotatedAt = keysRotatedAt
            self.meta = meta
            self.modified = modified
            self.playback = playback
            self.preferLowLatency = preferLowLatency
            self.recording = recording
            self.rtmps = rtmps
            self.rtmpsPlayback = rtmpsPlayback
            self.srt = srt
            self.srtPlayback = srtPlayback
            self.status = status
            self.uid = uid
            self.webRtc = webRtc
            self.webRtcPlayback = webRtcPlayback
        }
    }
}

extension Cloudflare.StreamLiveInput2.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "connected": .connected
            case "reconnected": .reconnected
            case "reconnecting": .reconnecting
            case "client_disconnect": .clientDisconnect
            case "ttl_exceeded": .ttlExceeded
            case "failed_to_connect": .failedToConnect
            case "failed_to_reconnect": .failedToReconnect
            case "new_configuration_accepted": .newConfigurationAccepted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .connected: "connected"
        case .reconnected: "reconnected"
        case .reconnecting: "reconnecting"
        case .clientDisconnect: "client_disconnect"
        case .ttlExceeded: "ttl_exceeded"
        case .failedToConnect: "failed_to_connect"
        case .failedToReconnect: "failed_to_reconnect"
        case .newConfigurationAccepted: "new_configuration_accepted"
        case .other(let value): value
        }
    }
}

extension Cloudflare.StreamLiveInput2 {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connected
        case reconnected
        case reconnecting
        case clientDisconnect
        case ttlExceeded
        case failedToConnect
        case failedToReconnect
        case newConfigurationAccepted
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoqCloudflareJwtIssuer: Hashable, Sendable, JSON.Coded {
        public var cloudflareTokens: [Cloudflare.MoqCloudflareJwtToken]
        public let issuer: Cloudflare.MoqCloudflareJwtIssuer.Issuer
        public let type: Cloudflare.MoqCloudflareJwtIssuer.TypeValue

        public init(cloudflareTokens: [Cloudflare.MoqCloudflareJwtToken]) {
            self.cloudflareTokens = cloudflareTokens
            self.issuer = .cloudflare
            self.type = .cloudflareJwt
        }

        private init(cloudflareTokens: [Cloudflare.MoqCloudflareJwtToken], issuer: Cloudflare.MoqCloudflareJwtIssuer.Issuer, type: Cloudflare.MoqCloudflareJwtIssuer.TypeValue) {
            self.cloudflareTokens = cloudflareTokens
            self.issuer = issuer
            self.type = type
        }
    }
}

extension Cloudflare.MoqCloudflareJwtIssuer.Issuer {
    public var description: String { rawValue }
}

extension Cloudflare.MoqCloudflareJwtIssuer.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.MoqCloudflareJwtIssuer {
    public enum Issuer: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cloudflare
    }
}

extension Cloudflare.MoqCloudflareJwtIssuer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cloudflareJwt = "cloudflare_jwt"
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct OneAuthMethodDetail: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var humanInteractionRequired: Bool
        public var id: String
        public var instructions: Cloudflare.OneInstructions
        public var payloadExample: JSON?
        public var payloadSchema: JSON?
        public var redirectUrl: String?

        public init(
            displayName: String,
            humanInteractionRequired: Bool,
            id: String,
            instructions: Cloudflare.OneInstructions,
            payloadExample: JSON? = nil,
            payloadSchema: JSON? = nil,
            redirectUrl: String? = nil
        ) {
            self.displayName = displayName
            self.humanInteractionRequired = humanInteractionRequired
            self.id = id
            self.instructions = instructions
            self.payloadExample = payloadExample
            self.payloadSchema = payloadSchema
            self.redirectUrl = redirectUrl
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct OneApplicationList: Hashable, Sendable, JSON.Coded {
        public var authMethods: [Cloudflare.OneAuthMethodSummary]
        public var category: String
        public var description: String
        public var displayName: String
        public var dlpEnabled: Bool
        public var id: Cloudflare.OneApplicationList.Id
        public var permissions: [Cloudflare.OnePermission]
        public var supportedEnvironments: [String]
        public var useCases: [Cloudflare.OneUseCaseSummary]
        public var logo: String?

        public init(
            authMethods: [Cloudflare.OneAuthMethodSummary],
            category: String,
            description: String,
            displayName: String,
            dlpEnabled: Bool,
            id: Cloudflare.OneApplicationList.Id,
            permissions: [Cloudflare.OnePermission],
            supportedEnvironments: [String],
            useCases: [Cloudflare.OneUseCaseSummary],
            logo: String? = nil
        ) {
            self.authMethods = authMethods
            self.category = category
            self.description = description
            self.displayName = displayName
            self.dlpEnabled = dlpEnabled
            self.id = id
            self.permissions = permissions
            self.supportedEnvironments = supportedEnvironments
            self.useCases = useCases
            self.logo = logo
        }
    }
}

extension Cloudflare.OneApplicationList.Id {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANTHROPIC": .anthropic
            case "AWS": .aws
            case "BITBUCKET": .bitbucket
            case "BOX": .box
            case "CONFLUENCE": .confluence
            case "DROPBOX": .dropbox
            case "GITHUB": .github
            case "GOOGLE_CLOUD_PLATFORM": .googleCloudPlatform
            case "GOOGLE_WORKSPACE": .googleWorkspace
            case "JIRA": .jira
            case "MICROSOFT_INTERNAL": .microsoftInternal
            case "OPENAI": .openai
            case "SALESFORCE": .salesforce
            case "SERVICENOW": .servicenow
            case "SLACK": .slack
            case "ZOOM": .zoom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anthropic: "ANTHROPIC"
        case .aws: "AWS"
        case .bitbucket: "BITBUCKET"
        case .box: "BOX"
        case .confluence: "CONFLUENCE"
        case .dropbox: "DROPBOX"
        case .github: "GITHUB"
        case .googleCloudPlatform: "GOOGLE_CLOUD_PLATFORM"
        case .googleWorkspace: "GOOGLE_WORKSPACE"
        case .jira: "JIRA"
        case .microsoftInternal: "MICROSOFT_INTERNAL"
        case .openai: "OPENAI"
        case .salesforce: "SALESFORCE"
        case .servicenow: "SERVICENOW"
        case .slack: "SLACK"
        case .zoom: "ZOOM"
        case .other(let value): value
        }
    }
}

extension Cloudflare.OneApplicationList {
    public enum Id: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anthropic
        case aws
        case bitbucket
        case box
        case confluence
        case dropbox
        case github
        case googleCloudPlatform
        case googleWorkspace
        case jira
        case microsoftInternal
        case openai
        case salesforce
        case servicenow
        case slack
        case zoom
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct OneOAuthAppListItem: Hashable, Sendable, JSON.Coded {
        public var appliesToAllUsers: Bool
        public var id: String
        public var integration: Cloudflare.OneOAuthAppIntegration
        public var name: String
        public var permissionCount: Int64
        public var permissionTypes: [Cloudflare.OneOAuthPermissionType]
        public var userCount: Int64
        public var clientId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var enabled: Bool?
        public var publisher: String?

        public init(
            appliesToAllUsers: Bool,
            id: String,
            integration: Cloudflare.OneOAuthAppIntegration,
            name: String,
            permissionCount: Int64,
            permissionTypes: [Cloudflare.OneOAuthPermissionType],
            userCount: Int64,
            clientId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            enabled: Bool? = nil,
            publisher: String? = nil
        ) {
            self.appliesToAllUsers = appliesToAllUsers
            self.id = id
            self.integration = integration
            self.name = name
            self.permissionCount = permissionCount
            self.permissionTypes = permissionTypes
            self.userCount = userCount
            self.clientId = clientId
            self.createdAt = createdAt
            self.enabled = enabled
            self.publisher = publisher
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PagesSource: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.PagesSourceConfig
        public var type: Cloudflare.PagesSource.TypeValue

        public init(config: Cloudflare.PagesSourceConfig, type: Cloudflare.PagesSource.TypeValue) {
            self.config = config
            self.type = type
        }
    }
}

extension Cloudflare.PagesSource.TypeValue {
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

extension Cloudflare.PagesSource {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case github
        case gitlab
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PagesDeploymentConfigValues: Hashable, Sendable, JSON.Coded {
        public var alwaysUseLatestCompatibilityDate: Bool
        public var buildImageMajorVersion: Int64
        public var compatibilityDate: String
        public var compatibilityFlags: [String]
        public var failOpen: Bool
        public var usageModel: Cloudflare.PagesDeploymentConfigValues.UsageModel
        public var aiBindings: [String: Cloudflare.PagesDeploymentConfigValues.AiBindings]?
        public var analyticsEngineDatasets: [String: Cloudflare.PagesDeploymentConfigValues.AnalyticsEngineDatasets]?
        public var browsers: [String: JSON]?
        public var d1Databases: [String: Cloudflare.Group]?
        public var durableObjectNamespaces: [String: Cloudflare.DurableObjectNamespaces]?
        public var envVars: [String: Cloudflare.PagesDeploymentConfigValues.EnvVars?]?
        public var hyperdriveBindings: [String: Cloudflare.Group]?
        public var kvNamespaces: [String: Cloudflare.DurableObjectNamespaces]?
        public var limits: Cloudflare.Limits?
        public var mtlsCertificates: [String: Cloudflare.PagesDeploymentConfigValues.MtlsCertificates]?
        public var placement: Cloudflare.Placement?
        public var queueProducers: [String: Cloudflare.QueueProducers]?
        public var r2Buckets: [String: Cloudflare.PagesDeploymentConfigValues.R2Buckets]?
        public var services: [String: Cloudflare.PagesDeploymentConfigValues.Services]?
        public var vectorizeBindings: [String: Cloudflare.PagesDeploymentConfigValues.VectorizeBindings]?
        public var wranglerConfigHash: String?

        public init(
            alwaysUseLatestCompatibilityDate: Bool,
            buildImageMajorVersion: Int64,
            compatibilityDate: String,
            compatibilityFlags: [String],
            failOpen: Bool,
            usageModel: Cloudflare.PagesDeploymentConfigValues.UsageModel,
            aiBindings: [String: Cloudflare.PagesDeploymentConfigValues.AiBindings]? = nil,
            analyticsEngineDatasets: [String: Cloudflare.PagesDeploymentConfigValues.AnalyticsEngineDatasets]? = nil,
            browsers: [String: JSON]? = nil,
            d1Databases: [String: Cloudflare.Group]? = nil,
            durableObjectNamespaces: [String: Cloudflare.DurableObjectNamespaces]? = nil,
            envVars: [String: Cloudflare.PagesDeploymentConfigValues.EnvVars?]? = nil,
            hyperdriveBindings: [String: Cloudflare.Group]? = nil,
            kvNamespaces: [String: Cloudflare.DurableObjectNamespaces]? = nil,
            limits: Cloudflare.Limits? = nil,
            mtlsCertificates: [String: Cloudflare.PagesDeploymentConfigValues.MtlsCertificates]? = nil,
            placement: Cloudflare.Placement? = nil,
            queueProducers: [String: Cloudflare.QueueProducers]? = nil,
            r2Buckets: [String: Cloudflare.PagesDeploymentConfigValues.R2Buckets]? = nil,
            services: [String: Cloudflare.PagesDeploymentConfigValues.Services]? = nil,
            vectorizeBindings: [String: Cloudflare.PagesDeploymentConfigValues.VectorizeBindings]? = nil,
            wranglerConfigHash: String? = nil
        ) {
            self.alwaysUseLatestCompatibilityDate = alwaysUseLatestCompatibilityDate
            self.buildImageMajorVersion = buildImageMajorVersion
            self.compatibilityDate = compatibilityDate
            self.compatibilityFlags = compatibilityFlags
            self.failOpen = failOpen
            self.usageModel = usageModel
            self.aiBindings = aiBindings
            self.analyticsEngineDatasets = analyticsEngineDatasets
            self.browsers = browsers
            self.d1Databases = d1Databases
            self.durableObjectNamespaces = durableObjectNamespaces
            self.envVars = envVars
            self.hyperdriveBindings = hyperdriveBindings
            self.kvNamespaces = kvNamespaces
            self.limits = limits
            self.mtlsCertificates = mtlsCertificates
            self.placement = placement
            self.queueProducers = queueProducers
            self.r2Buckets = r2Buckets
            self.services = services
            self.vectorizeBindings = vectorizeBindings
            self.wranglerConfigHash = wranglerConfigHash
        }
    }
}

extension Cloudflare.PagesDeploymentConfigValues.EnvVars {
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

extension Cloudflare.PagesDeploymentConfigValues.UsageModel {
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

extension Cloudflare.PagesDeploymentConfigValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiBindings: Hashable, Sendable, JSON.Coded {
        public var projectId: String

        public init(projectId: String) {
            self.projectId = projectId
        }
    }
}

extension Cloudflare.PagesDeploymentConfigValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalyticsEngineDatasets: Hashable, Sendable, JSON.Coded {
        public var dataset: String

        public init(dataset: String) {
            self.dataset = dataset
        }
    }
}

extension Cloudflare.PagesDeploymentConfigValues {
    public enum EnvVars: Hashable, Sendable, JSON.Coded {
        indirect case pagesPlainTextEnvVar(Cloudflare.PagesPlainTextEnvVar)
        indirect case pagesSecretTextEnvVar(Cloudflare.PagesSecretTextEnvVar)
        case other(JSON)
    }
}

extension Cloudflare.PagesDeploymentConfigValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MtlsCertificates: Hashable, Sendable, JSON.Coded {
        public var certificateId: String

        public init(certificateId: String) {
            self.certificateId = certificateId
        }
    }
}

extension Cloudflare.PagesDeploymentConfigValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2Buckets: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var jurisdiction: String?

        public init(name: String, jurisdiction: String? = nil) {
            self.name = name
            self.jurisdiction = jurisdiction
        }
    }
}

extension Cloudflare.PagesDeploymentConfigValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Services: Hashable, Sendable, JSON.Coded {
        public var environment: String
        public var service: String
        public var entrypoint: String?

        public init(environment: String, service: String, entrypoint: String? = nil) {
            self.environment = environment
            self.service = service
            self.entrypoint = entrypoint
        }
    }
}

extension Cloudflare.PagesDeploymentConfigValues {
    public enum UsageModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case bundled
        case unbound
        case other(String)
    }
}

extension Cloudflare.PagesDeploymentConfigValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorizeBindings: Hashable, Sendable, JSON.Coded {
        public var indexName: String

        public init(indexName: String) {
            self.indexName = indexName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PagesDeploymentConfigValuesRequest: Hashable, Sendable, JSON.Coded {
        public var aiBindings: [String: Cloudflare.PagesDeploymentConfigValuesRequest.AiBindings?]?
        public var alwaysUseLatestCompatibilityDate: Bool?
        public var analyticsEngineDatasets: [String: Cloudflare.PagesDeploymentConfigValuesRequest.AnalyticsEngineDatasets?]?
        public var browsers: [String: JSON]?
        public var buildImageMajorVersion: Int64?
        public var compatibilityDate: String?
        public var compatibilityFlags: [String]?
        public var d1Databases: [String: Cloudflare.D1Databases?]?
        public var durableObjectNamespaces: [String: Cloudflare.DurableObjectNamespaces2?]?
        public var envVars: [String: Cloudflare.PagesDeploymentConfigValuesRequest.EnvVars?]?
        public var failOpen: Bool?
        public var hyperdriveBindings: [String: Cloudflare.D1Databases?]?
        public var kvNamespaces: [String: Cloudflare.DurableObjectNamespaces2?]?
        public var limits: Cloudflare.Limits?
        public var mtlsCertificates: [String: Cloudflare.PagesDeploymentConfigValuesRequest.MtlsCertificates?]?
        public var placement: Cloudflare.Placement?
        public var queueProducers: [String: Cloudflare.PagesDeploymentConfigValuesRequest.QueueProducers?]?
        public var r2Buckets: [String: Cloudflare.PagesDeploymentConfigValuesRequest.R2Buckets?]?
        public var services: [String: Cloudflare.PagesDeploymentConfigValuesRequest.Services?]?
        public var usageModel: Cloudflare.PagesDeploymentConfigValuesRequest.UsageModel?
        public var vectorizeBindings: [String: Cloudflare.PagesDeploymentConfigValuesRequest.VectorizeBindings?]?
        public var wranglerConfigHash: String?

        public init(
            aiBindings: [String: Cloudflare.PagesDeploymentConfigValuesRequest.AiBindings?]? = nil,
            alwaysUseLatestCompatibilityDate: Bool? = nil,
            analyticsEngineDatasets: [String: Cloudflare.PagesDeploymentConfigValuesRequest.AnalyticsEngineDatasets?]? = nil,
            browsers: [String: JSON]? = nil,
            buildImageMajorVersion: Int64? = nil,
            compatibilityDate: String? = nil,
            compatibilityFlags: [String]? = nil,
            d1Databases: [String: Cloudflare.D1Databases?]? = nil,
            durableObjectNamespaces: [String: Cloudflare.DurableObjectNamespaces2?]? = nil,
            envVars: [String: Cloudflare.PagesDeploymentConfigValuesRequest.EnvVars?]? = nil,
            failOpen: Bool? = nil,
            hyperdriveBindings: [String: Cloudflare.D1Databases?]? = nil,
            kvNamespaces: [String: Cloudflare.DurableObjectNamespaces2?]? = nil,
            limits: Cloudflare.Limits? = nil,
            mtlsCertificates: [String: Cloudflare.PagesDeploymentConfigValuesRequest.MtlsCertificates?]? = nil,
            placement: Cloudflare.Placement? = nil,
            queueProducers: [String: Cloudflare.PagesDeploymentConfigValuesRequest.QueueProducers?]? = nil,
            r2Buckets: [String: Cloudflare.PagesDeploymentConfigValuesRequest.R2Buckets?]? = nil,
            services: [String: Cloudflare.PagesDeploymentConfigValuesRequest.Services?]? = nil,
            usageModel: Cloudflare.PagesDeploymentConfigValuesRequest.UsageModel? = nil,
            vectorizeBindings: [String: Cloudflare.PagesDeploymentConfigValuesRequest.VectorizeBindings?]? = nil,
            wranglerConfigHash: String? = nil
        ) {
            self.aiBindings = aiBindings
            self.alwaysUseLatestCompatibilityDate = alwaysUseLatestCompatibilityDate
            self.analyticsEngineDatasets = analyticsEngineDatasets
            self.browsers = browsers
            self.buildImageMajorVersion = buildImageMajorVersion
            self.compatibilityDate = compatibilityDate
            self.compatibilityFlags = compatibilityFlags
            self.d1Databases = d1Databases
            self.durableObjectNamespaces = durableObjectNamespaces
            self.envVars = envVars
            self.failOpen = failOpen
            self.hyperdriveBindings = hyperdriveBindings
            self.kvNamespaces = kvNamespaces
            self.limits = limits
            self.mtlsCertificates = mtlsCertificates
            self.placement = placement
            self.queueProducers = queueProducers
            self.r2Buckets = r2Buckets
            self.services = services
            self.usageModel = usageModel
            self.vectorizeBindings = vectorizeBindings
            self.wranglerConfigHash = wranglerConfigHash
        }
    }
}

extension Cloudflare.PagesDeploymentConfigValuesRequest.EnvVars {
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

extension Cloudflare.PagesDeploymentConfigValuesRequest.UsageModel {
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

extension Cloudflare.PagesDeploymentConfigValuesRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiBindings: Hashable, Sendable, JSON.Coded {
        public var projectId: String

        public init(projectId: String) {
            self.projectId = projectId
        }
    }
}

extension Cloudflare.PagesDeploymentConfigValuesRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalyticsEngineDatasets: Hashable, Sendable, JSON.Coded {
        public var dataset: String

        public init(dataset: String) {
            self.dataset = dataset
        }
    }
}

extension Cloudflare.PagesDeploymentConfigValuesRequest {
    public enum EnvVars: Hashable, Sendable, JSON.Coded {
        indirect case pagesPlainTextEnvVar(Cloudflare.PagesPlainTextEnvVar)
        indirect case pagesSecretTextEnvVar(Cloudflare.PagesSecretTextEnvVar)
        case other(JSON)
    }
}

extension Cloudflare.PagesDeploymentConfigValuesRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MtlsCertificates: Hashable, Sendable, JSON.Coded {
        public var certificateId: String

        public init(certificateId: String) {
            self.certificateId = certificateId
        }
    }
}

extension Cloudflare.PagesDeploymentConfigValuesRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueProducers: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Cloudflare.PagesDeploymentConfigValuesRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2Buckets: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var jurisdiction: String?

        public init(name: String, jurisdiction: String? = nil) {
            self.name = name
            self.jurisdiction = jurisdiction
        }
    }
}

extension Cloudflare.PagesDeploymentConfigValuesRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Services: Hashable, Sendable, JSON.Coded {
        public var service: String
        public var entrypoint: String?
        public var environment: String?

        public init(service: String, entrypoint: String? = nil, environment: String? = nil) {
            self.service = service
            self.entrypoint = entrypoint
            self.environment = environment
        }
    }
}

extension Cloudflare.PagesDeploymentConfigValuesRequest {
    public enum UsageModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case bundled
        case unbound
        case other(String)
    }
}

extension Cloudflare.PagesDeploymentConfigValuesRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorizeBindings: Hashable, Sendable, JSON.Coded {
        public var indexName: String

        public init(indexName: String) {
            self.indexName = indexName
        }
    }
}
