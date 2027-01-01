public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Coder
import Coder_Macros
public import Domain
public import IETF_RFC_9562
public import JSON
import JSON_Domain
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsLOCRecord: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var name: String?
        public var proxied: Bool?
        public var settings: Cloudflare.DnsRecordsSettings?
        public var tags: [String]?
        public var ttl: Cloudflare.DnsRecordsTtl?
        public var content: String?
        public var data: Cloudflare.DnsRecordsLOCRecord.Data?
        public var type: String?

        public init(
            comment: String? = nil,
            name: String? = nil,
            proxied: Bool? = nil,
            settings: Cloudflare.DnsRecordsSettings? = nil,
            tags: [String]? = nil,
            ttl: Cloudflare.DnsRecordsTtl? = nil,
            content: String? = nil,
            data: Cloudflare.DnsRecordsLOCRecord.Data? = nil,
            type: String? = nil
        ) {
            self.comment = comment
            self.name = name
            self.proxied = proxied
            self.settings = settings
            self.tags = tags
            self.ttl = ttl
            self.content = content
            self.data = data
            self.type = type
        }
    }
}

extension Cloudflare.DnsRecordsLOCRecord.Data.LatDirection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "N": .n
            case "S": .s
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .n: "N"
        case .s: "S"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DnsRecordsLOCRecord.Data.LongDirection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "E": .e
            case "W": .w
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .e: "E"
        case .w: "W"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DnsRecordsLOCRecord.Data {
    public enum LatDirection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case n
        case s
        case other(String)
    }
}

extension Cloudflare.DnsRecordsLOCRecord.Data {
    public enum LongDirection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case e
        case w
        case other(String)
    }
}

extension Cloudflare.DnsRecordsLOCRecord {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var altitude: Double?
        public var latDegrees: Int64?
        public var latDirection: Cloudflare.DnsRecordsLOCRecord.Data.LatDirection?
        public var latMinutes: Int64?
        public var latSeconds: Double?
        public var longDegrees: Int64?
        public var longDirection: Cloudflare.DnsRecordsLOCRecord.Data.LongDirection?
        public var longMinutes: Int64?
        public var longSeconds: Double?
        public var precisionHorz: Double?
        public var precisionVert: Double?
        public var size: Int64?

        public init(
            altitude: Double? = nil,
            latDegrees: Int64? = nil,
            latDirection: Cloudflare.DnsRecordsLOCRecord.Data.LatDirection? = nil,
            latMinutes: Int64? = nil,
            latSeconds: Double? = nil,
            longDegrees: Int64? = nil,
            longDirection: Cloudflare.DnsRecordsLOCRecord.Data.LongDirection? = nil,
            longMinutes: Int64? = nil,
            longSeconds: Double? = nil,
            precisionHorz: Double? = nil,
            precisionVert: Double? = nil,
            size: Int64? = nil
        ) {
            self.altitude = altitude
            self.latDegrees = latDegrees
            self.latDirection = latDirection
            self.latMinutes = latMinutes
            self.latSeconds = latSeconds
            self.longDegrees = longDegrees
            self.longDirection = longDirection
            self.longMinutes = longMinutes
            self.longSeconds = longSeconds
            self.precisionHorz = precisionHorz
            self.precisionVert = precisionVert
            self.size = size
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsNAPTRRecord: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var name: String?
        public var proxied: Bool?
        public var settings: Cloudflare.DnsRecordsSettings?
        public var tags: [String]?
        public var ttl: Cloudflare.DnsRecordsTtl?
        public var content: String?
        public var data: Cloudflare.DnsRecordsNAPTRRecord.Data?
        public var type: String?

        public init(
            comment: String? = nil,
            name: String? = nil,
            proxied: Bool? = nil,
            settings: Cloudflare.DnsRecordsSettings? = nil,
            tags: [String]? = nil,
            ttl: Cloudflare.DnsRecordsTtl? = nil,
            content: String? = nil,
            data: Cloudflare.DnsRecordsNAPTRRecord.Data? = nil,
            type: String? = nil
        ) {
            self.comment = comment
            self.name = name
            self.proxied = proxied
            self.settings = settings
            self.tags = tags
            self.ttl = ttl
            self.content = content
            self.data = data
            self.type = type
        }
    }
}

