public import Cloudflare_Namespace
public import Cloudflare_Types_1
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
    public struct TeamsDevicesCustomS2sConfigRequest: Hashable, Sendable, JSON.Coded {
        public var accessClientId: String
        public var accessClientSecret: String
        public var apiUrl: String

        public init(accessClientId: String, accessClientSecret: String, apiUrl: String) {
            self.accessClientId = accessClientId
            self.accessClientSecret = accessClientSecret
            self.apiUrl = apiUrl
        }
    }
}

extension Cloudflare.TeamsDevicesCustomS2sConfigRequest: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "accessClientId": accessClientId as Any,
                "accessClientSecret": "hidden",
                "apiUrl": apiUrl as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesMatchItem: Hashable, Sendable, JSON.Coded {
        public var platform: Cloudflare.TeamsDevicesMatchItem.Platform?

        public init(platform: Cloudflare.TeamsDevicesMatchItem.Platform? = nil) {
            self.platform = platform
        }
    }
}

extension Cloudflare.TeamsDevicesMatchItem.Platform {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "windows": .windows
            case "mac": .mac
            case "linux": .linux
            case "android": .android
            case "ios": .ios
            case "chromeos": .chromeos
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .windows: "windows"
        case .mac: "mac"
        case .linux: "linux"
        case .android: "android"
        case .ios: "ios"
        case .chromeos: "chromeos"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TeamsDevicesMatchItem {
    public enum Platform: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case windows
        case mac
        case linux
        case android
        case ios
        case chromeos
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesOverrideCodes: Hashable, Sendable, JSON.Coded {
        public var disableForTime: [String: String]?

        public init(disableForTime: [String: String]? = nil) {
            self.disableForTime = disableForTime
        }
    }
}

extension Cloudflare.TeamsDevicesOverrideCodes: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "disableForTime": disableForTime.map { _ in "hidden" } as Any
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result36: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    public enum Scope: Hashable, Sendable, JSON.Coded {
        indirect case account(Cloudflare.Scope.Account)
        indirect case sendingDomain(Cloudflare.Scope.SendingDomain)
        case other(JSON)
    }
}

extension Cloudflare.Scope.Account.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Scope.Account {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case account
    }
}

extension Cloudflare.Scope.SendingDomain.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Scope.SendingDomain {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendingDomain = "sending_domain"
    }
}

extension Cloudflare.Scope {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("sending_domain") { return .sendingDomain(try Cloudflare.Scope.SendingDomain.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("account") { return .account(try Cloudflare.Scope.Account.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .account(let value): try Cloudflare.Scope.Account.coder.json(value)
                case .sendingDomain(let value): try Cloudflare.Scope.SendingDomain.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Scope {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Account: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.Scope.Account.TypeValue

        public init() {
            self.type = .account
        }

        private init(type: Cloudflare.Scope.Account.TypeValue) {
            self.type = type
        }
    }
}

extension Cloudflare.Scope {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendingDomain: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.Scope.SendingDomain.TypeValue
        public var value: String

        public init(value: String) {
            self.value = value
            self.type = .sendingDomain
        }

        private init(type: Cloudflare.Scope.SendingDomain.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result39: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reboot: Hashable, Sendable, JSON.Coded {
        public var purge: Bool?

        public init(purge: Bool? = nil) {
            self.purge = purge
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamWatermarkAtUpload: Hashable, Sendable, JSON.Coded {
        public var uid: String?

        public init(uid: String? = nil) {
            self.uid = uid
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamLiveInputRecordingSettings: Hashable, Sendable, JSON.Coded {
        @Named("allowedOrigins")
        public var allowedOrigins: [String]?
        @Named("hideLiveViewerCount")
        public var hideLiveViewerCount: Bool?
        public var mode: Cloudflare.StreamLiveInputRecordingSettings.Mode?
        @Named("requireSignedURLs")
        public var requireSignedUrls: Bool?
        @Named("timeoutSeconds")
        public var timeoutSeconds: Int64?

        public init(
            allowedOrigins: [String]? = nil,
            hideLiveViewerCount: Bool? = nil,
            mode: Cloudflare.StreamLiveInputRecordingSettings.Mode? = nil,
            requireSignedUrls: Bool? = nil,
            timeoutSeconds: Int64? = nil
        ) {
            self.allowedOrigins = allowedOrigins
            self.hideLiveViewerCount = hideLiveViewerCount
            self.mode = mode
            self.requireSignedUrls = requireSignedUrls
            self.timeoutSeconds = timeoutSeconds
        }
    }
}

extension Cloudflare.StreamLiveInputRecordingSettings.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "automatic": .automatic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .automatic: "automatic"
        case .other(let value): value
        }
    }
}

extension Cloudflare.StreamLiveInputRecordingSettings {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case automatic
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamAccessRules: Hashable, Sendable, JSON.Coded {
        public var action: Cloudflare.StreamAccessRules.Action?
        public var country: [String]?
        public var ip: [String]?
        public var type: Cloudflare.StreamAccessRules.TypeValue?

        public init(action: Cloudflare.StreamAccessRules.Action? = nil, country: [String]? = nil, ip: [String]? = nil, type: Cloudflare.StreamAccessRules.TypeValue? = nil) {
            self.action = action
            self.country = country
            self.ip = ip
            self.type = type
        }
    }
}

extension Cloudflare.StreamAccessRules.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension Cloudflare.StreamAccessRules.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "any": .any
            case "ip.src": .ipSrc
            case "ip.geoip.country": .ipGeoipCountry
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .any: "any"
        case .ipSrc: "ip.src"
        case .ipGeoipCountry: "ip.geoip.country"
        case .other(let value): value
        }
    }
}

extension Cloudflare.StreamAccessRules {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case other(String)
    }
}

extension Cloudflare.StreamAccessRules {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case ipSrc
        case ipGeoipCountry
        case other(String)
    }
}

extension Cloudflare {
    public enum SendTo: Hashable, Sendable, JSON.Coded {
        indirect case cloudflare(Cloudflare.SendTo.CloudflareValue)
        indirect case destination(Cloudflare.SendTo.Destination)
        case other(JSON)
    }
}

extension Cloudflare.SendTo.CloudflareValue.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.SendTo.CloudflareValue {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cloudflare
    }
}

