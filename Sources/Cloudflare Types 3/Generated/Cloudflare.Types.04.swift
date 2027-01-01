public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_791
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_791
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicUpdateBgpSettingsRedistributeSources: Hashable, Sendable, JSON.Coded {
        @Named("static:wan")
        public var staticWan: Bool?

        public init(staticWan: Bool? = nil) {
            self.staticWan = staticWan
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicCf1SiteRampBody: Hashable, Sendable, JSON.Coded {
        public var sourceRampId: String
        public var type: Cloudflare.MagicCf1SiteRampBody.TypeValue

        public init(sourceRampId: String, type: Cloudflare.MagicCf1SiteRampBody.TypeValue) {
            self.sourceRampId = sourceRampId
            self.type = type
        }
    }
}

extension Cloudflare.MagicCf1SiteRampBody.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gre": .gre
            case "gre_interconnect": .greInterconnect
            case "mpls_interconnect": .mplsInterconnect
            case "mconn": .mconn
            case "ipsec": .ipsec
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gre: "gre"
        case .greInterconnect: "gre_interconnect"
        case .mplsInterconnect: "mpls_interconnect"
        case .mconn: "mconn"
        case .ipsec: "ipsec"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicCf1SiteRampBody {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gre
        case greInterconnect
        case mplsInterconnect
        case mconn
        case ipsec
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicCf1SiteLocation: Hashable, Sendable, JSON.Coded {
        public var lat: Double?
        public var long: Double?
        public var name: String?

        public init(lat: Double? = nil, long: Double? = nil, name: String? = nil) {
            self.lat = lat
            self.long = long
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicInterconnectBgpConfig: Hashable, Sendable, JSON.Coded {
        public var asNo: Int32?
        public var cloudflareEndpoint: Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>?
        public var customerAsn: Int32?
        public var customerEndpoint: Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>?
        public var exportFilterId: String?
        public var extraPrefixes: [String]?
        public var importFilterId: String?
        public var md5Key: String?

        public init(
            asNo: Int32? = nil,
            cloudflareEndpoint: Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>? = nil,
            customerAsn: Int32? = nil,
            customerEndpoint: Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>? = nil,
            exportFilterId: String? = nil,
            extraPrefixes: [String]? = nil,
            importFilterId: String? = nil,
            md5Key: String? = nil
        ) {
            self.asNo = asNo
            self.cloudflareEndpoint = cloudflareEndpoint
            self.customerAsn = customerAsn
            self.customerEndpoint = customerEndpoint
            self.exportFilterId = exportFilterId
            self.extraPrefixes = extraPrefixes
            self.importFilterId = importFilterId
            self.md5Key = md5Key
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnCustomerDeviceOptions: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var provisionLicense: Bool?
        public var serialNumber: String?

        public init(id: String? = nil, provisionLicense: Bool? = nil, serialNumber: String? = nil) {
            self.id = id
            self.provisionLicense = provisionLicense
            self.serialNumber = serialNumber
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicBgpConfig: Hashable, Sendable, JSON.Coded {
        public var customerAsn: Int32
        public var exportFilterId: String?
        public var extraPrefixes: [String]?
        public var importFilterId: String?
        public var md5Key: String?

        public init(customerAsn: Int32, exportFilterId: String? = nil, extraPrefixes: [String]? = nil, importFilterId: String? = nil, md5Key: String? = nil) {
            self.customerAsn = customerAsn
            self.exportFilterId = exportFilterId
            self.extraPrefixes = extraPrefixes
            self.importFilterId = importFilterId
            self.md5Key = md5Key
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicIpsecTunnelPskEntry: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var psk: String

        public init(id: String, psk: String) {
            self.id = id
            self.psk = psk
        }
    }
}

extension Cloudflare.MagicIpsecTunnelPskEntry: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "id": id as Any,
                "psk": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicCustomRemoteIdentities: Hashable, Sendable, JSON.Coded {
        public var fqdnId: String?

        public init(fqdnId: String? = nil) {
            self.fqdnId = fqdnId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicRedundancyMemberRequest: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Cloudflare.MagicRedundancyMemberRequest.TypeValue

        public init(id: String, type: Cloudflare.MagicRedundancyMemberRequest.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Cloudflare.MagicRedundancyMemberRequest.TypeValue {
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

extension Cloudflare.MagicRedundancyMemberRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gre
        case ipsec
        case cni
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicScope: Hashable, Sendable, JSON.Coded {
        public var coloNames: [String]?
        public var coloRegions: [String]?

        public init(coloNames: [String]? = nil, coloRegions: [String]? = nil) {
            self.coloNames = coloNames
            self.coloRegions = coloRegions
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicRouteDeleteId: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicNat: Hashable, Sendable, JSON.Coded {
        public var staticPrefix: String?

        public init(staticPrefix: String? = nil) {
            self.staticPrefix = staticPrefix
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicRemoteSubnet: Hashable, Sendable, JSON.Coded {
        public var localAliasPrefix: String
        public var remotePrefix: String

        public init(localAliasPrefix: String, remotePrefix: String) {
            self.localAliasPrefix = localAliasPrefix
            self.remotePrefix = remotePrefix
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicWanStaticAddressingCreateRequest: Hashable, Sendable, JSON.Coded {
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
    public struct MagicWanStaticAddressingUpdate: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var gatewayAddress: String?
        public var secondaryAddress: String?
        public var secondaryGatewayAddress: String?

        public init(address: String? = nil, gatewayAddress: String? = nil, secondaryAddress: String? = nil, secondaryGatewayAddress: String? = nil) {
            self.address = address
            self.gatewayAddress = gatewayAddress
            self.secondaryAddress = secondaryAddress
            self.secondaryGatewayAddress = secondaryGatewayAddress
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicSiteLocation: Hashable, Sendable, JSON.Coded {
        public var lat: String?
        public var lon: String?

        public init(lat: String? = nil, lon: String? = nil) {
            self.lat = lat
            self.lon = lon
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryTelemetryWindow: Hashable, Sendable, JSON.Coded {
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.end = end
            self.start = start
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicVisibilityMnmMnmConfigWarpDevice: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var routerIp: String

        public init(id: String, name: String, routerIp: String) {
            self.id = id
            self.name = name
            self.routerIp = routerIp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicVisibilityMnmMnmRuleCreate: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var prefixes: [String]
        public var type: Cloudflare.MagicVisibilityMnmMnmRuleCreate.TypeValue
        public var automaticAdvertisement: Bool?
        public var bandwidthThreshold: Double?
        public var duration: Cloudflare.MagicVisibilityMnmMnmRuleCreate.Duration?
        public var packetThreshold: Double?
        public var prefixMatch: Cloudflare.MagicVisibilityMnmMnmRuleCreate.PrefixMatch?
        public var zscoreSensitivity: Cloudflare.MagicVisibilityMnmMnmRuleCreate.ZscoreSensitivity?
        public var zscoreTarget: Cloudflare.MagicVisibilityMnmMnmRuleCreate.ZscoreTarget?

        public init(
            name: String,
            prefixes: [String],
            type: Cloudflare.MagicVisibilityMnmMnmRuleCreate.TypeValue,
            automaticAdvertisement: Bool? = nil,
            bandwidthThreshold: Double? = nil,
            duration: Cloudflare.MagicVisibilityMnmMnmRuleCreate.Duration? = nil,
            packetThreshold: Double? = nil,
            prefixMatch: Cloudflare.MagicVisibilityMnmMnmRuleCreate.PrefixMatch? = nil,
            zscoreSensitivity: Cloudflare.MagicVisibilityMnmMnmRuleCreate.ZscoreSensitivity? = nil,
            zscoreTarget: Cloudflare.MagicVisibilityMnmMnmRuleCreate.ZscoreTarget? = nil
        ) {
            self.name = name
            self.prefixes = prefixes
            self.type = type
            self.automaticAdvertisement = automaticAdvertisement
            self.bandwidthThreshold = bandwidthThreshold
            self.duration = duration
            self.packetThreshold = packetThreshold
            self.prefixMatch = prefixMatch
            self.zscoreSensitivity = zscoreSensitivity
            self.zscoreTarget = zscoreTarget
        }
    }
}

extension Cloudflare.MagicVisibilityMnmMnmRuleCreate.Duration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1m": ._1M
            case "5m": ._5M
            case "10m": ._10M
            case "15m": ._15M
            case "20m": ._20M
            case "30m": ._30M
            case "45m": ._45M
            case "60m": ._60M
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1M: "1m"
        case ._5M: "5m"
        case ._10M: "10m"
        case ._15M: "15m"
        case ._20M: "20m"
        case ._30M: "30m"
        case ._45M: "45m"
        case ._60M: "60m"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicVisibilityMnmMnmRuleCreate.PrefixMatch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exact": .exact
            case "subnet": .subnet
            case "supernet": .supernet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exact: "exact"
        case .subnet: "subnet"
        case .supernet: "supernet"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicVisibilityMnmMnmRuleCreate.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "threshold": .threshold
            case "zscore": .zscore
            case "advanced_ddos": .advancedDdos
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .threshold: "threshold"
        case .zscore: "zscore"
        case .advancedDdos: "advanced_ddos"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicVisibilityMnmMnmRuleCreate.ZscoreSensitivity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicVisibilityMnmMnmRuleCreate.ZscoreTarget {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bits": .bits
            case "packets": .packets
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bits: "bits"
        case .packets: "packets"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicVisibilityMnmMnmRuleCreate {
    public enum Duration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1M
        case _5M
        case _10M
        case _15M
        case _20M
        case _30M
        case _45M
        case _60M
        case other(String)
    }
}

extension Cloudflare.MagicVisibilityMnmMnmRuleCreate {
    public enum PrefixMatch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case subnet
        case supernet
        case other(String)
    }
}

extension Cloudflare.MagicVisibilityMnmMnmRuleCreate {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case threshold
        case zscore
        case advancedDdos
        case other(String)
    }
}

extension Cloudflare.MagicVisibilityMnmMnmRuleCreate {
    public enum ZscoreSensitivity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension Cloudflare.MagicVisibilityMnmMnmRuleCreate {
    public enum ZscoreTarget: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bits
        case packets
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoqRelayListItem: Hashable, Sendable, JSON.Coded {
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
    public struct MoqResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var total: Int64?

        public init(count: Int64? = nil, total: Int64? = nil) {
            self.count = count
            self.total = total
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages4: Hashable, Sendable, JSON.Coded {
        public let message: Cloudflare.Messages4.Message

        public init() {
            self.message = .successfulRequest
        }

        private init(message: Cloudflare.Messages4.Message) {
            self.message = message
        }
    }
}

extension Cloudflare.Messages4.Message {
    public var description: String { rawValue }
}

extension Cloudflare.Messages4 {
    public enum Message: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case successfulRequest = "Successful request"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneGitLabIntegrationConfigurationRequest: Hashable, Sendable, JSON.Coded {
        public var groupIds: [String]?
        public var projectIds: [String]?

        public init(groupIds: [String]? = nil, projectIds: [String]? = nil) {
            self.groupIds = groupIds
            self.projectIds = projectIds
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsV4Message: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PagesDeploymentLog: Hashable, Sendable, JSON.Coded {
        public var data: [Cloudflare.PagesDeploymentLog.Data]
        public var includesContainerLogs: Bool
        public var total: Int64

        public init(data: [Cloudflare.PagesDeploymentLog.Data], includesContainerLogs: Bool, total: Int64) {
            self.data = data
            self.includesContainerLogs = includesContainerLogs
            self.total = total
        }
    }
}

extension Cloudflare.PagesDeploymentLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var line: String
        public var ts: String

        public init(line: String, ts: String) {
            self.line = line
            self.ts = ts
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PagesTail: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var url: String?

        public init(id: String, url: String? = nil) {
            self.id = id
            self.url = url
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PagesDomain: Hashable, Sendable, JSON.Coded {
        public var certificateAuthority: Cloudflare.PagesDomain.CertificateAuthority
        public var createdOn: String
        public var domainId: String
        public var id: String
        public var name: String
        public var status: Cloudflare.PagesDomain.Status
        public var validationData: Cloudflare.PagesDomain.ValidationData
        public var verificationData: Cloudflare.PagesDomain.VerificationData
        public var zoneTag: String

        public init(
            certificateAuthority: Cloudflare.PagesDomain.CertificateAuthority,
            createdOn: String,
            domainId: String,
            id: String,
            name: String,
            status: Cloudflare.PagesDomain.Status,
            validationData: Cloudflare.PagesDomain.ValidationData,
            verificationData: Cloudflare.PagesDomain.VerificationData,
            zoneTag: String
        ) {
            self.certificateAuthority = certificateAuthority
            self.createdOn = createdOn
            self.domainId = domainId
            self.id = id
            self.name = name
            self.status = status
            self.validationData = validationData
            self.verificationData = verificationData
            self.zoneTag = zoneTag
        }
    }
}

extension Cloudflare.PagesDomain.CertificateAuthority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "google": .google
            case "lets_encrypt": .letsEncrypt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .google: "google"
        case .letsEncrypt: "lets_encrypt"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PagesDomain.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initializing": .initializing
            case "pending": .pending
            case "active": .active
            case "deactivated": .deactivated
            case "blocked": .blocked
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initializing: "initializing"
        case .pending: "pending"
        case .active: "active"
        case .deactivated: "deactivated"
        case .blocked: "blocked"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PagesDomain.ValidationData.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "txt": .txt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .txt: "txt"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PagesDomain.ValidationData.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initializing": .initializing
            case "pending": .pending
            case "active": .active
            case "deactivated": .deactivated
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initializing: "initializing"
        case .pending: "pending"
        case .active: "active"
        case .deactivated: "deactivated"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PagesDomain.ValidationData {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case txt
        case other(String)
    }
}

extension Cloudflare.PagesDomain.ValidationData {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initializing
        case pending
        case active
        case deactivated
        case error
        case other(String)
    }
}

extension Cloudflare.PagesDomain.VerificationData.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "active": .active
            case "deactivated": .deactivated
            case "blocked": .blocked
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .active: "active"
        case .deactivated: "deactivated"
        case .blocked: "blocked"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PagesDomain.VerificationData {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case active
        case deactivated
        case blocked
        case error
        case other(String)
    }
}

extension Cloudflare.PagesDomain {
    public enum CertificateAuthority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case google
        case letsEncrypt
        case other(String)
    }
}

extension Cloudflare.PagesDomain {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initializing
        case pending
        case active
        case deactivated
        case blocked
        case error
        case other(String)
    }
}

extension Cloudflare.PagesDomain {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidationData: Hashable, Sendable, JSON.Coded {
        public var method: Cloudflare.PagesDomain.ValidationData.Method
        public var status: Cloudflare.PagesDomain.ValidationData.Status
        public var errorMessage: String?
        public var txtName: String?
        public var txtValue: String?

        public init(
            method: Cloudflare.PagesDomain.ValidationData.Method,
            status: Cloudflare.PagesDomain.ValidationData.Status,
            errorMessage: String? = nil,
            txtName: String? = nil,
            txtValue: String? = nil
        ) {
            self.method = method
            self.status = status
            self.errorMessage = errorMessage
            self.txtName = txtName
            self.txtValue = txtValue
        }
    }
}

extension Cloudflare.PagesDomain {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerificationData: Hashable, Sendable, JSON.Coded {
        public var status: Cloudflare.PagesDomain.VerificationData.Status
        public var errorMessage: String?

        public init(status: Cloudflare.PagesDomain.VerificationData.Status, errorMessage: String? = nil) {
            self.status = status
            self.errorMessage = errorMessage
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PagesPagesUploadTokenResponse: Hashable, Sendable, JSON.Coded {
        public var jwt: String

        public init(jwt: String) {
            self.jwt = jwt
        }
    }
}

extension Cloudflare.PagesPagesUploadTokenResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "jwt": "hidden"
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlDaricZoneCanBeEnabledUpdate: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var canBeEnabled: Bool?

        public init(id: String, canBeEnabled: Bool? = nil) {
            self.id = id
            self.canBeEnabled = canBeEnabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUAgreementRequest: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var labels: [String]?
        public var priceUsdMicrocents: Int64?
        public var suggestedUnit: String?

        public init(description: String? = nil, labels: [String]? = nil, priceUsdMicrocents: Int64? = nil, suggestedUnit: String? = nil) {
            self.description = description
            self.labels = labels
            self.priceUsdMicrocents = priceUsdMicrocents
            self.suggestedUnit = suggestedUnit
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlPPUPublisherSuggestedPrice: Hashable, Sendable, JSON.Coded {
        public var contentType: String
        public var priceUsdMicrocents: Int64
        public var unit: String
        public var description: String?

        public init(contentType: String, priceUsdMicrocents: Int64, unit: String, description: String? = nil) {
            self.contentType = contentType
            self.priceUsdMicrocents = priceUsdMicrocents
            self.unit = unit
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PathValue: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var filename: String?
        public var filepath: String?
        public var prefix: String?

        public init(bucket: String, filename: String? = nil, filepath: String? = nil, prefix: String? = nil) {
            self.bucket = bucket
            self.filename = filename
            self.filepath = filepath
            self.prefix = prefix
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsProfile: Hashable, Sendable, JSON.Coded {
        public var businessAddress: String
        public var businessEmail: String
        public var businessName: String
        public var businessPhone: String
        public var externalMetadata: String

        public init(businessAddress: String, businessEmail: String, businessName: String, businessPhone: String, externalMetadata: String) {
            self.businessAddress = businessAddress
            self.businessEmail = businessEmail
            self.businessName = businessName
            self.businessPhone = businessPhone
            self.externalMetadata = externalMetadata
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MqQueueMessage: Hashable, Sendable, JSON.Coded {
        public var delaySeconds: Int64?
        public var body: Cloudflare.MqQueueMessage.Body?
        public var contentType: Cloudflare.MqQueueMessage.ContentType?

        public init(delaySeconds: Int64? = nil, body: Cloudflare.MqQueueMessage.Body? = nil, contentType: Cloudflare.MqQueueMessage.ContentType? = nil) {
            self.delaySeconds = delaySeconds
            self.body = body
            self.contentType = contentType
        }
    }
}

extension Cloudflare.MqQueueMessage.Body {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.MqQueueMessage.ContentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "json": .json
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .json: "json"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MqQueueMessage {
    public enum Body: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension Cloudflare.MqQueueMessage {
    public enum ContentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case json
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MqQueueMetrics: Hashable, Sendable, JSON.Coded {
        public var backlogBytes: Double
        public var backlogCount: Double
        public var oldestMessageTimestampMs: Double

        public init(backlogBytes: Double, backlogCount: Double, oldestMessageTimestampMs: Double) {
            self.backlogBytes = backlogBytes
            self.backlogCount = backlogCount
            self.oldestMessageTimestampMs = oldestMessageTimestampMs
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2CorsRule: Hashable, Sendable, JSON.Coded {
        public var allowed: Cloudflare.R2CorsRule.Allowed
        @Named("exposeHeaders")
        public var exposeHeaders: [String]?
        public var id: String?
        @Named("maxAgeSeconds")
        public var maxAgeSeconds: Int64?

        public init(allowed: Cloudflare.R2CorsRule.Allowed, exposeHeaders: [String]? = nil, id: String? = nil, maxAgeSeconds: Int64? = nil) {
            self.allowed = allowed
            self.exposeHeaders = exposeHeaders
            self.id = id
            self.maxAgeSeconds = maxAgeSeconds
        }
    }
}

extension Cloudflare.R2CorsRule.Allowed.Methods {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "PUT": .put
            case "POST": .post
            case "DELETE": .delete
            case "HEAD": .head
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .put: "PUT"
        case .post: "POST"
        case .delete: "DELETE"
        case .head: "HEAD"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2CorsRule.Allowed {
    public enum Methods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case put
        case post
        case delete
        case head
        case other(String)
    }
}

extension Cloudflare.R2CorsRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Allowed: Hashable, Sendable, JSON.Coded {
        public var methods: [Cloudflare.R2CorsRule.Allowed.Methods]
        public var origins: [String]
        public var headers: [String]?

        public init(methods: [Cloudflare.R2CorsRule.Allowed.Methods], origins: [String], headers: [String]? = nil) {
            self.methods = methods
            self.origins = origins
            self.headers = headers
        }
    }
}
