public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
import Coder_Macros
public import Domain
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_Domain
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectWorkerVersion: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectWorkerVersion.TypeValue
        public var etag: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var workerId: String
        public var tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(etag: String, id: String, name: String, tags: [String: String], workerId: String, tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.workerId = workerId
            self.tagsUpdatedAt = tagsUpdatedAt
            self.type = .workerVersion
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectWorkerVersion.TypeValue,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            workerId: String,
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.workerId = workerId
            self.tagsUpdatedAt = tagsUpdatedAt
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectWorkerVersion.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectWorkerVersion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workerVersion = "worker_version"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectZone: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectZone.TypeValue
        public var etag: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var zoneId: String
        public var tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(etag: String, id: String, name: String, tags: [String: String], zoneId: String, tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.zoneId = zoneId
            self.tagsUpdatedAt = tagsUpdatedAt
            self.type = .zone
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectZone.TypeValue,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            zoneId: String,
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.zoneId = zoneId
            self.tagsUpdatedAt = tagsUpdatedAt
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectZone.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectZone {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case zone
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceObjectZoneRuleset: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.ResourceTaggingTaggedResourceObjectZoneRuleset.TypeValue
        public var etag: String
        public var id: String
        public var name: String
        public var tags: [String: String]
        public var zoneId: String
        public var tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(etag: String, id: String, name: String, tags: [String: String], zoneId: String, tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.zoneId = zoneId
            self.tagsUpdatedAt = tagsUpdatedAt
            self.type = .zoneRuleset
        }

        private init(
            type: Cloudflare.ResourceTaggingTaggedResourceObjectZoneRuleset.TypeValue,
            etag: String,
            id: String,
            name: String,
            tags: [String: String],
            zoneId: String,
            tagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.etag = etag
            self.id = id
            self.name = name
            self.tags = tags
            self.zoneId = zoneId
            self.tagsUpdatedAt = tagsUpdatedAt
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectZoneRuleset.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingTaggedResourceObjectZoneRuleset {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case zoneRuleset = "zone_ruleset"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskScoringDlpBehaviorConfig: Hashable, Sendable, JSON.Coded {
        public var durationSecs: Int64
        public var hits: Int64

        public init(durationSecs: Int64, hits: Int64) {
            self.durationSecs = durationSecs
            self.hits = hits
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskScoringUserRiskInfo: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var eventCount: Int64
        public var lastEvent: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var maxRiskLevel: Cloudflare.RiskScoringUserRiskInfo.MaxRiskLevel
        public var name: String
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(
            email: String,
            eventCount: Int64,
            lastEvent: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            maxRiskLevel: Cloudflare.RiskScoringUserRiskInfo.MaxRiskLevel,
            name: String,
            userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        ) {
            self.email = email
            self.eventCount = eventCount
            self.lastEvent = lastEvent
            self.maxRiskLevel = maxRiskLevel
            self.name = name
            self.userId = userId
        }
    }
}

extension Cloudflare.RiskScoringUserRiskInfo.MaxRiskLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unset": .unset
            case "info": .info
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unset: "unset"
        case .info: "info"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RiskScoringUserRiskInfo {
    public enum MaxRiskLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unset
        case info
        case low
        case medium
        case high
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskScoringRiskEvent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var points: Int64
        public var riskLevel: Cloudflare.RiskScoringRiskEvent.RiskLevel
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var eventDetails: JSON?

        public init(id: String, name: String, points: Int64, riskLevel: Cloudflare.RiskScoringRiskEvent.RiskLevel, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, eventDetails: JSON? = nil) {
            self.id = id
            self.name = name
            self.points = points
            self.riskLevel = riskLevel
            self.timestamp = timestamp
            self.eventDetails = eventDetails
        }
    }
}

extension Cloudflare.RiskScoringRiskEvent.RiskLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "info": .info
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .info: "info"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RiskScoringRiskEvent {
    public enum RiskLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case low
        case medium
        case high
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpectrumConfigDns: Hashable, Sendable, JSON.Coded {
        public var name: Coder::Coder.Text<Domain::Domain>?
        public var type: Cloudflare.SpectrumConfigDns.TypeValue?

        public init(name: Coder::Coder.Text<Domain::Domain>? = nil, type: Cloudflare.SpectrumConfigDns.TypeValue? = nil) {
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare.SpectrumConfigDns.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CNAME": .cname
            case "ADDRESS": .address
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cname: "CNAME"
        case .address: "ADDRESS"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SpectrumConfigDns {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cname
        case address
        case other(String)
    }
}

extension Cloudflare {
    public enum SpectrumConfigEdgeIps: Hashable, Sendable, JSON.Coded {
        indirect case dynamic(Cloudflare.SpectrumConfigEdgeIps.Dynamic)
        indirect case `static`(Cloudflare.SpectrumConfigEdgeIps.Static)
        case other(JSON)
    }
}

extension Cloudflare.SpectrumConfigEdgeIps.Dynamic.Connectivity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "ipv4": .ipv4
            case "ipv6": .ipv6
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .ipv4: "ipv4"
        case .ipv6: "ipv6"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SpectrumConfigEdgeIps.Dynamic {
    public enum Connectivity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case ipv4
        case ipv6
        case other(String)
    }
}

extension Cloudflare.SpectrumConfigEdgeIps {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dynamic(try Cloudflare.SpectrumConfigEdgeIps.Dynamic.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .`static`(try Cloudflare.SpectrumConfigEdgeIps.Static.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dynamic(let value): try Cloudflare.SpectrumConfigEdgeIps.Dynamic.coder.json(value)
                case .`static`(let value): try Cloudflare.SpectrumConfigEdgeIps.Static.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.SpectrumConfigEdgeIps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dynamic: Hashable, Sendable, JSON.Coded {
        public var connectivity: Cloudflare.SpectrumConfigEdgeIps.Dynamic.Connectivity?
        public var type: String?

        public init(connectivity: Cloudflare.SpectrumConfigEdgeIps.Dynamic.Connectivity? = nil, type: String? = nil) {
            self.connectivity = connectivity
            self.type = type
        }
    }
}

extension Cloudflare.SpectrumConfigEdgeIps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Static: Hashable, Sendable, JSON.Coded {
        public var ips: [String]?
        public var type: String?

        public init(ips: [String]? = nil, type: String? = nil) {
            self.ips = ips
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpectrumConfigOriginDns: Hashable, Sendable, JSON.Coded {
        public var name: Coder::Coder.Text<Domain::Domain>?
        public var ttl: Int64?
        public var type: Cloudflare.SpectrumConfigOriginDns.TypeValue?

        public init(name: Coder::Coder.Text<Domain::Domain>? = nil, ttl: Int64? = nil, type: Cloudflare.SpectrumConfigOriginDns.TypeValue? = nil) {
            self.name = name
            self.ttl = ttl
            self.type = type
        }
    }
}

extension Cloudflare.SpectrumConfigOriginDns.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A": .a
            case "AAAA": .aaaa
            case "SRV": .srv
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "A"
        case .aaaa: "AAAA"
        case .srv: "SRV"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SpectrumConfigOriginDns {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case aaaa
        case srv
        case other(String)
    }
}

extension Cloudflare {
    public enum SpectrumConfigOriginPort: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension Cloudflare.SpectrumConfigOriginPort {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resource3: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitCandidatePairStats: Hashable, Sendable, JSON.Coded {
        public var availableIncomingBitrate: Double?
        public var availableOutgoingBitrate: Double?
        public var bytesDiscardedOnSend: Double?
        public var bytesReceived: Double?
        public var bytesSent: Double?
        public var currentRoundTripTime: Double?
        public var lastPacketReceivedTimestamp: Double?
        public var lastPacketSentTimestamp: Double?
        public var localCandidateAddress: String?
        public var localCandidateId: String?
        public var localCandidateNetworkType: String?
        public var localCandidatePort: Double?
        public var localCandidateProtocol: String?
        public var localCandidateRelatedAddress: String?
        public var localCandidateRelatedPort: Double?
        public var localCandidateType: String?
        public var localCandidateUrl: String?
        public var nominated: Bool?
        public var packetsDiscardedOnSend: Double?
        public var packetsReceived: Double?
        public var packetsSent: Double?
        public var remoteCandidateAddress: String?
        public var remoteCandidateId: String?
        public var remoteCandidatePort: Double?
        public var remoteCandidateProtocol: String?
        public var remoteCandidateType: String?
        public var remoteCandidateUrl: String?
        public var totalRoundTripTime: Double?

        public init(
            availableIncomingBitrate: Double? = nil,
            availableOutgoingBitrate: Double? = nil,
            bytesDiscardedOnSend: Double? = nil,
            bytesReceived: Double? = nil,
            bytesSent: Double? = nil,
            currentRoundTripTime: Double? = nil,
            lastPacketReceivedTimestamp: Double? = nil,
            lastPacketSentTimestamp: Double? = nil,
            localCandidateAddress: String? = nil,
            localCandidateId: String? = nil,
            localCandidateNetworkType: String? = nil,
            localCandidatePort: Double? = nil,
            localCandidateProtocol: String? = nil,
            localCandidateRelatedAddress: String? = nil,
            localCandidateRelatedPort: Double? = nil,
            localCandidateType: String? = nil,
            localCandidateUrl: String? = nil,
            nominated: Bool? = nil,
            packetsDiscardedOnSend: Double? = nil,
            packetsReceived: Double? = nil,
            packetsSent: Double? = nil,
            remoteCandidateAddress: String? = nil,
            remoteCandidateId: String? = nil,
            remoteCandidatePort: Double? = nil,
            remoteCandidateProtocol: String? = nil,
            remoteCandidateType: String? = nil,
            remoteCandidateUrl: String? = nil,
            totalRoundTripTime: Double? = nil
        ) {
            self.availableIncomingBitrate = availableIncomingBitrate
            self.availableOutgoingBitrate = availableOutgoingBitrate
            self.bytesDiscardedOnSend = bytesDiscardedOnSend
            self.bytesReceived = bytesReceived
            self.bytesSent = bytesSent
            self.currentRoundTripTime = currentRoundTripTime
            self.lastPacketReceivedTimestamp = lastPacketReceivedTimestamp
            self.lastPacketSentTimestamp = lastPacketSentTimestamp
            self.localCandidateAddress = localCandidateAddress
            self.localCandidateId = localCandidateId
            self.localCandidateNetworkType = localCandidateNetworkType
            self.localCandidatePort = localCandidatePort
            self.localCandidateProtocol = localCandidateProtocol
            self.localCandidateRelatedAddress = localCandidateRelatedAddress
            self.localCandidateRelatedPort = localCandidateRelatedPort
            self.localCandidateType = localCandidateType
            self.localCandidateUrl = localCandidateUrl
            self.nominated = nominated
            self.packetsDiscardedOnSend = packetsDiscardedOnSend
            self.packetsReceived = packetsReceived
            self.packetsSent = packetsSent
            self.remoteCandidateAddress = remoteCandidateAddress
            self.remoteCandidateId = remoteCandidateId
            self.remoteCandidatePort = remoteCandidatePort
            self.remoteCandidateProtocol = remoteCandidateProtocol
            self.remoteCandidateType = remoteCandidateType
            self.remoteCandidateUrl = remoteCandidateUrl
            self.totalRoundTripTime = totalRoundTripTime
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitPeerReportEvent: Hashable, Sendable, JSON.Coded {
        public var metadata: [String: Cloudflare.RealtimekitPeerReportEvent.Metadata?]?
        public var name: String?
        public var timestamp: String?

        public init(metadata: [String: Cloudflare.RealtimekitPeerReportEvent.Metadata?]? = nil, name: String? = nil, timestamp: String? = nil) {
            self.metadata = metadata
            self.name = name
            self.timestamp = timestamp
        }
    }
}

extension Cloudflare.RealtimekitPeerReportEvent.Metadata {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.RealtimekitPeerReportEvent {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitPeerReportDevice: Hashable, Sendable, JSON.Coded {
        public var deviceId: String?
        public var kind: String?
        public var label: String?

        public init(deviceId: String? = nil, kind: String? = nil, label: String? = nil) {
            self.deviceId = deviceId
            self.kind = kind
            self.label = label
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitAudioConsumerStats: Hashable, Sendable, JSON.Coded {
        public var bytesReceived: Double?
        public var concealmentEvents: Double?
        public var consumerId: String?
        public var jitter: Double?
        public var jitterBufferDelay: Double?
        public var jitterBufferEmittedCount: Double?
        public var mid: String?
        public var mosQuality: Double?
        public var packetsLost: Double?
        public var packetsReceived: Double?
        public var peerId: String?
        public var producerId: String?
        public var ssrc: Double?
        public var timestamp: String?

        public init(
            bytesReceived: Double? = nil,
            concealmentEvents: Double? = nil,
            consumerId: String? = nil,
            jitter: Double? = nil,
            jitterBufferDelay: Double? = nil,
            jitterBufferEmittedCount: Double? = nil,
            mid: String? = nil,
            mosQuality: Double? = nil,
            packetsLost: Double? = nil,
            packetsReceived: Double? = nil,
            peerId: String? = nil,
            producerId: String? = nil,
            ssrc: Double? = nil,
            timestamp: String? = nil
        ) {
            self.bytesReceived = bytesReceived
            self.concealmentEvents = concealmentEvents
            self.consumerId = consumerId
            self.jitter = jitter
            self.jitterBufferDelay = jitterBufferDelay
            self.jitterBufferEmittedCount = jitterBufferEmittedCount
            self.mid = mid
            self.mosQuality = mosQuality
            self.packetsLost = packetsLost
            self.packetsReceived = packetsReceived
            self.peerId = peerId
            self.producerId = producerId
            self.ssrc = ssrc
            self.timestamp = timestamp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitAudioProducerStats: Hashable, Sendable, JSON.Coded {
        public var bytesSent: Double?
        public var jitter: Double?
        public var mid: String?
        public var mosQuality: Double?
        public var packetsLost: Double?
        public var packetsSent: Double?
        public var producerId: String?
        public var rtt: Double?
        public var ssrc: Double?
        public var timestamp: String?

        public init(
            bytesSent: Double? = nil,
            jitter: Double? = nil,
            mid: String? = nil,
            mosQuality: Double? = nil,
            packetsLost: Double? = nil,
            packetsSent: Double? = nil,
            producerId: String? = nil,
            rtt: Double? = nil,
            ssrc: Double? = nil,
            timestamp: String? = nil
        ) {
            self.bytesSent = bytesSent
            self.jitter = jitter
            self.mid = mid
            self.mosQuality = mosQuality
            self.packetsLost = packetsLost
            self.packetsSent = packetsSent
            self.producerId = producerId
            self.rtt = rtt
            self.ssrc = ssrc
            self.timestamp = timestamp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitVideoConsumerStats: Hashable, Sendable, JSON.Coded {
        public var bytesReceived: Double?
        public var consumerId: String?
        public var firCount: Double?
        public var frameHeight: Double?
        public var frameWidth: Double?
        public var framesDecoded: Double?
        public var framesDropped: Double?
        public var framesPerSecond: Double?
        public var jitter: Double?
        public var jitterBufferDelay: Double?
        public var jitterBufferEmittedCount: Double?
        public var keyFramesDecoded: Double?
        public var mid: String?
        public var mosQuality: Double?
        public var packetsLost: Double?
        public var packetsReceived: Double?
        public var peerId: String?
        public var producerId: String?
        public var ssrc: Double?
        public var timestamp: String?

        public init(
            bytesReceived: Double? = nil,
            consumerId: String? = nil,
            firCount: Double? = nil,
            frameHeight: Double? = nil,
            frameWidth: Double? = nil,
            framesDecoded: Double? = nil,
            framesDropped: Double? = nil,
            framesPerSecond: Double? = nil,
            jitter: Double? = nil,
            jitterBufferDelay: Double? = nil,
            jitterBufferEmittedCount: Double? = nil,
            keyFramesDecoded: Double? = nil,
            mid: String? = nil,
            mosQuality: Double? = nil,
            packetsLost: Double? = nil,
            packetsReceived: Double? = nil,
            peerId: String? = nil,
            producerId: String? = nil,
            ssrc: Double? = nil,
            timestamp: String? = nil
        ) {
            self.bytesReceived = bytesReceived
            self.consumerId = consumerId
            self.firCount = firCount
            self.frameHeight = frameHeight
            self.frameWidth = frameWidth
            self.framesDecoded = framesDecoded
            self.framesDropped = framesDropped
            self.framesPerSecond = framesPerSecond
            self.jitter = jitter
            self.jitterBufferDelay = jitterBufferDelay
            self.jitterBufferEmittedCount = jitterBufferEmittedCount
            self.keyFramesDecoded = keyFramesDecoded
            self.mid = mid
            self.mosQuality = mosQuality
            self.packetsLost = packetsLost
            self.packetsReceived = packetsReceived
            self.peerId = peerId
            self.producerId = producerId
            self.ssrc = ssrc
            self.timestamp = timestamp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitVideoProducerStats: Hashable, Sendable, JSON.Coded {
        public var bytesSent: Double?
        public var firCount: Double?
        public var frameHeight: Double?
        public var frameWidth: Double?
        public var framesEncoded: Double?
        public var framesPerSecond: Double?
        public var jitter: Double?
        public var keyFramesEncoded: Double?
        public var mid: String?
        public var mosQuality: Double?
        public var packetsLost: Double?
        public var packetsSent: Double?
        public var pliCount: Double?
        public var producerId: String?
        public var qualityLimitationDurations: Cloudflare.RealtimekitVideoProducerStats.QualityLimitationDurations?
        public var qualityLimitationReason: Cloudflare.RealtimekitVideoProducerStats.QualityLimitationReason?
        public var qualityLimitationResolutionChanges: Double?
        public var rtt: Double?
        public var ssrc: Double?
        public var timestamp: String?

        public init(
            bytesSent: Double? = nil,
            firCount: Double? = nil,
            frameHeight: Double? = nil,
            frameWidth: Double? = nil,
            framesEncoded: Double? = nil,
            framesPerSecond: Double? = nil,
            jitter: Double? = nil,
            keyFramesEncoded: Double? = nil,
            mid: String? = nil,
            mosQuality: Double? = nil,
            packetsLost: Double? = nil,
            packetsSent: Double? = nil,
            pliCount: Double? = nil,
            producerId: String? = nil,
            qualityLimitationDurations: Cloudflare.RealtimekitVideoProducerStats.QualityLimitationDurations? = nil,
            qualityLimitationReason: Cloudflare.RealtimekitVideoProducerStats.QualityLimitationReason? = nil,
            qualityLimitationResolutionChanges: Double? = nil,
            rtt: Double? = nil,
            ssrc: Double? = nil,
            timestamp: String? = nil
        ) {
            self.bytesSent = bytesSent
            self.firCount = firCount
            self.frameHeight = frameHeight
            self.frameWidth = frameWidth
            self.framesEncoded = framesEncoded
            self.framesPerSecond = framesPerSecond
            self.jitter = jitter
            self.keyFramesEncoded = keyFramesEncoded
            self.mid = mid
            self.mosQuality = mosQuality
            self.packetsLost = packetsLost
            self.packetsSent = packetsSent
            self.pliCount = pliCount
            self.producerId = producerId
            self.qualityLimitationDurations = qualityLimitationDurations
            self.qualityLimitationReason = qualityLimitationReason
            self.qualityLimitationResolutionChanges = qualityLimitationResolutionChanges
            self.rtt = rtt
            self.ssrc = ssrc
            self.timestamp = timestamp
        }
    }
}

extension Cloudflare.RealtimekitVideoProducerStats.QualityLimitationReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cpu": .cpu
            case "bandwidth": .bandwidth
            case "none": .none
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cpu: "cpu"
        case .bandwidth: "bandwidth"
        case .none: "none"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Cloudflare.RealtimekitVideoProducerStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QualityLimitationDurations: Hashable, Sendable, JSON.Coded {
        public var bandwidth: Double?
        public var cpu: Double?
        public var none: Double?
        public var other: Double?

        public init(bandwidth: Double? = nil, cpu: Double? = nil, none: Double? = nil, other: Double? = nil) {
            self.bandwidth = bandwidth
            self.cpu = cpu
            self.none = none
            self.other = other
        }
    }
}

extension Cloudflare.RealtimekitVideoProducerStats {
    public enum QualityLimitationReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cpu
        case bandwidth
        case none
        case other
        case otherValue(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingNamespaceWorkerNavigation: Hashable, Sendable, JSON.Coded {
        public var namespaceId: String
        public var namespaceName: String
        public var scriptName: String

        public init(namespaceId: String, namespaceName: String, scriptName: String) {
            self.namespaceId = namespaceId
            self.namespaceName = namespaceName
            self.scriptName = scriptName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ssl: Hashable, Sendable, JSON.Coded {
        public var encrypted: Int64?
        public var unencrypted: Int64?

        public init(encrypted: Int64? = nil, unencrypted: Int64? = nil) {
            self.encrypted = encrypted
            self.unencrypted = unencrypted
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SslProtocols: Hashable, Sendable, JSON.Coded {
        @Named("TLSv1")
        public var tlsv1: Int64?
        @Named("TLSv1.1")
        public var tlsv11: Int64?
        @Named("TLSv1.2")
        public var tlsv12: Int64?
        @Named("TLSv1.3")
        public var tlsv13: Int64?
        public var none: Int64?

        public init(tlsv1: Int64? = nil, tlsv11: Int64? = nil, tlsv12: Int64? = nil, tlsv13: Int64? = nil, none: Int64? = nil) {
            self.tlsv1 = tlsv1
            self.tlsv11 = tlsv11
            self.tlsv12 = tlsv12
            self.tlsv13 = tlsv13
            self.none = none
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RlanalyticsRateLimitAnalyticsActionCounters: Hashable, Sendable, JSON.Coded {
        public var all: Int64?
        public var allow: Int64?
        public var ban: Int64?
        public var error: Int64?
        public var simulate: Int64?

        public init(all: Int64? = nil, allow: Int64? = nil, ban: Int64? = nil, error: Int64? = nil, simulate: Int64? = nil) {
            self.all = all
            self.allow = allow
            self.ban = ban
            self.error = error
            self.simulate = simulate
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitLatencyCumulative: Hashable, Sendable, JSON.Coded {
        @Named("100ms_or_greater_event_fraction")
        public var _100MsOrGreaterEventFraction: Double?
        @Named("250ms_or_greater_event_fraction")
        public var _250MsOrGreaterEventFraction: Double?
        @Named("500ms_or_greater_event_fraction")
        public var _500MsOrGreaterEventFraction: Double?
        public var avg: Double?

        public init(_100MsOrGreaterEventFraction: Double? = nil, _250MsOrGreaterEventFraction: Double? = nil, _500MsOrGreaterEventFraction: Double? = nil, avg: Double? = nil) {
            self._100MsOrGreaterEventFraction = _100MsOrGreaterEventFraction
            self._250MsOrGreaterEventFraction = _250MsOrGreaterEventFraction
            self._500MsOrGreaterEventFraction = _500MsOrGreaterEventFraction
            self.avg = avg
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitPacketLossCumulative: Hashable, Sendable, JSON.Coded {
        @Named("10_or_greater_event_fraction")
        public var _10OrGreaterEventFraction: Double?
        @Named("25_or_greater_event_fraction")
        public var _25OrGreaterEventFraction: Double?
        @Named("50_or_greater_event_fraction")
        public var _50OrGreaterEventFraction: Double?
        @Named("5_or_greater_event_fraction")
        public var _5OrGreaterEventFraction: Double?
        public var avg: Double?

        public init(
            _10OrGreaterEventFraction: Double? = nil,
            _25OrGreaterEventFraction: Double? = nil,
            _50OrGreaterEventFraction: Double? = nil,
            _5OrGreaterEventFraction: Double? = nil,
            avg: Double? = nil
        ) {
            self._10OrGreaterEventFraction = _10OrGreaterEventFraction
            self._25OrGreaterEventFraction = _25OrGreaterEventFraction
            self._50OrGreaterEventFraction = _50OrGreaterEventFraction
            self._5OrGreaterEventFraction = _5OrGreaterEventFraction
            self.avg = avg
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitPercentileStats: Hashable, Sendable, JSON.Coded {
        public var avg: Double?
        public var p50: Double?
        public var p75: Double?
        public var p90: Double?

        public init(avg: Double? = nil, p50: Double? = nil, p75: Double? = nil, p90: Double? = nil) {
            self.avg = avg
            self.p50 = p50
            self.p75 = p75
            self.p90 = p90
        }
    }
}
