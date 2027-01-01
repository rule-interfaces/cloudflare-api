public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationPoliciesPolicyCollection: Hashable, Sendable, JSON.Coded {
        public var policies: [Cloudflare.OrganizationPoliciesPolicySummary]

        public init(policies: [Cloudflare.OrganizationPoliciesPolicySummary]) {
            self.policies = policies
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallRule: Hashable, Sendable, JSON.Coded {
        public var allowedModes: [Cloudflare.FirewallRule.AllowedModes]
        public var configuration: Cloudflare.FirewallConfiguration
        public var id: String
        public var mode: Cloudflare.FirewallRule.Mode
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notes: String?

        public init(
            allowedModes: [Cloudflare.FirewallRule.AllowedModes],
            configuration: Cloudflare.FirewallConfiguration,
            id: String,
            mode: Cloudflare.FirewallRule.Mode,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notes: String? = nil
        ) {
            self.allowedModes = allowedModes
            self.configuration = configuration
            self.id = id
            self.mode = mode
            self.createdOn = createdOn
            self.modifiedOn = modifiedOn
            self.notes = notes
        }
    }
}

extension Cloudflare.FirewallRule.AllowedModes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "challenge": .challenge
            case "whitelist": .whitelist
            case "js_challenge": .jsChallenge
            case "managed_challenge": .managedChallenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .challenge: "challenge"
        case .whitelist: "whitelist"
        case .jsChallenge: "js_challenge"
        case .managedChallenge: "managed_challenge"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FirewallRule.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "challenge": .challenge
            case "whitelist": .whitelist
            case "js_challenge": .jsChallenge
            case "managed_challenge": .managedChallenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .challenge: "challenge"
        case .whitelist: "whitelist"
        case .jsChallenge: "js_challenge"
        case .managedChallenge: "managed_challenge"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FirewallRule {
    public enum AllowedModes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case challenge
        case whitelist
        case jsChallenge
        case managedChallenge
        case other(String)
    }
}

