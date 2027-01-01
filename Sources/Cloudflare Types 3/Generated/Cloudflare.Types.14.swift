public import Cloudflare_Namespace
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_791
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_791
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetryEvent: Hashable, Sendable, JSON.Coded {
        public var k: Cloudflare.MconnTelemetryEvent.K
        @Rest
        public var additional: [String: JSON]

        public init(k: Cloudflare.MconnTelemetryEvent.K, additional: [String: JSON] = [:]) {
            self.k = k
            self.additional = additional
        }
    }
}

extension Cloudflare.MconnTelemetryEvent.K {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Init": .`init`
            case "Leave": .leave
            case "StartAttestation": .startAttestation
            case "FinishAttestationSuccess": .finishAttestationSuccess
            case "FinishAttestationFailure": .finishAttestationFailure
            case "StartRotateCryptKey": .startRotateCryptKey
            case "FinishRotateCryptKeySuccess": .finishRotateCryptKeySuccess
            case "FinishRotateCryptKeyFailure": .finishRotateCryptKeyFailure
            case "StartRotatePki": .startRotatePki
            case "FinishRotatePkiSuccess": .finishRotatePkiSuccess
            case "FinishRotatePkiFailure": .finishRotatePkiFailure
            case "StartUpgrade": .startUpgrade
            case "FinishUpgradeSuccess": .finishUpgradeSuccess
            case "FinishUpgradeFailure": .finishUpgradeFailure
            case "BlessSlotSuccess": .blessSlotSuccess
            case "BlessSlotPending": .blessSlotPending
            case "BlessSlotFailure": .blessSlotFailure
            case "Reconcile": .reconcile
            case "ConfigureCloudflaredTunnel": .configureCloudflaredTunnel
            case "RekeyInstallBoth": .rekeyInstallBoth
            case "RekeyStart": .rekeyStart
            case "RekeyRestart": .rekeyRestart
            case "RekeyAdvance": .rekeyAdvance
            case "RekeyComplete": .rekeyComplete
            case "RekeyReset": .rekeyReset
            case "HaTransition": .haTransition
            case "HaError": .haError
            case "HaInit": .haInit
            case "HaLeave": .haLeave
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`init`: "Init"
        case .leave: "Leave"
        case .startAttestation: "StartAttestation"
        case .finishAttestationSuccess: "FinishAttestationSuccess"
        case .finishAttestationFailure: "FinishAttestationFailure"
        case .startRotateCryptKey: "StartRotateCryptKey"
        case .finishRotateCryptKeySuccess: "FinishRotateCryptKeySuccess"
        case .finishRotateCryptKeyFailure: "FinishRotateCryptKeyFailure"
        case .startRotatePki: "StartRotatePki"
        case .finishRotatePkiSuccess: "FinishRotatePkiSuccess"
        case .finishRotatePkiFailure: "FinishRotatePkiFailure"
        case .startUpgrade: "StartUpgrade"
        case .finishUpgradeSuccess: "FinishUpgradeSuccess"
        case .finishUpgradeFailure: "FinishUpgradeFailure"
        case .blessSlotSuccess: "BlessSlotSuccess"
        case .blessSlotPending: "BlessSlotPending"
        case .blessSlotFailure: "BlessSlotFailure"
        case .reconcile: "Reconcile"
        case .configureCloudflaredTunnel: "ConfigureCloudflaredTunnel"
        case .rekeyInstallBoth: "RekeyInstallBoth"
        case .rekeyStart: "RekeyStart"
        case .rekeyRestart: "RekeyRestart"
        case .rekeyAdvance: "RekeyAdvance"
        case .rekeyComplete: "RekeyComplete"
        case .rekeyReset: "RekeyReset"
        case .haTransition: "HaTransition"
        case .haError: "HaError"
        case .haInit: "HaInit"
        case .haLeave: "HaLeave"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MconnTelemetryEvent {
    public enum K: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `init`
        case leave
        case startAttestation
        case finishAttestationSuccess
        case finishAttestationFailure
        case startRotateCryptKey
        case finishRotateCryptKeySuccess
        case finishRotateCryptKeyFailure
        case startRotatePki
        case finishRotatePkiSuccess
        case finishRotatePkiFailure
        case startUpgrade
        case finishUpgradeSuccess
        case finishUpgradeFailure
        case blessSlotSuccess
        case blessSlotPending
        case blessSlotFailure
        case reconcile
        case configureCloudflaredTunnel
        case rekeyInstallBoth
        case rekeyStart
        case rekeyRestart
        case rekeyAdvance
        case rekeyComplete
        case rekeyReset
        case haTransition
        case haError
        case haInit
        case haLeave
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetrySnapshotMetadata: Hashable, Sendable, JSON.Coded {
        public var a: Double
        public var t: Double

        public init(a: Double, t: Double) {
            self.a = a
            self.t = t
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetrySnapshotBond: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var status: String

        public init(name: String, status: String) {
            self.name = name
            self.status = status
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetrySnapshotDhcpLease: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var expiryTime: Double
        public var hostname: String
        public var interfaceName: String
        public var ipAddress: String
        public var macAddress: String

        public init(clientId: String, expiryTime: Double, hostname: String, interfaceName: String, ipAddress: String, macAddress: String) {
            self.clientId = clientId
            self.expiryTime = expiryTime
            self.hostname = hostname
            self.interfaceName = interfaceName
            self.ipAddress = ipAddress
            self.macAddress = macAddress
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetrySnapshotDisk: Hashable, Sendable, JSON.Coded {
        public var inProgress: Double
        public var major: Double
        public var merged: Double
        public var minor: Double
        public var name: String
        public var reads: Double
        public var sectorsRead: Double
        public var sectorsWritten: Double
        public var timeInProgressMs: Double
        public var timeReadingMs: Double
        public var timeWritingMs: Double
        public var weightedTimeInProgressMs: Double
        public var writes: Double
        public var writesMerged: Double
        public var discards: Double?
        public var discardsMerged: Double?
        public var flushes: Double?
        public var sectorsDiscarded: Double?
        public var timeDiscardingMs: Double?
        public var timeFlushingMs: Double?

        public init(
            inProgress: Double,
            major: Double,
            merged: Double,
            minor: Double,
            name: String,
            reads: Double,
            sectorsRead: Double,
            sectorsWritten: Double,
            timeInProgressMs: Double,
            timeReadingMs: Double,
            timeWritingMs: Double,
            weightedTimeInProgressMs: Double,
            writes: Double,
            writesMerged: Double,
            discards: Double? = nil,
            discardsMerged: Double? = nil,
            flushes: Double? = nil,
            sectorsDiscarded: Double? = nil,
            timeDiscardingMs: Double? = nil,
            timeFlushingMs: Double? = nil
        ) {
            self.inProgress = inProgress
            self.major = major
            self.merged = merged
            self.minor = minor
            self.name = name
            self.reads = reads
            self.sectorsRead = sectorsRead
            self.sectorsWritten = sectorsWritten
            self.timeInProgressMs = timeInProgressMs
            self.timeReadingMs = timeReadingMs
            self.timeWritingMs = timeWritingMs
            self.weightedTimeInProgressMs = weightedTimeInProgressMs
            self.writes = writes
            self.writesMerged = writesMerged
            self.discards = discards
            self.discardsMerged = discardsMerged
            self.flushes = flushes
            self.sectorsDiscarded = sectorsDiscarded
            self.timeDiscardingMs = timeDiscardingMs
            self.timeFlushingMs = timeFlushingMs
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetrySnapshotMount: Hashable, Sendable, JSON.Coded {
        public var fileSystem: String
        public var kind: String
        public var mountPoint: String
        public var name: String
        public var availableBytes: Double?
        public var availableInodes: Double?
        public var isReadOnly: Bool?
        public var isRemovable: Bool?
        public var totalBytes: Double?
        public var totalInodes: Double?

        public init(
            fileSystem: String,
            kind: String,
            mountPoint: String,
            name: String,
            availableBytes: Double? = nil,
            availableInodes: Double? = nil,
            isReadOnly: Bool? = nil,
            isRemovable: Bool? = nil,
            totalBytes: Double? = nil,
            totalInodes: Double? = nil
        ) {
            self.fileSystem = fileSystem
            self.kind = kind
            self.mountPoint = mountPoint
            self.name = name
            self.availableBytes = availableBytes
            self.availableInodes = availableInodes
            self.isReadOnly = isReadOnly
            self.isRemovable = isRemovable
            self.totalBytes = totalBytes
            self.totalInodes = totalInodes
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetrySnapshotNetdev: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var recvBytes: Double
        public var recvCompressed: Double
        public var recvDrop: Double
        public var recvErrs: Double
        public var recvFifo: Double
        public var recvFrame: Double
        public var recvMulticast: Double
        public var recvPackets: Double
        public var sentBytes: Double
        public var sentCarrier: Double
        public var sentColls: Double
        public var sentCompressed: Double
        public var sentDrop: Double
        public var sentErrs: Double
        public var sentFifo: Double
        public var sentPackets: Double

        public init(
            name: String,
            recvBytes: Double,
            recvCompressed: Double,
            recvDrop: Double,
            recvErrs: Double,
            recvFifo: Double,
            recvFrame: Double,
            recvMulticast: Double,
            recvPackets: Double,
            sentBytes: Double,
            sentCarrier: Double,
            sentColls: Double,
            sentCompressed: Double,
            sentDrop: Double,
            sentErrs: Double,
            sentFifo: Double,
            sentPackets: Double
        ) {
            self.name = name
            self.recvBytes = recvBytes
            self.recvCompressed = recvCompressed
            self.recvDrop = recvDrop
            self.recvErrs = recvErrs
            self.recvFifo = recvFifo
            self.recvFrame = recvFrame
            self.recvMulticast = recvMulticast
            self.recvPackets = recvPackets
            self.sentBytes = sentBytes
            self.sentCarrier = sentCarrier
            self.sentColls = sentColls
            self.sentCompressed = sentCompressed
            self.sentDrop = sentDrop
            self.sentErrs = sentErrs
            self.sentFifo = sentFifo
            self.sentPackets = sentPackets
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetrySnapshotRoute: Hashable, Sendable, JSON.Coded {
        public var destination: String
        public var interfaceName: String
        public var kind: String
        public var metric: Double
        public var gateway: String?
        public var weight: Double?

        public init(destination: String, interfaceName: String, kind: String, metric: Double, gateway: String? = nil, weight: Double? = nil) {
            self.destination = destination
            self.interfaceName = interfaceName
            self.kind = kind
            self.metric = metric
            self.gateway = gateway
            self.weight = weight
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetrySnapshotThermal: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var criticalCelcius: Double?
        public var currentCelcius: Double?
        public var maxCelcius: Double?

        public init(label: String, criticalCelcius: Double? = nil, currentCelcius: Double? = nil, maxCelcius: Double? = nil) {
            self.label = label
            self.criticalCelcius = criticalCelcius
            self.currentCelcius = currentCelcius
            self.maxCelcius = maxCelcius
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetrySnapshotTunnel: Hashable, Sendable, JSON.Coded {
        public var healthState: String
        public var healthValue: Double
        public var interfaceName: String
        public var tunnelId: String
        public var jitterMs: Double?
        public var latencyMs: Double?
        public var natdResult: String?
        public var natdState: Double?
        public var natdTarget: String?
        public var probedMtu: Double?
        public var recentHealthyPings: Double?
        public var recentUnhealthyPings: Double?

        public init(
            healthState: String,
            healthValue: Double,
            interfaceName: String,
            tunnelId: String,
            jitterMs: Double? = nil,
            latencyMs: Double? = nil,
            natdResult: String? = nil,
            natdState: Double? = nil,
            natdTarget: String? = nil,
            probedMtu: Double? = nil,
            recentHealthyPings: Double? = nil,
            recentUnhealthyPings: Double? = nil
        ) {
            self.healthState = healthState
            self.healthValue = healthValue
            self.interfaceName = interfaceName
            self.tunnelId = tunnelId
            self.jitterMs = jitterMs
            self.latencyMs = latencyMs
            self.natdResult = natdResult
            self.natdState = natdState
            self.natdTarget = natdTarget
            self.probedMtu = probedMtu
            self.recentHealthyPings = recentHealthyPings
            self.recentUnhealthyPings = recentUnhealthyPings
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnCustomerDevice: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var serialNumber: String?
        public var type: Cloudflare.MconnCustomerDevice.TypeValue?

        public init(id: String, serialNumber: String? = nil, type: Cloudflare.MconnCustomerDevice.TypeValue? = nil) {
            self.id = id
            self.serialNumber = serialNumber
            self.type = type
        }
    }
}

extension Cloudflare.MconnCustomerDevice.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MANAGED": .managed
            case "LICENSED": .licensed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .managed: "MANAGED"
        case .licensed: "LICENSED"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MconnCustomerDevice {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managed
        case licensed
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicBgpStatusWithState: Hashable, Sendable, JSON.Coded {
        public var state: Cloudflare.MagicBgpStatusWithState.State
        public var tcpEstablished: Bool
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var bgpState: String?
        public var cfSpeakerIp: Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>?
        public var cfSpeakerPort: Int64?
        public var customerSpeakerIp: Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>?
        public var customerSpeakerPort: Int64?

        public init(
            state: Cloudflare.MagicBgpStatusWithState.State,
            tcpEstablished: Bool,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            bgpState: String? = nil,
            cfSpeakerIp: Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>? = nil,
            cfSpeakerPort: Int64? = nil,
            customerSpeakerIp: Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>? = nil,
            customerSpeakerPort: Int64? = nil
        ) {
            self.state = state
            self.tcpEstablished = tcpEstablished
            self.updatedAt = updatedAt
            self.bgpState = bgpState
            self.cfSpeakerIp = cfSpeakerIp
            self.cfSpeakerPort = cfSpeakerPort
            self.customerSpeakerIp = customerSpeakerIp
            self.customerSpeakerPort = customerSpeakerPort
        }
    }
}

extension Cloudflare.MagicBgpStatusWithState.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BGP_DOWN": .bgpDown
            case "BGP_UP": .bgpUp
            case "BGP_ESTABLISHING": .bgpEstablishing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bgpDown: "BGP_DOWN"
        case .bgpUp: "BGP_UP"
        case .bgpEstablishing: "BGP_ESTABLISHING"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicBgpStatusWithState {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bgpDown
        case bgpUp
        case bgpEstablishing
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicRedundancyMemberData: Hashable, Sendable, JSON.Coded {
        public var data: JSON
        public var type: Cloudflare.MagicRedundancyMemberData.TypeValue

        public init(data: JSON, type: Cloudflare.MagicRedundancyMemberData.TypeValue) {
            self.data = data
            self.type = type
        }
    }
}

extension Cloudflare.MagicRedundancyMemberData.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gre": .gre
            case "ipsec": .ipsec
            case "cni": .cni
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gre: "gre"
        case .ipsec: "ipsec"
        case .cni: "cni"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicRedundancyMemberData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gre
        case ipsec
        case cni
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicDhcpOption: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var type: Cloudflare.MagicDhcpOption.TypeValue
        public var value: String

        public init(code: Int64, type: Cloudflare.MagicDhcpOption.TypeValue, value: String) {
            self.code = code
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare.MagicDhcpOption.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "hex": .hex
            case "ip": .ip
            case "byte": .byte
            case "short": .short
            case "integer": .integer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .hex: "hex"
        case .ip: "ip"
        case .byte: "byte"
        case .short: "short"
        case .integer: "integer"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicDhcpOption {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case hex
        case ip
        case byte
        case short
        case integer
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicWanStaticAddressing: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var gatewayAddress: String
        public var secondaryAddress: String?
        public var secondaryGatewayAddress: String?

        public init(address: String, gatewayAddress: String, secondaryAddress: String? = nil, secondaryGatewayAddress: String? = nil) {
            self.address = address
            self.gatewayAddress = gatewayAddress
            self.secondaryAddress = secondaryAddress
            self.secondaryGatewayAddress = secondaryGatewayAddress
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryCuratedReportPublication: Hashable, Sendable, JSON.Coded {
        public var publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var revisionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var version: Int64

        public init(publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, revisionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, version: Int64) {
            self.publishedAt = publishedAt
            self.revisionId = revisionId
            self.version = version
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportError: Hashable, Sendable, JSON.Coded {
        public let code: Cloudflare.ImportError.Code
        public let message: Cloudflare.ImportError.Message

        public init() {
            self.code = .workerImportFailed
            self.message = .workerImportFailed
        }

        private init(code: Cloudflare.ImportError.Code, message: Cloudflare.ImportError.Message) {
            self.code = code
            self.message = message
        }
    }
}

extension Cloudflare.ImportError.Code {
    public var description: String { rawValue }
}

extension Cloudflare.ImportError.Message {
    public var description: String { rawValue }
}

extension Cloudflare.ImportError {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workerImportFailed = "worker_import_failed"
    }
}

extension Cloudflare.ImportError {
    public enum Message: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workerImportFailed = "Worker import failed."
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryConsolidatedReportRepository: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var reportStatus: Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedReportRepository.ReportStatus
        public var scanStatus: Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedReportRepository.ScanStatus

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            reportStatus: Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedReportRepository.ReportStatus,
            scanStatus: Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedReportRepository.ScanStatus
        ) {
            self.id = id
            self.name = name
            self.reportStatus = reportStatus
            self.scanStatus = scanStatus
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedReportRepository.ReportStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_ready": .notReady
            case "pending_review": .pendingReview
            case "published": .published
            case "withdrawn": .withdrawn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notReady: "not_ready"
        case .pendingReview: "pending_review"
        case .published: "published"
        case .withdrawn: "withdrawn"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedReportRepository.ScanStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "requested": .requested
            case "accepted": .accepted
            case "running": .running
            case "completed": .completed
            case "failed": .failed
            case "rejected": .rejected
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requested: "requested"
        case .accepted: "accepted"
        case .running: "running"
        case .completed: "completed"
        case .failed: "failed"
        case .rejected: "rejected"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedReportRepository {
    public enum ReportStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notReady
        case pendingReview
        case published
        case withdrawn
        case other(String)
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryConsolidatedReportRepository {
    public enum ScanStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requested
        case accepted
        case running
        case completed
        case failed
        case rejected
        case cancelled
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct ManagedDefenseVulnerabilityDiscoveryScanRepository: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var reportStatus: Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanRepository.ReportStatus
        public var status: Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanRepository.Status
        public var phase: Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanRepository.Phase?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            reportStatus: Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanRepository.ReportStatus,
            status: Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanRepository.Status,
            phase: Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanRepository.Phase? = nil
        ) {
            self.id = id
            self.name = name
            self.reportStatus = reportStatus
            self.status = status
            self.phase = phase
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanRepository.Phase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "provisioning": .provisioning
            case "indexing": .indexing
            case "analyzing": .analyzing
            case "reporting": .reporting
            case "finalizing": .finalizing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .provisioning: "provisioning"
        case .indexing: "indexing"
        case .analyzing: "analyzing"
        case .reporting: "reporting"
        case .finalizing: "finalizing"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanRepository.ReportStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_ready": .notReady
            case "pending_review": .pendingReview
            case "published": .published
            case "withdrawn": .withdrawn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notReady: "not_ready"
        case .pendingReview: "pending_review"
        case .published: "published"
        case .withdrawn: "withdrawn"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanRepository.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "requested": .requested
            case "accepted": .accepted
            case "running": .running
            case "completed": .completed
            case "failed": .failed
            case "rejected": .rejected
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requested: "requested"
        case .accepted: "accepted"
        case .running: "running"
        case .completed: "completed"
        case .failed: "failed"
        case .rejected: "rejected"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanRepository {
    public enum Phase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provisioning
        case indexing
        case analyzing
        case reporting
        case finalizing
        case other(String)
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanRepository {
    public enum ReportStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notReady
        case pendingReview
        case published
        case withdrawn
        case other(String)
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanRepository {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requested
        case accepted
        case running
        case completed
        case failed
        case rejected
        case cancelled
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoqCloudflareJwtToken: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var jti: String
        public var operations: [Cloudflare.MoqCloudflareJwtToken.Operations]
        public var label: String?
        public var secret: String?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            jti: String,
            operations: [Cloudflare.MoqCloudflareJwtToken.Operations],
            label: String? = nil,
            secret: String? = nil
        ) {
            self.created = created
            self.expires = expires
            self.jti = jti
            self.operations = operations
            self.label = label
            self.secret = secret
        }
    }
}

extension Cloudflare.MoqCloudflareJwtToken.Operations {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "publish": .publish
            case "subscribe": .subscribe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .publish: "publish"
        case .subscribe: "subscribe"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MoqCloudflareJwtToken {
    public enum Operations: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case publish
        case subscribe
        case other(String)
    }
}

extension Cloudflare.MoqCloudflareJwtToken: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "created": created as Any,
                "expires": expires as Any,
                "jti": jti as Any,
                "operations": operations as Any,
                "label": label as Any,
                "secret": secret.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneInstructions: Hashable, Sendable, JSON.Coded {
        public var markdown: String

        public init(markdown: String) {
            self.markdown = markdown
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneAuthMethodSummary: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var id: String

        public init(displayName: String, id: String) {
            self.displayName = displayName
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnePermission: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var scope: String
        public var severity: Cloudflare.OnePermission.Severity

        public init(displayName: String, scope: String, severity: Cloudflare.OnePermission.Severity) {
            self.displayName = displayName
            self.scope = scope
            self.severity = severity
        }
    }
}

extension Cloudflare.OnePermission.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "critical": .critical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .critical: "critical"
        case .other(let value): value
        }
    }
}

extension Cloudflare.OnePermission {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case critical
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneUseCaseSummary: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var id: String

        public init(displayName: String, id: String) {
            self.displayName = displayName
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneAuthMethod: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var id: String
        public var isDefault: Bool
        public var supportedEnvironments: [String]

        public init(displayName: String, id: String, isDefault: Bool, supportedEnvironments: [String]) {
            self.displayName = displayName
            self.id = id
            self.isDefault = isDefault
            self.supportedEnvironments = supportedEnvironments
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct OneOAuthUser: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var assetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var assetType: String?
        public var email: String?
        public var name: String?

        public init(id: String, assetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, assetType: String? = nil, email: String? = nil, name: String? = nil) {
            self.id = id
            self.assetId = assetId
            self.assetType = assetType
            self.email = email
            self.name = name
        }
    }
}