extension Cloudflare.DnsRecordsNAPTRRecord {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var flags: String?
        public var order: Int64?
        public var preference: Int64?
        public var regex: String?
        public var replacement: String?
        public var service: String?

        public init(flags: String? = nil, order: Int64? = nil, preference: Int64? = nil, regex: String? = nil, replacement: String? = nil, service: String? = nil) {
            self.flags = flags
            self.order = order
            self.preference = preference
            self.regex = regex
            self.replacement = replacement
            self.service = service
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsSMIMEARecord: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var name: String?
        public var proxied: Bool?
        public var settings: Cloudflare.DnsRecordsSettings?
        public var tags: [String]?
        public var ttl: Cloudflare.DnsRecordsTtl?
        public var content: String?
        public var data: Cloudflare.Data2?
        public var type: String?

        public init(
            comment: String? = nil,
            name: String? = nil,
            proxied: Bool? = nil,
            settings: Cloudflare.DnsRecordsSettings? = nil,
            tags: [String]? = nil,
            ttl: Cloudflare.DnsRecordsTtl? = nil,
            content: String? = nil,
            data: Cloudflare.Data2? = nil,
            type: String? = nil
        ) {
            self.comment = comment
            self.name = name
            self.proxied = proxied
            self.settings = settings
            self.tags = tags
            self.ttl = ttl
            self.content = content
            self.data = data
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsSRVRecord: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var name: String?
        public var proxied: Bool?
        public var settings: Cloudflare.DnsRecordsSettings?
        public var tags: [String]?
        public var ttl: Cloudflare.DnsRecordsTtl?
        public var content: String?
        public var data: Cloudflare.DnsRecordsSRVRecord.Data?
        public var type: String?

        public init(
            comment: String? = nil,
            name: String? = nil,
            proxied: Bool? = nil,
            settings: Cloudflare.DnsRecordsSettings? = nil,
            tags: [String]? = nil,
            ttl: Cloudflare.DnsRecordsTtl? = nil,
            content: String? = nil,
            data: Cloudflare.DnsRecordsSRVRecord.Data? = nil,
            type: String? = nil
        ) {
            self.comment = comment
            self.name = name
            self.proxied = proxied
            self.settings = settings
            self.tags = tags
            self.ttl = ttl
            self.content = content
            self.data = data
            self.type = type
        }
    }
}

extension Cloudflare.DnsRecordsSRVRecord {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var port: Int64?
        public var priority: Int64?
        public var target: Coder::Coder.Text<Domain::Domain>?
        public var weight: Int64?

        public init(port: Int64? = nil, priority: Int64? = nil, target: Coder::Coder.Text<Domain::Domain>? = nil, weight: Int64? = nil) {
            self.port = port
            self.priority = priority
            self.target = target
            self.weight = weight
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsSSHFPRecord: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var name: String?
        public var proxied: Bool?
        public var settings: Cloudflare.DnsRecordsSettings?
        public var tags: [String]?
        public var ttl: Cloudflare.DnsRecordsTtl?
        public var content: String?
        public var data: Cloudflare.DnsRecordsSSHFPRecord.Data?
        public var type: String?

        public init(
            comment: String? = nil,
            name: String? = nil,
            proxied: Bool? = nil,
            settings: Cloudflare.DnsRecordsSettings? = nil,
            tags: [String]? = nil,
            ttl: Cloudflare.DnsRecordsTtl? = nil,
            content: String? = nil,
            data: Cloudflare.DnsRecordsSSHFPRecord.Data? = nil,
            type: String? = nil
        ) {
            self.comment = comment
            self.name = name
            self.proxied = proxied
            self.settings = settings
            self.tags = tags
            self.ttl = ttl
            self.content = content
            self.data = data
            self.type = type
        }
    }
}

extension Cloudflare.DnsRecordsSSHFPRecord {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var algorithm: Int64?
        public var fingerprint: String?
        public var type: Int64?