extension Cloudflare.FirewallRule {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case challenge
        case whitelist
        case jsChallenge
        case managedChallenge
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsUserTenantEntitlement: Hashable, Sendable, JSON.Coded {
        public var allocation: Cloudflare.OrganizationsUserTenantAllocation
        public var feature: Cloudflare.OrganizationsFeature

        public init(allocation: Cloudflare.OrganizationsUserTenantAllocation, feature: Cloudflare.OrganizationsFeature) {
            self.allocation = allocation
            self.feature = feature
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KaminoEnvironmentsResult: Hashable, Sendable, JSON.Coded {
        public var environments: [Cloudflare.KaminoEnvironment]

        public init(environments: [Cloudflare.KaminoEnvironment]) {
            self.environments = environments
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FraudFraudSettings: Hashable, Sendable, JSON.Coded {
        public var authenticationSettings: Cloudflare.FraudAuthenticationSettings?
        public var userProfiles: Cloudflare.FraudFraudSettings.UserProfiles?
        public var usernameExpressions: [String]?

        public init(authenticationSettings: Cloudflare.FraudAuthenticationSettings? = nil, userProfiles: Cloudflare.FraudFraudSettings.UserProfiles? = nil, usernameExpressions: [String]? = nil) {
            self.authenticationSettings = authenticationSettings
            self.userProfiles = userProfiles
            self.usernameExpressions = usernameExpressions
        }
    }
}

extension Cloudflare.FraudFraudSettings.UserProfiles {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FraudFraudSettings {
    public enum UserProfiles: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservatoryAvailabilities: Hashable, Sendable, JSON.Coded {
        public var quota: Cloudflare.ObservatoryAvailabilities.Quota?
        public var regions: [Cloudflare.ObservatoryLabeledRegion]?
        @Named("regionsPerPlan")
        public var regionsPerPlan: Cloudflare.ObservatoryAvailabilities.RegionsPerPlan?

        public init(
            quota: Cloudflare.ObservatoryAvailabilities.Quota? = nil,
            regions: [Cloudflare.ObservatoryLabeledRegion]? = nil,
            regionsPerPlan: Cloudflare.ObservatoryAvailabilities.RegionsPerPlan? = nil
        ) {
            self.quota = quota
            self.regions = regions
            self.regionsPerPlan = regionsPerPlan
        }
    }
}

extension Cloudflare.ObservatoryAvailabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Quota: Hashable, Sendable, JSON.Coded {
        public var plan: String?
        @Named("quotasPerPlan")
        public var quotasPerPlan: Cloudflare.QuotasPerPlan?
        @Named("remainingSchedules")
        public var remainingSchedules: Double?
        @Named("remainingTests")
        public var remainingTests: Double?
        @Named("scheduleQuotasPerPlan")
        public var scheduleQuotasPerPlan: Cloudflare.QuotasPerPlan?

        public init(
            plan: String? = nil,
            quotasPerPlan: Cloudflare.QuotasPerPlan? = nil,
            remainingSchedules: Double? = nil,
            remainingTests: Double? = nil,
            scheduleQuotasPerPlan: Cloudflare.QuotasPerPlan? = nil
        ) {
            self.plan = plan
            self.quotasPerPlan = quotasPerPlan
            self.remainingSchedules = remainingSchedules
            self.remainingTests = remainingTests
            self.scheduleQuotasPerPlan = scheduleQuotasPerPlan
        }
    }
}

extension Cloudflare.ObservatoryAvailabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegionsPerPlan: Hashable, Sendable, JSON.Coded {
        public var business: [Cloudflare.ObservatoryLabeledRegion]?
        public var enterprise: [Cloudflare.ObservatoryLabeledRegion]?
        public var free: [Cloudflare.ObservatoryLabeledRegion]?
        public var pro: [Cloudflare.ObservatoryLabeledRegion]?

        public init(
            business: [Cloudflare.ObservatoryLabeledRegion]? = nil,
            enterprise: [Cloudflare.ObservatoryLabeledRegion]? = nil,
            free: [Cloudflare.ObservatoryLabeledRegion]? = nil,
            pro: [Cloudflare.ObservatoryLabeledRegion]? = nil
        ) {
            self.business = business
            self.enterprise = enterprise
            self.free = free
            self.pro = pro
        }
    }
}

extension Cloudflare {
    public enum InfraServiceHost: Hashable, Sendable, JSON.Coded {
        indirect case infraIpv4Host(Cloudflare.InfraIPv4Host)
        indirect case infraIpv6Host(Cloudflare.InfraIPv6Host)
        indirect case infraDualStackHost(Cloudflare.InfraDualStackHost)
        indirect case infraHostnameHost(Cloudflare.InfraHostnameHost)
        case other(JSON)
    }
}

extension Cloudflare.InfraServiceHost {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["ipv4", "ipv6", "network"]) { return .infraDualStackHost(try Cloudflare.InfraDualStackHost.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["ipv4", "network"]) { return .infraIpv4Host(try Cloudflare.InfraIPv4Host.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["ipv6", "network"]) { return .infraIpv6Host(try Cloudflare.InfraIPv6Host.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["hostname", "resolver_network"]) { return .infraHostnameHost(try Cloudflare.InfraHostnameHost.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .infraIpv4Host(let value): try Cloudflare.InfraIPv4Host.coder.json(value)
                case .infraIpv6Host(let value): try Cloudflare.InfraIPv6Host.coder.json(value)
                case .infraDualStackHost(let value): try Cloudflare.InfraDualStackHost.coder.json(value)
                case .infraHostnameHost(let value): try Cloudflare.InfraHostnameHost.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicTransitColoResult: Hashable, Sendable, JSON.Coded {
        public var colo: Cloudflare.MagicTransitColo?
        public var error: Cloudflare.MagicTransitColoResult.Error?
        public var hops: [Cloudflare.MagicTransitHopResult]?
        public var targetSummary: JSON?
        public var tracerouteTimeMs: Int64?

        public init(
            colo: Cloudflare.MagicTransitColo? = nil,
            error: Cloudflare.MagicTransitColoResult.Error? = nil,
            hops: [Cloudflare.MagicTransitHopResult]? = nil,
            targetSummary: JSON? = nil,
            tracerouteTimeMs: Int64? = nil
        ) {
            self.colo = colo
            self.error = error
            self.hops = hops
            self.targetSummary = targetSummary
            self.tracerouteTimeMs = tracerouteTimeMs
        }
    }
}

extension Cloudflare.MagicTransitColoResult.Error {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Could not gather traceroute data: Code 1": .couldNotGatherTracerouteDataCode1
            case "Could not gather traceroute data: Code 2": .couldNotGatherTracerouteDataCode2
            case "Could not gather traceroute data: Code 3": .couldNotGatherTracerouteDataCode3
            case "Could not gather traceroute data: Code 4": .couldNotGatherTracerouteDataCode4
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .couldNotGatherTracerouteDataCode1: "Could not gather traceroute data: Code 1"
        case .couldNotGatherTracerouteDataCode2: "Could not gather traceroute data: Code 2"
        case .couldNotGatherTracerouteDataCode3: "Could not gather traceroute data: Code 3"
        case .couldNotGatherTracerouteDataCode4: "Could not gather traceroute data: Code 4"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicTransitColoResult {
    public enum Error: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case couldNotGatherTracerouteDataCode1
        case couldNotGatherTracerouteDataCode2
        case couldNotGatherTracerouteDataCode3
        case couldNotGatherTracerouteDataCode4
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetrySnapshotQdisc: Hashable, Sendable, JSON.Coded {
        public var backlog: Double
        public var bytes: Double
        public var dev: String
        public var drops: Double
        public var handle: String
        public var kind: String
        public var overlimits: Double
        public var packets: Double
        public var qlen: Double
        public var requeues: Double
        public var cakeStats: Cloudflare.MconnTelemetrySnapshotQdiscCake?
        public var parent: String?
        public var root: Bool?

        public init(
            backlog: Double,
            bytes: Double,
            dev: String,
            drops: Double,
            handle: String,
            kind: String,
            overlimits: Double,
            packets: Double,
            qlen: Double,
            requeues: Double,
            cakeStats: Cloudflare.MconnTelemetrySnapshotQdiscCake? = nil,
            parent: String? = nil,
            root: Bool? = nil
        ) {
            self.backlog = backlog
            self.bytes = bytes
            self.dev = dev
            self.drops = drops
            self.handle = handle
            self.kind = kind
            self.overlimits = overlimits
            self.packets = packets
            self.qlen = qlen
            self.requeues = requeues
            self.cakeStats = cakeStats
            self.parent = parent
            self.root = root
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneUseCaseDetail: Hashable, Sendable, JSON.Coded {
        public var baseScopes: [Cloudflare.OnePermission]
        public var description: String
        public var displayName: String
        public var features: [Cloudflare.OneFeatureScope]
        public var id: String

        public init(baseScopes: [Cloudflare.OnePermission], description: String, displayName: String, features: [Cloudflare.OneFeatureScope], id: String) {
            self.baseScopes = baseScopes
            self.description = description
            self.displayName = displayName
            self.features = features
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneIntegrationConfig: Hashable, Sendable, JSON.Coded {
        public var gitlab: Cloudflare.OneSelectedGitLabIntegrationConfiguration?

        public init(gitlab: Cloudflare.OneSelectedGitLabIntegrationConfiguration? = nil) {
            self.gitlab = gitlab
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitPeerReportMetadata: Hashable, Sendable, JSON.Coded {
        public var audioDevicesUpdates: [Cloudflare.RealtimekitPeerReportDeviceUpdate]?
        public var browserMetadata: Cloudflare.RealtimekitPeerReportMetadata.BrowserMetadata?
        public var candidatePairs: Cloudflare.RealtimekitPeerReportMetadata.CandidatePairs?
        public var deviceInfo: Cloudflare.RealtimekitPeerReportMetadata.DeviceInfo?
        public var events: [Cloudflare.RealtimekitPeerReportEvent]?
        public var ipInformation: Cloudflare.RealtimekitPeerReportMetadata.IpInformation?
        public var nativeMetadata: Cloudflare.RealtimekitPeerReportMetadata.NativeMetadata?
        public var pcMetadata: [Cloudflare.RealtimekitPeerReportMetadata.PcMetadata]?
        public var roomViewType: String?
        public var sdkName: String?
        public var sdkType: String?
        public var sdkVersion: String?
        public var selectedDeviceUpdates: [Cloudflare.RealtimekitPeerReportMetadata.SelectedDeviceUpdates]?
        public var speakerDevicesUpdates: [Cloudflare.RealtimekitPeerReportDeviceUpdate]?
        public var videoDevicesUpdates: [Cloudflare.RealtimekitPeerReportDeviceUpdate]?

        public init(
            audioDevicesUpdates: [Cloudflare.RealtimekitPeerReportDeviceUpdate]? = nil,
            browserMetadata: Cloudflare.RealtimekitPeerReportMetadata.BrowserMetadata? = nil,
            candidatePairs: Cloudflare.RealtimekitPeerReportMetadata.CandidatePairs? = nil,
            deviceInfo: Cloudflare.RealtimekitPeerReportMetadata.DeviceInfo? = nil,
            events: [Cloudflare.RealtimekitPeerReportEvent]? = nil,
            ipInformation: Cloudflare.RealtimekitPeerReportMetadata.IpInformation? = nil,
            nativeMetadata: Cloudflare.RealtimekitPeerReportMetadata.NativeMetadata? = nil,
            pcMetadata: [Cloudflare.RealtimekitPeerReportMetadata.PcMetadata]? = nil,
            roomViewType: String? = nil,
            sdkName: String? = nil,
            sdkType: String? = nil,
            sdkVersion: String? = nil,
            selectedDeviceUpdates: [Cloudflare.RealtimekitPeerReportMetadata.SelectedDeviceUpdates]? = nil,
            speakerDevicesUpdates: [Cloudflare.RealtimekitPeerReportDeviceUpdate]? = nil,
            videoDevicesUpdates: [Cloudflare.RealtimekitPeerReportDeviceUpdate]? = nil
        ) {
            self.audioDevicesUpdates = audioDevicesUpdates
            self.browserMetadata = browserMetadata
            self.candidatePairs = candidatePairs
            self.deviceInfo = deviceInfo
            self.events = events
            self.ipInformation = ipInformation
            self.nativeMetadata = nativeMetadata
            self.pcMetadata = pcMetadata
            self.roomViewType = roomViewType
            self.sdkName = sdkName
            self.sdkType = sdkType
            self.sdkVersion = sdkVersion
            self.selectedDeviceUpdates = selectedDeviceUpdates
            self.speakerDevicesUpdates = speakerDevicesUpdates
            self.videoDevicesUpdates = videoDevicesUpdates
        }
    }
}

extension Cloudflare.RealtimekitPeerReportMetadata.IpInformation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Asn: Hashable, Sendable, JSON.Coded {
        public var asn: String?
        public var domain: String?
        public var name: String?
        public var route: String?
        public var type: String?

        public init(asn: String? = nil, domain: String? = nil, name: String? = nil, route: String? = nil, type: String? = nil) {
            self.asn = asn
            self.domain = domain
            self.name = name
            self.route = route
            self.type = type
        }
    }
}

extension Cloudflare.RealtimekitPeerReportMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowserMetadata: Hashable, Sendable, JSON.Coded {
        public var browser: String?
        public var browserVersion: String?
        public var engine: String?
        public var userAgent: String?
        public var webglSupport: Bool?

        public init(browser: String? = nil, browserVersion: String? = nil, engine: String? = nil, userAgent: String? = nil, webglSupport: Bool? = nil) {
            self.browser = browser
            self.browserVersion = browserVersion
            self.engine = engine
            self.userAgent = userAgent
            self.webglSupport = webglSupport
        }
    }
}

extension Cloudflare.RealtimekitPeerReportMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CandidatePairs: Hashable, Sendable, JSON.Coded {
        public var consumingTransport: [Cloudflare.RealtimekitCandidatePairStats]?
        public var producingTransport: [Cloudflare.RealtimekitCandidatePairStats]?

        public init(consumingTransport: [Cloudflare.RealtimekitCandidatePairStats]? = nil, producingTransport: [Cloudflare.RealtimekitCandidatePairStats]? = nil) {
            self.consumingTransport = consumingTransport
            self.producingTransport = producingTransport
        }
    }
}

extension Cloudflare.RealtimekitPeerReportMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceInfo: Hashable, Sendable, JSON.Coded {
        public var cpus: Double?
        public var isMobile: Bool?
        public var os: String?
        public var osVersion: String?

        public init(cpus: Double? = nil, isMobile: Bool? = nil, os: String? = nil, osVersion: String? = nil) {
            self.cpus = cpus
            self.isMobile = isMobile
            self.os = os
            self.osVersion = osVersion
        }
    }
}

extension Cloudflare.RealtimekitPeerReportMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpInformation: Hashable, Sendable, JSON.Coded {
        public var asn: Cloudflare.RealtimekitPeerReportMetadata.IpInformation.Asn?
        public var city: String?
        public var country: String?
        public var ipv4: String?
        public var org: String?
        public var region: String?
        public var timezone: String?

        public init(
            asn: Cloudflare.RealtimekitPeerReportMetadata.IpInformation.Asn? = nil,
            city: String? = nil,
            country: String? = nil,
            ipv4: String? = nil,
            org: String? = nil,
            region: String? = nil,
            timezone: String? = nil
        ) {
            self.asn = asn
            self.city = city
            self.country = country
            self.ipv4 = ipv4
            self.org = org
            self.region = region
            self.timezone = timezone
        }
    }
}

extension Cloudflare.RealtimekitPeerReportMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NativeMetadata: Hashable, Sendable, JSON.Coded {
        public var audioEncoder: String?
        public var videoEncoder: String?

        public init(audioEncoder: String? = nil, videoEncoder: String? = nil) {
            self.audioEncoder = audioEncoder
            self.videoEncoder = videoEncoder
        }
    }
}

extension Cloudflare.RealtimekitPeerReportMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PcMetadata: Hashable, Sendable, JSON.Coded {
        public var effectiveNetworkType: String?
        public var reflexiveConnectivity: Bool?
        public var relayConnectivity: Bool?
        public var sdp: [String]?
        public var timestamp: String?
        public var turnConnectivity: Bool?

        public init(
            effectiveNetworkType: String? = nil,
            reflexiveConnectivity: Bool? = nil,
            relayConnectivity: Bool? = nil,
            sdp: [String]? = nil,
            timestamp: String? = nil,
            turnConnectivity: Bool? = nil
        ) {
            self.effectiveNetworkType = effectiveNetworkType
            self.reflexiveConnectivity = reflexiveConnectivity
            self.relayConnectivity = relayConnectivity
            self.sdp = sdp
            self.timestamp = timestamp
            self.turnConnectivity = turnConnectivity
        }
    }
}

extension Cloudflare.RealtimekitPeerReportMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelectedDeviceUpdates: Hashable, Sendable, JSON.Coded {
        public var device: Cloudflare.RealtimekitPeerReportDevice?
        public var timestamp: String?

        public init(device: Cloudflare.RealtimekitPeerReportDevice? = nil, timestamp: String? = nil) {
            self.device = device
            self.timestamp = timestamp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitPeerReportQuality: Hashable, Sendable, JSON.Coded {
        public var audioConsumer: [Cloudflare.RealtimekitAudioConsumerStats]?
        public var audioConsumerCumulative: Cloudflare.RealtimekitAudioConsumerStatsCumulative?
        public var audioProducer: [Cloudflare.RealtimekitAudioProducerStats]?
        public var audioProducerCumulative: Cloudflare.RealtimekitAudioProducerStatsCumulative?
        public var screenshareAudioConsumer: [Cloudflare.RealtimekitAudioConsumerStats]?
        public var screenshareAudioConsumerCumulative: Cloudflare.RealtimekitAudioConsumerStatsCumulative?
        public var screenshareAudioProducer: [Cloudflare.RealtimekitAudioProducerStats]?
        public var screenshareAudioProducerCumulative: Cloudflare.RealtimekitAudioProducerStatsCumulative?
        public var screenshareVideoConsumer: [Cloudflare.RealtimekitVideoConsumerStats]?
        public var screenshareVideoConsumerCumulative: Cloudflare.RealtimekitVideoConsumerStatsCumulative?
        public var screenshareVideoProducer: [Cloudflare.RealtimekitVideoProducerStats]?
        public var screenshareVideoProducerCumulative: Cloudflare.RealtimekitVideoProducerStatsCumulative?
        public var videoConsumer: [Cloudflare.RealtimekitVideoConsumerStats]?
        public var videoConsumerCumulative: Cloudflare.RealtimekitVideoConsumerStatsCumulative?
        public var videoProducer: [Cloudflare.RealtimekitVideoProducerStats]?
        public var videoProducerCumulative: Cloudflare.RealtimekitVideoProducerStatsCumulative?

        @inline(never)
        public init(
            audioConsumer: [Cloudflare.RealtimekitAudioConsumerStats]? = nil,
            audioConsumerCumulative: Cloudflare.RealtimekitAudioConsumerStatsCumulative? = nil,
            audioProducer: [Cloudflare.RealtimekitAudioProducerStats]? = nil,
            audioProducerCumulative: Cloudflare.RealtimekitAudioProducerStatsCumulative? = nil,
            screenshareAudioConsumer: [Cloudflare.RealtimekitAudioConsumerStats]? = nil,
            screenshareAudioConsumerCumulative: Cloudflare.RealtimekitAudioConsumerStatsCumulative? = nil,
            screenshareAudioProducer: [Cloudflare.RealtimekitAudioProducerStats]? = nil,
            screenshareAudioProducerCumulative: Cloudflare.RealtimekitAudioProducerStatsCumulative? = nil,
            screenshareVideoConsumer: [Cloudflare.RealtimekitVideoConsumerStats]? = nil,
            screenshareVideoConsumerCumulative: Cloudflare.RealtimekitVideoConsumerStatsCumulative? = nil,
            screenshareVideoProducer: [Cloudflare.RealtimekitVideoProducerStats]? = nil,
            screenshareVideoProducerCumulative: Cloudflare.RealtimekitVideoProducerStatsCumulative? = nil,
            videoConsumer: [Cloudflare.RealtimekitVideoConsumerStats]? = nil,
            videoConsumerCumulative: Cloudflare.RealtimekitVideoConsumerStatsCumulative? = nil,
            videoProducer: [Cloudflare.RealtimekitVideoProducerStats]? = nil,
            videoProducerCumulative: Cloudflare.RealtimekitVideoProducerStatsCumulative? = nil
        ) {
            self.audioConsumer = audioConsumer
            self.audioConsumerCumulative = audioConsumerCumulative
            self.audioProducer = audioProducer
            self.audioProducerCumulative = audioProducerCumulative
            self.screenshareAudioConsumer = screenshareAudioConsumer
            self.screenshareAudioConsumerCumulative = screenshareAudioConsumerCumulative
            self.screenshareAudioProducer = screenshareAudioProducer
            self.screenshareAudioProducerCumulative = screenshareAudioProducerCumulative
            self.screenshareVideoConsumer = screenshareVideoConsumer
            self.screenshareVideoConsumerCumulative = screenshareVideoConsumerCumulative
            self.screenshareVideoProducer = screenshareVideoProducer
            self.screenshareVideoProducerCumulative = screenshareVideoProducerCumulative
            self.videoConsumer = videoConsumer
            self.videoConsumerCumulative = videoConsumerCumulative
            self.videoProducer = videoProducer
            self.videoProducerCumulative = videoProducerCumulative
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportsApplicationSecurityReportV1: Hashable, Sendable, JSON.Coded {
        public var input: Cloudflare.Input
        public var output: Cloudflare.ReportsApplicationSecurityReportV1Data

        public init(input: Cloudflare.Input, output: Cloudflare.ReportsApplicationSecurityReportV1Data) {
            self.input = input
            self.output = output
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAccountRulesPlanChange: Hashable, Sendable, JSON.Coded {
        public var remote: Cloudflare.EmailAccountRulesPlanRemoteRule?
        public var target: String?
        public var type: Cloudflare.EmailAccountRulesPlanChange.TypeValue?

        public init(remote: Cloudflare.EmailAccountRulesPlanRemoteRule? = nil, target: String? = nil, type: Cloudflare.EmailAccountRulesPlanChange.TypeValue? = nil) {
            self.remote = remote
            self.target = target
            self.type = type
        }
    }
}

extension Cloudflare.EmailAccountRulesPlanChange.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "added": .added
            case "updated": .updated
            case "deleted": .deleted
            case "conflict": .conflict
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .added: "added"
        case .updated: "updated"
        case .deleted: "deleted"
        case .conflict: "conflict"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailAccountRulesPlanChange {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case added
        case updated
        case deleted
        case conflict
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct ManagedDefenseVulnerabilityDiscoveryReportTrafficContext: Hashable, Sendable, JSON.Coded {
        public var http: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportTrafficContext.Http?
        public var target: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportTrafficContext.Target?
        public var waf: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportTrafficContext.Waf?
        public var webAssets: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportTrafficContext.WebAssets?

        public init(
            http: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportTrafficContext.Http? = nil,
            target: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportTrafficContext.Target? = nil,
            waf: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportTrafficContext.Waf? = nil,
            webAssets: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportTrafficContext.WebAssets? = nil
        ) {
            self.http = http
            self.target = target
            self.waf = waf
            self.webAssets = webAssets
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportTrafficContext.Target.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "worker": .worker
            case "origin": .origin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .worker: "worker"
        case .origin: "origin"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportTrafficContext.Target {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case worker
        case origin
        case other(String)
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportTrafficContext.WebAssets {
    @Coded(keys: .snake)
    public struct RiskTypes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var operationCount: Int64
        public var description: String?

        public init(name: String, operationCount: Int64, description: String? = nil) {
            self.name = name
            self.operationCount = operationCount
            self.description = description
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportTrafficContext {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Http: Hashable, Sendable, JSON.Coded {
        public var errorPaths: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportErrorPath]
        public var hotPaths: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportHotPath]
        public var requestVolume: Double

        public init(errorPaths: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportErrorPath], hotPaths: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportHotPath], requestVolume: Double) {
            self.errorPaths = errorPaths
            self.hotPaths = hotPaths
            self.requestVolume = requestVolume
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportTrafficContext {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var hosts: [String]
        public var kind: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportTrafficContext.Target.Kind
        public var telemetryWindow: Cloudflare.ManagedDefenseVulnerabilityDiscoveryTelemetryWindow?

        public init(
            hosts: [String],
            kind: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportTrafficContext.Target.Kind,
            telemetryWindow: Cloudflare.ManagedDefenseVulnerabilityDiscoveryTelemetryWindow? = nil
        ) {
            self.hosts = hosts
            self.kind = kind
            self.telemetryWindow = telemetryWindow
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportTrafficContext {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Waf: Hashable, Sendable, JSON.Coded {
        public var hitVolume: Double
        public var rules: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportObservedWafRule]

        public init(hitVolume: Double, rules: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportObservedWafRule]) {
            self.hitVolume = hitVolume
            self.rules = rules
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportTrafficContext {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebAssets: Hashable, Sendable, JSON.Coded {
        public var operations: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWebAssetsOperation]
        public var paths: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWebAssetsPath]
        public var riskTypes: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportTrafficContext.WebAssets.RiskTypes]

        public init(
            operations: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWebAssetsOperation],
            paths: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWebAssetsPath],
            riskTypes: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportTrafficContext.WebAssets.RiskTypes]
        ) {
            self.operations = operations
            self.paths = paths
            self.riskTypes = riskTypes
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagshipLogicalCondition4: Hashable, Sendable, JSON.Coded {
        public var clauses: [Cloudflare.FlagshipBaseCondition]
        public var logicalOperator: Cloudflare.FlagshipLogicalCondition4.LogicalOperator

        public init(clauses: [Cloudflare.FlagshipBaseCondition], logicalOperator: Cloudflare.FlagshipLogicalCondition4.LogicalOperator) {
            self.clauses = clauses
            self.logicalOperator = logicalOperator
        }
    }
}

extension Cloudflare.FlagshipLogicalCondition4.LogicalOperator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AND": .and
            case "OR": .or
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "AND"
        case .or: "OR"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FlagshipLogicalCondition4 {
    public enum LogicalOperator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}