extension Cloudflare.SendTo.Destination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.SendTo.Destination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case destination
    }
}

extension Cloudflare.SendTo {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("destination") { return .destination(try Cloudflare.SendTo.Destination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("cloudflare") { return .cloudflare(try Cloudflare.SendTo.CloudflareValue.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cloudflare(let value): try Cloudflare.SendTo.CloudflareValue.coder.json(value)
                case .destination(let value): try Cloudflare.SendTo.Destination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.SendTo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareValue: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.SendTo.CloudflareValue.TypeValue

        public init() {
            self.type = .cloudflare
        }

        private init(type: Cloudflare.SendTo.CloudflareValue.TypeValue) {
            self.type = type
        }
    }
}

extension Cloudflare.SendTo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Destination: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Cloudflare.SendTo.Destination.TypeValue

        public init(name: String) {
            self.name = name
            self.type = .destination
        }

        private init(name: String, type: Cloudflare.SendTo.Destination.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source6: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.Source6.Config
        public var type: Cloudflare.Source6.TypeValue

        public init(config: Cloudflare.Source6.Config, type: Cloudflare.Source6.TypeValue) {
            self.config = config
            self.type = type
        }
    }
}

extension Cloudflare.Source6.Config.PreviewDeploymentSetting {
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

extension Cloudflare.Source6.Config {
    public enum PreviewDeploymentSetting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case none
        case custom
        case other(String)
    }
}

extension Cloudflare.Source6.TypeValue {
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

extension Cloudflare.Source6 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var deploymentsEnabled: Bool?
        public var owner: String?
        public var ownerId: String?
        public var pathExcludes: [String]?
        public var pathIncludes: [String]?
        public var prCommentsEnabled: Bool?
        public var previewBranchExcludes: [String]?
        public var previewBranchIncludes: [String]?
        public var previewDeploymentSetting: Cloudflare.Source6.Config.PreviewDeploymentSetting?
        public var productionBranch: String?
        public var productionDeploymentsEnabled: Bool?
        public var repoId: String?
        public var repoName: String?