        public init(algorithm: Int64? = nil, fingerprint: String? = nil, type: Int64? = nil) {
            self.algorithm = algorithm
            self.fingerprint = fingerprint
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsSVCBRecord: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var name: String?
        public var proxied: Bool?
        public var settings: Cloudflare.DnsRecordsSettings?
        public var tags: [String]?
        public var ttl: Cloudflare.DnsRecordsTtl?
        public var content: String?
        public var data: Cloudflare.Data?
        public var type: String?

        public init(
            comment: String? = nil,
            name: String? = nil,
            proxied: Bool? = nil,
            settings: Cloudflare.DnsRecordsSettings? = nil,
            tags: [String]? = nil,
            ttl: Cloudflare.DnsRecordsTtl? = nil,
            content: String? = nil,
            data: Cloudflare.Data? = nil,
            type: String? = nil
        ) {
            self.comment = comment
            self.name = name
            self.proxied = proxied
            self.settings = settings
            self.tags = tags
            self.ttl = ttl
            self.content = content
            self.data = data
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsTLSARecord: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var name: String?
        public var proxied: Bool?
        public var settings: Cloudflare.DnsRecordsSettings?
        public var tags: [String]?
        public var ttl: Cloudflare.DnsRecordsTtl?
        public var content: String?
        public var data: Cloudflare.Data2?
        public var type: String?

        public init(
            comment: String? = nil,
            name: String? = nil,
            proxied: Bool? = nil,
            settings: Cloudflare.DnsRecordsSettings? = nil,
            tags: [String]? = nil,
            ttl: Cloudflare.DnsRecordsTtl? = nil,
            content: String? = nil,
            data: Cloudflare.Data2? = nil,
            type: String? = nil
        ) {
            self.comment = comment
            self.name = name
            self.proxied = proxied
            self.settings = settings
            self.tags = tags
            self.ttl = ttl
            self.content = content
            self.data = data
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsURIRecord: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var name: String?
        public var proxied: Bool?
        public var settings: Cloudflare.DnsRecordsSettings?
        public var tags: [String]?
        public var ttl: Cloudflare.DnsRecordsTtl?
        public var content: String?
        public var data: Cloudflare.DnsRecordsURIRecord.Data?
        public var priority: Int64?
        public var type: String?

        public init(
            comment: String? = nil,
            name: String? = nil,
            proxied: Bool? = nil,
            settings: Cloudflare.DnsRecordsSettings? = nil,
            tags: [String]? = nil,
            ttl: Cloudflare.DnsRecordsTtl? = nil,
            content: String? = nil,
            data: Cloudflare.DnsRecordsURIRecord.Data? = nil,
            priority: Int64? = nil,
            type: String? = nil
        ) {
            self.comment = comment
            self.name = name
            self.proxied = proxied
            self.settings = settings
            self.tags = tags
            self.ttl = ttl
            self.content = content
            self.data = data
            self.priority = priority
            self.type = type
        }
    }
}

extension Cloudflare.DnsRecordsURIRecord {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var target: String?
        public var weight: Int64?

        public init(target: String? = nil, weight: Int64? = nil) {
            self.target = target
            self.weight = weight
        }
    }
}

extension Cloudflare {
    public enum DnsSettingsZoneNameservers: Hashable, Sendable, JSON.Coded {
        indirect case dnsSettingsZoneNameserversCloudflare(Cloudflare.DnsSettingsZoneNameserversCloudflare)
        indirect case dnsSettingsZoneNameserversCustomExisting(Cloudflare.DnsSettingsZoneNameserversCustomExisting)
        indirect case dnsSettingsZoneNameserversCustomSet(Cloudflare.DnsSettingsZoneNameserversCustomSet)
        case other(JSON)
    }
}

extension Cloudflare.DnsSettingsZoneNameservers {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("custom") { return .dnsSettingsZoneNameserversCustomSet(try Cloudflare.DnsSettingsZoneNameserversCustomSet.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["type"]) {
                    do throws(JSON.Error) {
                        return .dnsSettingsZoneNameserversCloudflare(try Cloudflare.DnsSettingsZoneNameserversCloudflare.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["type"]) {
                    return .dnsSettingsZoneNameserversCustomExisting(try Cloudflare.DnsSettingsZoneNameserversCustomExisting.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dnsSettingsZoneNameserversCloudflare(let value): try Cloudflare.DnsSettingsZoneNameserversCloudflare.coder.json(value)
                case .dnsSettingsZoneNameserversCustomExisting(let value): try Cloudflare.DnsSettingsZoneNameserversCustomExisting.coder.json(value)
                case .dnsSettingsZoneNameserversCustomSet(let value): try Cloudflare.DnsSettingsZoneNameserversCustomSet.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnssecDnskeyRecord: Hashable, Sendable, JSON.Coded {
        @Named("Algorithm")
        public var algorithm: Int64?
        @Named("Flags")
        public var flags: Int64?
        @Named("Hdr")
        public var hdr: Cloudflare.DnssecDnskeyRecordHeader?
        @Named("Protocol")
        public var `protocol`: Int64?
        @Named("PublicKey")
        public var publicKey: String?

        public init(algorithm: Int64? = nil, flags: Int64? = nil, hdr: Cloudflare.DnssecDnskeyRecordHeader? = nil, protocol: Int64? = nil, publicKey: String? = nil) {
            self.algorithm = algorithm
            self.flags = flags
            self.hdr = hdr
            self.`protocol` = `protocol`
            self.publicKey = publicKey
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InfraIPv4Host: Hashable, Sendable, JSON.Coded {
        public var ipv4: String
        public var network: Cloudflare.InfraNetwork

        public init(ipv4: String, network: Cloudflare.InfraNetwork) {
            self.ipv4 = ipv4
            self.network = network
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InfraIPv6Host: Hashable, Sendable, JSON.Coded {
        public var ipv6: String
        public var network: Cloudflare.InfraNetwork

        public init(ipv6: String, network: Cloudflare.InfraNetwork) {
            self.ipv6 = ipv6
            self.network = network
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InfraDualStackHost: Hashable, Sendable, JSON.Coded {
        public var ipv4: String
        public var ipv6: String
        public var network: Cloudflare.InfraNetwork

        public init(ipv4: String, ipv6: String, network: Cloudflare.InfraNetwork) {
            self.ipv4 = ipv4
            self.ipv6 = ipv6
            self.network = network
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InfraHostnameHost: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public var resolverNetwork: Cloudflare.InfraResolverNetwork

        public init(hostname: String, resolverNetwork: Cloudflare.InfraResolverNetwork) {
            self.hostname = hostname
            self.resolverNetwork = resolverNetwork
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicTransitHopResult: Hashable, Sendable, JSON.Coded {
        public var nodes: [Cloudflare.MagicTransitNodeResult]?
        public var packetsLost: Int64?
        public var packetsSent: Int64?
        public var packetsTtl: Int64?

        public init(nodes: [Cloudflare.MagicTransitNodeResult]? = nil, packetsLost: Int64? = nil, packetsSent: Int64? = nil, packetsTtl: Int64? = nil) {
            self.nodes = nodes
            self.packetsLost = packetsLost
            self.packetsSent = packetsSent
            self.packetsTtl = packetsTtl
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetrySnapshotQdiscCake: Hashable, Sendable, JSON.Coded {
        public var avgHdrOffset: Double
        public var capacityEstimate: Double
        public var maxAdjSize: Double
        public var maxNetworkSize: Double
        public var memoryLimit: Double
        public var memoryUsed: Double
        public var minAdjSize: Double
        public var minNetworkSize: Double
        public var options: Cloudflare.MconnTelemetrySnapshotQdiscCakeOptions
        public var tins: [Cloudflare.MconnTelemetrySnapshotQdiscCakeTin]

        public init(
            avgHdrOffset: Double,
            capacityEstimate: Double,
            maxAdjSize: Double,
            maxNetworkSize: Double,
            memoryLimit: Double,
            memoryUsed: Double,
            minAdjSize: Double,
            minNetworkSize: Double,
            options: Cloudflare.MconnTelemetrySnapshotQdiscCakeOptions,
            tins: [Cloudflare.MconnTelemetrySnapshotQdiscCakeTin]
        ) {
            self.avgHdrOffset = avgHdrOffset
            self.capacityEstimate = capacityEstimate
            self.maxAdjSize = maxAdjSize
            self.maxNetworkSize = maxNetworkSize
            self.memoryLimit = memoryLimit
            self.memoryUsed = memoryUsed
            self.minAdjSize = minAdjSize
            self.minNetworkSize = minNetworkSize
            self.options = options
            self.tins = tins
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryReportFinding: Hashable, Sendable, JSON.Coded {
        public var conditions: [String]
        public var cwe: String
        public var id: String
        public var impact: String
        public var location: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding.Location
        public var reachability: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportReachability]
        public var remediation: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding.Remediation
        public var rootCause: String
        public var severity: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding.Severity
        public var severityBasis: String
        public var summary: String
        public var telemetry: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding.Telemetry
        public var title: String
        public var trace: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportTraceStep]
        public var attackerPosition: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding.AttackerPosition?
        public var externalLinks: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportExternalLink]?
        public var impactIds: [String]?
        public var openQuestion: String?
        public var proofMethod: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding.ProofMethod?
        public var proofState: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding.ProofState?
        public var threatIds: [String]?
        public var wafRules: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWafRules?

        @inline(never)
        public init(
            conditions: [String],
            cwe: String,
            id: String,
            impact: String,
            location: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding.Location,
            reachability: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportReachability],
            remediation: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding.Remediation,
            rootCause: String,
            severity: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding.Severity,
            severityBasis: String,
            summary: String,
            telemetry: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding.Telemetry,
            title: String,
            trace: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportTraceStep],
            attackerPosition: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding.AttackerPosition? = nil,
            externalLinks: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportExternalLink]? = nil,
            impactIds: [String]? = nil,
            openQuestion: String? = nil,
            proofMethod: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding.ProofMethod? = nil,
            proofState: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding.ProofState? = nil,
            threatIds: [String]? = nil,
            wafRules: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWafRules? = nil
        ) {
            self.conditions = conditions
            self.cwe = cwe
            self.id = id
            self.impact = impact
            self.location = location
            self.reachability = reachability
            self.remediation = remediation
            self.rootCause = rootCause
            self.severity = severity
            self.severityBasis = severityBasis
            self.summary = summary
            self.telemetry = telemetry
            self.title = title
            self.trace = trace
            self.attackerPosition = attackerPosition
            self.externalLinks = externalLinks
            self.impactIds = impactIds
            self.openQuestion = openQuestion
            self.proofMethod = proofMethod
            self.proofState = proofState
            self.threatIds = threatIds
            self.wafRules = wafRules
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding.AttackerPosition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "external": .external
            case "authenticated": .authenticated
            case "internal": .`internal`
            case "post_compromise": .postCompromise
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .external: "external"
        case .authenticated: "authenticated"
        case .`internal`: "internal"
        case .postCompromise: "post_compromise"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding.ProofMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "structural": .structural
            case "experimental": .experimental
            case "acquired_source": .acquiredSource
            case "public_knowledge": .publicKnowledge
            case "team_question": .teamQuestion
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .structural: "structural"
        case .experimental: "experimental"
        case .acquiredSource: "acquired_source"
        case .publicKnowledge: "public_knowledge"
        case .teamQuestion: "team_question"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding.ProofState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "closed": .closed
            case "pending_source": .pendingSource
            case "pending_public": .pendingPublic
            case "pending_experiment": .pendingExperiment
            case "pending_team": .pendingTeam
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .closed: "closed"
        case .pendingSource: "pending_source"
        case .pendingPublic: "pending_public"
        case .pendingExperiment: "pending_experiment"
        case .pendingTeam: "pending_team"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "critical": .critical
            case "high": .high
            case "medium": .medium
            case "low": .low
            case "info": .info
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .critical: "critical"
        case .high: "high"
        case .medium: "medium"
        case .low: "low"
        case .info: "info"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding.Telemetry.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "no_route": .noRoute
            case "no_telemetry": .noTelemetry
            case "no_match": .noMatch
            case "matched": .matched
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noRoute: "no_route"
        case .noTelemetry: "no_telemetry"
        case .noMatch: "no_match"
        case .matched: "matched"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding.Telemetry {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noRoute
        case noTelemetry
        case noMatch
        case matched
        case other(String)
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding {
    public enum AttackerPosition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case external
        case authenticated
        case `internal`
        case postCompromise
        case other(String)
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var file: String
        public var line: Int64
        public var repo: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var route: String?

        public init(file: String, line: Int64, repo: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, route: String? = nil) {
            self.file = file
            self.line = line
            self.repo = repo
            self.route = route
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding {
    public enum ProofMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case structural
        case experimental
        case acquiredSource
        case publicKnowledge
        case teamQuestion
        case other(String)
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding {
    public enum ProofState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closed
        case pendingSource
        case pendingPublic
        case pendingExperiment
        case pendingTeam
        case other(String)
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding {
    @Coded(keys: .snake)
    public struct Remediation: Hashable, Sendable, JSON.Coded {
        public var strategy: String
        public var codeChanges: String?

        public init(strategy: String, codeChanges: String? = nil) {
            self.strategy = strategy
            self.codeChanges = codeChanges
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case info
        case other(String)
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Telemetry: Hashable, Sendable, JSON.Coded {
        public var references: [String]
        public var state: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding.Telemetry.State

        public init(references: [String], state: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportFinding.Telemetry.State) {
            self.references = references
            self.state = state
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAccountRulesPlanRemoteRule: Hashable, Sendable, JSON.Coded {
        public var actions: [Cloudflare.EmailRuleAction]?
        public var enabled: Bool?
        public var id: String?
        public var matchers: [Cloudflare.EmailRuleMatcher]?
        public var ownerWorkerName: String?
        public var source: Cloudflare.EmailAccountRulesPlanRemoteRule.Source?

        public init(
            actions: [Cloudflare.EmailRuleAction]? = nil,
            enabled: Bool? = nil,
            id: String? = nil,
            matchers: [Cloudflare.EmailRuleMatcher]? = nil,
            ownerWorkerName: String? = nil,
            source: Cloudflare.EmailAccountRulesPlanRemoteRule.Source? = nil
        ) {
            self.actions = actions
            self.enabled = enabled
            self.id = id
            self.matchers = matchers
            self.ownerWorkerName = ownerWorkerName
            self.source = source
        }
    }
}

extension Cloudflare.EmailAccountRulesPlanRemoteRule.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "wrangler": .wrangler
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .wrangler: "wrangler"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailAccountRulesPlanRemoteRule {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case wrangler
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryReportObservedWafRule: Hashable, Sendable, JSON.Coded {
        public var hitVolume: Double
        public var id: String
        public var paths: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportObservedPath]
        public var ruleId: String
        public var name: String?
        public var ruleVersion: Int64?

        public init(hitVolume: Double, id: String, paths: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportObservedPath], ruleId: String, name: String? = nil, ruleVersion: Int64? = nil) {
            self.hitVolume = hitVolume
            self.id = id
            self.paths = paths
            self.ruleId = ruleId
            self.name = name
            self.ruleVersion = ruleVersion
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryReportWebAssetsOperation: Hashable, Sendable, JSON.Coded {
        public var endpoint: String
        public var host: String
        public var id: String
        public var method: String
        public var riskLabels: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWebAssetsRisk]
        public var performance: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWebAssetsPerformance?

        public init(
            endpoint: String,
            host: String,
            id: String,
            method: String,
            riskLabels: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWebAssetsRisk],
            performance: Cloudflare.ManagedDefenseVulnerabilityDiscoveryReportWebAssetsPerformance? = nil
        ) {
            self.endpoint = endpoint
            self.host = host
            self.id = id
            self.method = method
            self.riskLabels = riskLabels
            self.performance = performance
        }
    }
}
