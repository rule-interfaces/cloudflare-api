public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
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
    public struct DigitalExperienceMonitoringDevice: Hashable, Sendable, JSON.Coded {
        public var colo: String
        @Named("deviceId")
        public var deviceId: String
        public var mode: String
        public var platform: String
        public var status: String
        public var timestamp: String
        public var version: String
        @Named("alwaysOn")
        public var alwaysOn: Bool?
        @Named("batteryCharging")
        public var batteryCharging: Bool?
        @Named("batteryCycles")
        public var batteryCycles: Int64?
        @Named("batteryPct")
        public var batteryPct: Double?
        @Named("connectionType")
        public var connectionType: String?
        @Named("cpuPct")
        public var cpuPct: Double?
        @Named("cpuPctByApp")
        public var cpuPctByApp: [Cloudflare.DigitalExperienceMonitoringCpuPctByApp]?
        @Named("deviceIpv4")
        public var deviceIpv4: Cloudflare.DigitalExperienceMonitoringDevice.DeviceIpv4?
        @Named("deviceIpv6")
        public var deviceIpv6: Cloudflare.DigitalExperienceMonitoringDevice.DeviceIpv6?
        @Named("deviceName")
        public var deviceName: String?
        @Named("deviceRegistration")
        public var deviceRegistration: String?
        @Named("diskReadBps")
        public var diskReadBps: Int64?
        @Named("diskUsagePct")
        public var diskUsagePct: Double?
        @Named("diskWriteBps")
        public var diskWriteBps: Int64?
        @Named("dohSubdomain")
        public var dohSubdomain: String?
        @Named("estimatedLossPct")
        public var estimatedLossPct: Double?
        @Named("firewallEnabled")
        public var firewallEnabled: Bool?
        @Named("gatewayIpv4")
        public var gatewayIpv4: Cloudflare.DigitalExperienceMonitoringDevice.GatewayIpv4?
        @Named("gatewayIpv6")
        public var gatewayIpv6: Cloudflare.DigitalExperienceMonitoringDevice.GatewayIpv6?
        @Named("handshakeLatencyMs")
        public var handshakeLatencyMs: Double?
        @Named("ispIpv4")
        public var ispIpv4: Cloudflare.DigitalExperienceMonitoringDevice.IspIpv4?
        @Named("ispIpv6")
        public var ispIpv6: Cloudflare.DigitalExperienceMonitoringDevice.IspIpv6?
        public var metal: String?
        @Named("networkRcvdBps")
        public var networkRcvdBps: Int64?
        @Named("networkSentBps")
        public var networkSentBps: Int64?
        @Named("networkSsid")
        public var networkSsid: String?
        @Named("personEmail")
        public var personEmail: String?
        @Named("ramAvailableKb")
        public var ramAvailableKb: Int64?
        @Named("ramUsedPct")
        public var ramUsedPct: Double?
        @Named("ramUsedPctByApp")
        public var ramUsedPctByApp: [Cloudflare.DigitalExperienceMonitoringRamUsedPctByApp]?
        @Named("registrationId")
        public var registrationId: String?
        public var rtt: Cloudflare.DigitalExperienceMonitoringDevice.Rtt?
        @Named("switchLocked")
        public var switchLocked: Bool?
        @Named("tunnelStats")
        public var tunnelStats: Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats?
        @Named("tunnelType")
        public var tunnelType: String?
        @Named("wifiStrengthDbm")
        public var wifiStrengthDbm: Int64?

        @inline(never)
        public init(
            colo: String,
            deviceId: String,
            mode: String,
            platform: String,
            status: String,
            timestamp: String,
            version: String,
            alwaysOn: Bool? = nil,
            batteryCharging: Bool? = nil,
            batteryCycles: Int64? = nil,
            batteryPct: Double? = nil,
            connectionType: String? = nil,
            cpuPct: Double? = nil,
            cpuPctByApp: [Cloudflare.DigitalExperienceMonitoringCpuPctByApp]? = nil,
            deviceIpv4: Cloudflare.DigitalExperienceMonitoringDevice.DeviceIpv4? = nil,
            deviceIpv6: Cloudflare.DigitalExperienceMonitoringDevice.DeviceIpv6? = nil,
            deviceName: String? = nil,
            deviceRegistration: String? = nil,
            diskReadBps: Int64? = nil,
            diskUsagePct: Double? = nil,
            diskWriteBps: Int64? = nil,
            dohSubdomain: String? = nil,
            estimatedLossPct: Double? = nil,
            firewallEnabled: Bool? = nil,
            gatewayIpv4: Cloudflare.DigitalExperienceMonitoringDevice.GatewayIpv4? = nil,
            gatewayIpv6: Cloudflare.DigitalExperienceMonitoringDevice.GatewayIpv6? = nil,
            handshakeLatencyMs: Double? = nil,
            ispIpv4: Cloudflare.DigitalExperienceMonitoringDevice.IspIpv4? = nil,
            ispIpv6: Cloudflare.DigitalExperienceMonitoringDevice.IspIpv6? = nil,
            metal: String? = nil,
            networkRcvdBps: Int64? = nil,
            networkSentBps: Int64? = nil,
            networkSsid: String? = nil,
            personEmail: String? = nil,
            ramAvailableKb: Int64? = nil,
            ramUsedPct: Double? = nil,
            ramUsedPctByApp: [Cloudflare.DigitalExperienceMonitoringRamUsedPctByApp]? = nil,
            registrationId: String? = nil,
            rtt: Cloudflare.DigitalExperienceMonitoringDevice.Rtt? = nil,
            switchLocked: Bool? = nil,
            tunnelStats: Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats? = nil,
            tunnelType: String? = nil,
            wifiStrengthDbm: Int64? = nil
        ) {
            self.colo = colo
            self.deviceId = deviceId
            self.mode = mode
            self.platform = platform
            self.status = status
            self.timestamp = timestamp
            self.version = version
            self.alwaysOn = alwaysOn
            self.batteryCharging = batteryCharging
            self.batteryCycles = batteryCycles
            self.batteryPct = batteryPct
            self.connectionType = connectionType
            self.cpuPct = cpuPct
            self.cpuPctByApp = cpuPctByApp
            self.deviceIpv4 = deviceIpv4
            self.deviceIpv6 = deviceIpv6
            self.deviceName = deviceName
            self.deviceRegistration = deviceRegistration
            self.diskReadBps = diskReadBps
            self.diskUsagePct = diskUsagePct
            self.diskWriteBps = diskWriteBps
            self.dohSubdomain = dohSubdomain
            self.estimatedLossPct = estimatedLossPct
            self.firewallEnabled = firewallEnabled
            self.gatewayIpv4 = gatewayIpv4
            self.gatewayIpv6 = gatewayIpv6
            self.handshakeLatencyMs = handshakeLatencyMs
            self.ispIpv4 = ispIpv4
            self.ispIpv6 = ispIpv6
            self.metal = metal
            self.networkRcvdBps = networkRcvdBps
            self.networkSentBps = networkSentBps
            self.networkSsid = networkSsid
            self.personEmail = personEmail
            self.ramAvailableKb = ramAvailableKb
            self.ramUsedPct = ramUsedPct
            self.ramUsedPctByApp = ramUsedPctByApp
            self.registrationId = registrationId
            self.rtt = rtt
            self.switchLocked = switchLocked
            self.tunnelStats = tunnelStats
            self.tunnelType = tunnelType
            self.wifiStrengthDbm = wifiStrengthDbm
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDevice.DeviceIpv4 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var countryIso: String?
        public var stateIso: String?
        public var zip: String?

        public init(city: String? = nil, countryIso: String? = nil, stateIso: String? = nil, zip: String? = nil) {
            self.city = city
            self.countryIso = countryIso
            self.stateIso = stateIso
            self.zip = zip
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDevice.DeviceIpv6 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var countryIso: String?
        public var stateIso: String?
        public var zip: String?

        public init(city: String? = nil, countryIso: String? = nil, stateIso: String? = nil, zip: String? = nil) {
            self.city = city
            self.countryIso = countryIso
            self.stateIso = stateIso
            self.zip = zip
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDevice.GatewayIpv4 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var countryIso: String?
        public var stateIso: String?
        public var zip: String?

        public init(city: String? = nil, countryIso: String? = nil, stateIso: String? = nil, zip: String? = nil) {
            self.city = city
            self.countryIso = countryIso
            self.stateIso = stateIso
            self.zip = zip
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDevice.GatewayIpv6 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var countryIso: String?
        public var stateIso: String?
        public var zip: String?

        public init(city: String? = nil, countryIso: String? = nil, stateIso: String? = nil, zip: String? = nil) {
            self.city = city
            self.countryIso = countryIso
            self.stateIso = stateIso
            self.zip = zip
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDevice.IspIpv4 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var countryIso: String?
        public var stateIso: String?
        public var zip: String?

        public init(city: String? = nil, countryIso: String? = nil, stateIso: String? = nil, zip: String? = nil) {
            self.city = city
            self.countryIso = countryIso
            self.stateIso = stateIso
            self.zip = zip
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDevice.IspIpv6 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var countryIso: String?
        public var stateIso: String?
        public var zip: String?

        public init(city: String? = nil, countryIso: String? = nil, stateIso: String? = nil, zip: String? = nil) {
            self.city = city
            self.countryIso = countryIso
            self.stateIso = stateIso
            self.zip = zip
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDevice.Rtt {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MinRttUs: Hashable, Sendable, JSON.Coded {
        public var downstream: Int64?
        public var upstream: Int64?

        public init(downstream: Int64? = nil, upstream: Int64? = nil) {
            self.downstream = downstream
            self.upstream = upstream
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDevice.Rtt {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RttUs: Hashable, Sendable, JSON.Coded {
        public var downstream: Int64?
        public var upstream: Int64?

        public init(downstream: Int64? = nil, upstream: Int64? = nil) {
            self.downstream = downstream
            self.upstream = upstream
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDevice.Rtt {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RttVarUs: Hashable, Sendable, JSON.Coded {
        public var downstream: Int64?
        public var upstream: Int64?

        public init(downstream: Int64? = nil, upstream: Int64? = nil) {
            self.downstream = downstream
            self.upstream = upstream
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BytesLost: Hashable, Sendable, JSON.Coded {
        public var downstream: Int64?
        public var upstream: Int64?

        public init(downstream: Int64? = nil, upstream: Int64? = nil) {
            self.downstream = downstream
            self.upstream = upstream
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BytesReceived: Hashable, Sendable, JSON.Coded {
        public var downstream: Int64?
        public var upstream: Int64?

        public init(downstream: Int64? = nil, upstream: Int64? = nil) {
            self.downstream = downstream
            self.upstream = upstream
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BytesRetransmitted: Hashable, Sendable, JSON.Coded {
        public var downstream: Int64?
        public var upstream: Int64?

        public init(downstream: Int64? = nil, upstream: Int64? = nil) {
            self.downstream = downstream
            self.upstream = upstream
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BytesSent: Hashable, Sendable, JSON.Coded {
        public var downstream: Int64?
        public var upstream: Int64?

        public init(downstream: Int64? = nil, upstream: Int64? = nil) {
            self.downstream = downstream
            self.upstream = upstream
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PacketsLost: Hashable, Sendable, JSON.Coded {
        public var downstream: Int64?
        public var upstream: Int64?

        public init(downstream: Int64? = nil, upstream: Int64? = nil) {
            self.downstream = downstream
            self.upstream = upstream
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PacketsReceived: Hashable, Sendable, JSON.Coded {
        public var downstream: Int64?
        public var upstream: Int64?

        public init(downstream: Int64? = nil, upstream: Int64? = nil) {
            self.downstream = downstream
            self.upstream = upstream
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PacketsRetransmitted: Hashable, Sendable, JSON.Coded {
        public var downstream: Int64?
        public var upstream: Int64?

        public init(downstream: Int64? = nil, upstream: Int64? = nil) {
            self.downstream = downstream
            self.upstream = upstream
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PacketsSent: Hashable, Sendable, JSON.Coded {
        public var downstream: Int64?
        public var upstream: Int64?

        public init(downstream: Int64? = nil, upstream: Int64? = nil) {
            self.downstream = downstream
            self.upstream = upstream
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDevice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceIpv4: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var asn: Int64?
        public var aso: String?
        public var location: Cloudflare.DigitalExperienceMonitoringDevice.DeviceIpv4.Location?
        public var name: String?
        public var netmask: String?
        public var version: Int64?

        public init(
            address: String? = nil,
            asn: Int64? = nil,
            aso: String? = nil,
            location: Cloudflare.DigitalExperienceMonitoringDevice.DeviceIpv4.Location? = nil,
            name: String? = nil,
            netmask: String? = nil,
            version: Int64? = nil
        ) {
            self.address = address
            self.asn = asn
            self.aso = aso
            self.location = location
            self.name = name
            self.netmask = netmask
            self.version = version
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDevice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceIpv6: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var asn: Int64?
        public var aso: String?
        public var location: Cloudflare.DigitalExperienceMonitoringDevice.DeviceIpv6.Location?
        public var name: String?
        public var netmask: String?
        public var version: Int64?

        public init(
            address: String? = nil,
            asn: Int64? = nil,
            aso: String? = nil,
            location: Cloudflare.DigitalExperienceMonitoringDevice.DeviceIpv6.Location? = nil,
            name: String? = nil,
            netmask: String? = nil,
            version: Int64? = nil
        ) {
            self.address = address
            self.asn = asn
            self.aso = aso
            self.location = location
            self.name = name
            self.netmask = netmask
            self.version = version
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDevice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GatewayIpv4: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var asn: Int64?
        public var aso: String?
        public var location: Cloudflare.DigitalExperienceMonitoringDevice.GatewayIpv4.Location?
        public var name: String?
        public var netmask: String?
        public var version: Int64?

        public init(
            address: String? = nil,
            asn: Int64? = nil,
            aso: String? = nil,
            location: Cloudflare.DigitalExperienceMonitoringDevice.GatewayIpv4.Location? = nil,
            name: String? = nil,
            netmask: String? = nil,
            version: Int64? = nil
        ) {
            self.address = address
            self.asn = asn
            self.aso = aso
            self.location = location
            self.name = name
            self.netmask = netmask
            self.version = version
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDevice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GatewayIpv6: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var asn: Int64?
        public var aso: String?
        public var location: Cloudflare.DigitalExperienceMonitoringDevice.GatewayIpv6.Location?
        public var name: String?
        public var netmask: String?
        public var version: Int64?

        public init(
            address: String? = nil,
            asn: Int64? = nil,
            aso: String? = nil,
            location: Cloudflare.DigitalExperienceMonitoringDevice.GatewayIpv6.Location? = nil,
            name: String? = nil,
            netmask: String? = nil,
            version: Int64? = nil
        ) {
            self.address = address
            self.asn = asn
            self.aso = aso
            self.location = location
            self.name = name
            self.netmask = netmask
            self.version = version
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDevice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IspIpv4: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var asn: Int64?
        public var aso: String?
        public var location: Cloudflare.DigitalExperienceMonitoringDevice.IspIpv4.Location?
        public var name: String?
        public var netmask: String?
        public var version: Int64?

        public init(
            address: String? = nil,
            asn: Int64? = nil,
            aso: String? = nil,
            location: Cloudflare.DigitalExperienceMonitoringDevice.IspIpv4.Location? = nil,
            name: String? = nil,
            netmask: String? = nil,
            version: Int64? = nil
        ) {
            self.address = address
            self.asn = asn
            self.aso = aso
            self.location = location
            self.name = name
            self.netmask = netmask
            self.version = version
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDevice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IspIpv6: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var asn: Int64?
        public var aso: String?
        public var location: Cloudflare.DigitalExperienceMonitoringDevice.IspIpv6.Location?
        public var name: String?
        public var netmask: String?
        public var version: Int64?

        public init(
            address: String? = nil,
            asn: Int64? = nil,
            aso: String? = nil,
            location: Cloudflare.DigitalExperienceMonitoringDevice.IspIpv6.Location? = nil,
            name: String? = nil,
            netmask: String? = nil,
            version: Int64? = nil
        ) {
            self.address = address
            self.asn = asn
            self.aso = aso
            self.location = location
            self.name = name
            self.netmask = netmask
            self.version = version
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDevice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rtt: Hashable, Sendable, JSON.Coded {
        @Named("minRttUs")
        public var minRttUs: Cloudflare.DigitalExperienceMonitoringDevice.Rtt.MinRttUs?
        @Named("rttUs")
        public var rttUs: Cloudflare.DigitalExperienceMonitoringDevice.Rtt.RttUs?
        @Named("rttVarUs")
        public var rttVarUs: Cloudflare.DigitalExperienceMonitoringDevice.Rtt.RttVarUs?

        public init(
            minRttUs: Cloudflare.DigitalExperienceMonitoringDevice.Rtt.MinRttUs? = nil,
            rttUs: Cloudflare.DigitalExperienceMonitoringDevice.Rtt.RttUs? = nil,
            rttVarUs: Cloudflare.DigitalExperienceMonitoringDevice.Rtt.RttVarUs? = nil
        ) {
            self.minRttUs = minRttUs
            self.rttUs = rttUs
            self.rttVarUs = rttVarUs
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringDevice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelStats: Hashable, Sendable, JSON.Coded {
        @Named("bytesLost")
        public var bytesLost: Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats.BytesLost?
        @Named("bytesReceived")
        public var bytesReceived: Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats.BytesReceived?
        @Named("bytesRetransmitted")
        public var bytesRetransmitted: Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats.BytesRetransmitted?
        @Named("bytesSent")
        public var bytesSent: Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats.BytesSent?
        @Named("packetsLost")
        public var packetsLost: Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats.PacketsLost?
        @Named("packetsReceived")
        public var packetsReceived: Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats.PacketsReceived?
        @Named("packetsRetransmitted")
        public var packetsRetransmitted: Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats.PacketsRetransmitted?
        @Named("packetsSent")
        public var packetsSent: Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats.PacketsSent?
        @Named("statsWindowMs")
        public var statsWindowMs: Int64?

        public init(
            bytesLost: Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats.BytesLost? = nil,
            bytesReceived: Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats.BytesReceived? = nil,
            bytesRetransmitted: Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats.BytesRetransmitted? = nil,
            bytesSent: Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats.BytesSent? = nil,
            packetsLost: Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats.PacketsLost? = nil,
            packetsReceived: Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats.PacketsReceived? = nil,
            packetsRetransmitted: Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats.PacketsRetransmitted? = nil,
            packetsSent: Cloudflare.DigitalExperienceMonitoringDevice.TunnelStats.PacketsSent? = nil,
            statsWindowMs: Int64? = nil
        ) {
            self.bytesLost = bytesLost
            self.bytesReceived = bytesReceived
            self.bytesRetransmitted = bytesRetransmitted
            self.bytesSent = bytesSent
            self.packetsLost = packetsLost
            self.packetsReceived = packetsReceived
            self.packetsRetransmitted = packetsRetransmitted
            self.packetsSent = packetsSent
            self.statsWindowMs = statsWindowMs
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringGetNotificationOutcomesResponse: Hashable, Sendable, JSON.Coded {
        public var outcomes: [Cloudflare.DigitalExperienceMonitoringNotificationOutcome]

        public init(outcomes: [Cloudflare.DigitalExperienceMonitoringNotificationOutcome]) {
            self.outcomes = outcomes
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringClientNotification: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var message: String
        public var scope: Cloudflare.DigitalExperienceMonitoringClientNotification.Scope
        public var status: Cloudflare.DigitalExperienceMonitoringClientNotification.Status
        public var title: String
        public var outcomeCounts: Cloudflare.DigitalExperienceMonitoringNotificationOutcomeCounts?
        public var recipientCount: Int64?
        public var supportUrl: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            message: String,
            scope: Cloudflare.DigitalExperienceMonitoringClientNotification.Scope,
            status: Cloudflare.DigitalExperienceMonitoringClientNotification.Status,
            title: String,
            outcomeCounts: Cloudflare.DigitalExperienceMonitoringNotificationOutcomeCounts? = nil,
            recipientCount: Int64? = nil,
            supportUrl: String? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.message = message
            self.scope = scope
            self.status = status
            self.title = title
            self.outcomeCounts = outcomeCounts
            self.recipientCount = recipientCount
            self.supportUrl = supportUrl
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringClientNotification.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "device": .device
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .device: "device"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringClientNotification.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "sent": .sent
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .sent: "sent"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringClientNotification {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case device
        case other(String)
    }
}

extension Cloudflare.DigitalExperienceMonitoringClientNotification {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case sent
        case failed
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringDexRule: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var id: String
        public var match: String
        public var name: String
        public var description: String?
        public var targetedTests: [Cloudflare.DigitalExperienceMonitoringDexTargetedTest]?
        public var updatedAt: String?

        public init(
            createdAt: String,
            id: String,
            match: String,
            name: String,
            description: String? = nil,
            targetedTests: [Cloudflare.DigitalExperienceMonitoringDexTargetedTest]? = nil,
            updatedAt: String? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.match = match
            self.name = name
            self.description = description
            self.targetedTests = targetedTests
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsApiResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: JSON
        public let success: Cloudflare.BillSubsApiResponseSingle.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: JSON) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: JSON, success: Cloudflare.BillSubsApiResponseSingle.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.BillSubsApiResponseSingle.Success {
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

extension Cloudflare.BillSubsApiResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareK2K2StreamHttpInput: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var authentication: Bool?
        public var cors: Cloudflare.CloudflareK2K2StreamCorsOptions?

        public init(enabled: Bool, authentication: Bool? = nil, cors: Cloudflare.CloudflareK2K2StreamCorsOptions? = nil) {
            self.enabled = enabled
            self.authentication = authentication
            self.cors = cors
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsPaymentMethodResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.BillSubsPaymentMethod]
        public let success: Cloudflare.BillSubsPaymentMethodResponseCollection.Success
        public var resultInfo: Cloudflare.BillSubsResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.BillSubsPaymentMethod], resultInfo: Cloudflare.BillSubsResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.BillSubsPaymentMethod],
            success: Cloudflare.BillSubsPaymentMethodResponseCollection.Success,
            resultInfo: Cloudflare.BillSubsResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.BillSubsPaymentMethodResponseCollection.Success {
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

extension Cloudflare.BillSubsPaymentMethodResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsPaymentMethodResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.BillSubsPaymentMethod
        public let success: Cloudflare.BillSubsPaymentMethodResponseSingle.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.BillSubsPaymentMethod) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.BillSubsPaymentMethod,
            success: Cloudflare.BillSubsPaymentMethodResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.BillSubsPaymentMethodResponseSingle.Success {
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

extension Cloudflare.BillSubsPaymentMethodResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflarePipelinesR2TablePublic: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var bucket: String
        public var fileNaming: Cloudflare.FileNaming?
        public var jurisdiction: String?
        public var partitioning: Cloudflare.Partitioning?
        public var path: String?
        public var rollingPolicy: Cloudflare.CloudflarePipelinesSinkRollingPolicy?

        public init(
            accountId: String,
            bucket: String,
            fileNaming: Cloudflare.FileNaming? = nil,
            jurisdiction: String? = nil,
            partitioning: Cloudflare.Partitioning? = nil,
            path: String? = nil,
            rollingPolicy: Cloudflare.CloudflarePipelinesSinkRollingPolicy? = nil
        ) {
            self.accountId = accountId
            self.bucket = bucket
            self.fileNaming = fileNaming
            self.jurisdiction = jurisdiction
            self.partitioning = partitioning
            self.path = path
            self.rollingPolicy = rollingPolicy
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflarePipelinesR2DataCatalogTablePublic: Hashable, Sendable, JSON.Coded {
        public var accountId: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var bucket: String
        public var tableName: String
        public var namespace: String?
        public var rollingPolicy: Cloudflare.CloudflarePipelinesSinkRollingPolicy?

        public init(
            accountId: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            bucket: String,
            tableName: String,
            namespace: String? = nil,
            rollingPolicy: Cloudflare.CloudflarePipelinesSinkRollingPolicy? = nil
        ) {
            self.accountId = accountId
            self.bucket = bucket
            self.tableName = tableName
            self.namespace = namespace
            self.rollingPolicy = rollingPolicy
        }
    }
}