        public init(
            deploymentsEnabled: Bool? = nil,
            owner: String? = nil,
            ownerId: String? = nil,
            pathExcludes: [String]? = nil,
            pathIncludes: [String]? = nil,
            prCommentsEnabled: Bool? = nil,
            previewBranchExcludes: [String]? = nil,
            previewBranchIncludes: [String]? = nil,
            previewDeploymentSetting: Cloudflare.Source6.Config.PreviewDeploymentSetting? = nil,
            productionBranch: String? = nil,
            productionDeploymentsEnabled: Bool? = nil,
            repoId: String? = nil,
            repoName: String? = nil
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

extension Cloudflare.Source6 {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case github
        case gitlab
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result40: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var id: String
        public var modifiedAt: String
        public var name: String
        public var sql: String
        public var status: String

        public init(createdAt: String, id: String, modifiedAt: String, name: String, sql: String, status: String) {
            self.createdAt = createdAt
            self.id = id
            self.modifiedAt = modifiedAt
            self.name = name
            self.sql = sql
            self.status = status
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Retries: Hashable, Sendable, JSON.Coded {
        public var delaySeconds: Int64?
        public var leaseId: String?

        public init(delaySeconds: Int64? = nil, leaseId: String? = nil) {
            self.delaySeconds = delaySeconds
            self.leaseId = leaseId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct RealtimekitLivestreamSession: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var ingestSeconds: Double
        public var livestreamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var viewerSeconds: Double
        public var errMessage: String?
        public var invokedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var stoppedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            ingestSeconds: Double,
            livestreamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            viewerSeconds: Double,
            errMessage: String? = nil,
            invokedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            stoppedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.ingestSeconds = ingestSeconds
            self.livestreamId = livestreamId
            self.updatedAt = updatedAt
            self.viewerSeconds = viewerSeconds
            self.errMessage = errMessage
            self.invokedTime = invokedTime
            self.startedTime = startedTime
            self.stoppedTime = stoppedTime
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct RealtimekitLivestream: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var disabled: Bool
        public var externalId: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var ingestServer: String
        public var manualIngest: Bool
        public var playbackUrl: String
        public var status: Cloudflare.RealtimekitLivestream.Status
        public var streamKey: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var meetingId: String?
        public var name: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            disabled: Bool,
            externalId: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            ingestServer: String,
            manualIngest: Bool,
            playbackUrl: String,
            status: Cloudflare.RealtimekitLivestream.Status,
            streamKey: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            meetingId: String? = nil,
            name: String? = nil
        ) {
            self.createdAt = createdAt
            self.disabled = disabled
            self.externalId = externalId
            self.id = id
            self.ingestServer = ingestServer
            self.manualIngest = manualIngest
            self.playbackUrl = playbackUrl
            self.status = status
            self.streamKey = streamKey
            self.updatedAt = updatedAt
            self.meetingId = meetingId
            self.name = name
        }
    }
}

extension Cloudflare.RealtimekitLivestream.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LIVE": .live
            case "IDLE": .idle
            case "ERRORED": .errored
            case "INVOKED": .invoked
            case "METRICS_READY": .metricsReady
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .live: "LIVE"
        case .idle: "IDLE"
        case .errored: "ERRORED"
        case .invoked: "INVOKED"
        case .metricsReady: "METRICS_READY"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RealtimekitLivestream {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case idle
        case errored
        case invoked
        case metricsReady
        case other(String)
    }
}

extension Cloudflare.RealtimekitLivestream: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "createdAt": createdAt as Any,
                "disabled": disabled as Any,
                "externalId": externalId as Any,
                "id": id as Any,
                "ingestServer": ingestServer as Any,
                "manualIngest": manualIngest as Any,
                "playbackUrl": playbackUrl as Any,
                "status": status as Any,
                "streamKey": "hidden",
                "updatedAt": updatedAt as Any,
                "meetingId": meetingId as Any,
                "name": name as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitPagingInfo: Hashable, Sendable, JSON.Coded {
        public var endOffset: Double
        public var startOffset: Double
        public var totalCount: Int64

        public init(endOffset: Double, startOffset: Double, totalCount: Int64) {
            self.endOffset = endOffset
            self.startOffset = startOffset
            self.totalCount = totalCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitActionParticipant: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitActiveSession: Hashable, Sendable, JSON.Coded {
        public var associatedId: String
        public var createdAt: String
        public var id: String
        public var liveParticipants: Double
        public var maxConcurrentParticipants: Double
        public var meetingDisplayName: String
        public var minutesConsumed: Double
        public var organizationId: String
        public var startedAt: String
        public var status: Cloudflare.RealtimekitActiveSession.Status
        public var type: Cloudflare.RealtimekitActiveSession.TypeValue
        public var updatedAt: String
        public var breakoutRooms: [Cloudflare.RealtimekitActiveSession]?
        public var endedAt: String?

        public init(
            associatedId: String,
            createdAt: String,
            id: String,
            liveParticipants: Double,
            maxConcurrentParticipants: Double,
            meetingDisplayName: String,
            minutesConsumed: Double,
            organizationId: String,
            startedAt: String,
            status: Cloudflare.RealtimekitActiveSession.Status,
            type: Cloudflare.RealtimekitActiveSession.TypeValue,
            updatedAt: String,
            breakoutRooms: [Cloudflare.RealtimekitActiveSession]? = nil,
            endedAt: String? = nil
        ) {
            self.associatedId = associatedId
            self.createdAt = createdAt
            self.id = id
            self.liveParticipants = liveParticipants
            self.maxConcurrentParticipants = maxConcurrentParticipants
            self.meetingDisplayName = meetingDisplayName
            self.minutesConsumed = minutesConsumed
            self.organizationId = organizationId
            self.startedAt = startedAt
            self.status = status
            self.type = type
            self.updatedAt = updatedAt
            self.breakoutRooms = breakoutRooms
            self.endedAt = endedAt
        }
    }
}

extension Cloudflare.RealtimekitActiveSession.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LIVE": .live
            case "ENDED": .ended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .live: "LIVE"
        case .ended: "ENDED"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RealtimekitActiveSession.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "meeting": .meeting
            case "livestream": .livestream
            case "participant": .participant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .meeting: "meeting"
        case .livestream: "livestream"
        case .participant: "participant"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RealtimekitActiveSession {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case ended
        case other(String)
    }
}

extension Cloudflare.RealtimekitActiveSession {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case meeting
        case livestream
        case participant
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitParticipant: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var customParticipantId: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var presetName: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String?
        public var picture: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            customParticipantId: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            presetName: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String? = nil,
            picture: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.createdAt = createdAt
            self.customParticipantId = customParticipantId
            self.id = id
            self.presetName = presetName
            self.updatedAt = updatedAt
            self.name = name
            self.picture = picture
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitParticipantTokenValidity: Hashable, Sendable, JSON.Coded {
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.expiresOn = expiresOn
            self.notBefore = notBefore
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitMeetingSip: Hashable, Sendable, JSON.Coded {
        public var password: String
        public var sipUri: String
        public var username: String

        public init(password: String, sipUri: String, username: String) {
            self.password = password
            self.sipUri = sipUri
            self.username = username
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitPresetListItem: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitRecording: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var invokedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var outputFileName: String
        public var status: Cloudflare.RealtimekitRecording.Status
        public var audioDownloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var downloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var downloadUrlExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fileSize: Double?
        public var recordingDuration: Int64?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var startedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var stoppedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            invokedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            outputFileName: String,
            status: Cloudflare.RealtimekitRecording.Status,
            audioDownloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            downloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            downloadUrlExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fileSize: Double? = nil,
            recordingDuration: Int64? = nil,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            startedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            stoppedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.invokedTime = invokedTime
            self.outputFileName = outputFileName
            self.status = status
            self.audioDownloadUrl = audioDownloadUrl
            self.downloadUrl = downloadUrl
            self.downloadUrlExpiry = downloadUrlExpiry
            self.fileSize = fileSize
            self.recordingDuration = recordingDuration
            self.sessionId = sessionId
            self.startedTime = startedTime
            self.stoppedTime = stoppedTime
        }
    }
}

extension Cloudflare.RealtimekitRecording.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INVOKED": .invoked
            case "RECORDING": .recording
            case "UPLOADING": .uploading
            case "UPLOADED": .uploaded
            case "ERRORED": .errored
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invoked: "INVOKED"
        case .recording: "RECORDING"
        case .uploading: "UPLOADING"
        case .uploaded: "UPLOADED"
        case .errored: "ERRORED"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RealtimekitRecording {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoked
        case recording
        case uploading
        case uploaded
        case errored
        case paused
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitTrackConfigLayer: Hashable, Sendable, JSON.Coded {
        @Absent(Cloudflare.RealtimekitTrackConfigLayer.MediaKind.audio)
        public let mediaKind: Cloudflare.RealtimekitTrackConfigLayer.MediaKind
        public var fileNamePrefix: String?

        public init(fileNamePrefix: String? = nil) {
            self.fileNamePrefix = fileNamePrefix
            self.mediaKind = .audio
        }

        private init(mediaKind: Cloudflare.RealtimekitTrackConfigLayer.MediaKind, fileNamePrefix: String?) {
            self.mediaKind = mediaKind
            self.fileNamePrefix = fileNamePrefix
        }
    }
}

extension Cloudflare.RealtimekitTrackConfigLayer.MediaKind {
    public var description: String { rawValue }
}

extension Cloudflare.RealtimekitTrackConfigLayer {
    public enum MediaKind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case audio
    }
}
