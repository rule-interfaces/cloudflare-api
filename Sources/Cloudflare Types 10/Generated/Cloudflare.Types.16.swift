public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_6
public import Cloudflare_Types_7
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
    public struct DigitalExperienceMonitoringDeviceStateOverTime: Hashable, Sendable, JSON.Coded {
        public var batteryCycles: [Cloudflare.DigitalExperienceMonitoringTimeslotInt]?
        public var batteryPct: [Cloudflare.DigitalExperienceMonitoringTimeslotFloat]?
        public var connectionType: [Cloudflare.DigitalExperienceMonitoringTimeslotString]?
        public var cpuPct: [Cloudflare.DigitalExperienceMonitoringTimeslotFloat]?
        public var diskReadBps: [Cloudflare.DigitalExperienceMonitoringTimeslotInt]?
        public var diskUsagePct: [Cloudflare.DigitalExperienceMonitoringTimeslotFloat]?
        public var diskWriteBps: [Cloudflare.DigitalExperienceMonitoringTimeslotInt]?
        public var mode: [Cloudflare.DigitalExperienceMonitoringTimeslotString]?
        public var networkRcvdBps: [Cloudflare.DigitalExperienceMonitoringTimeslotInt]?
        public var networkSentBps: [Cloudflare.DigitalExperienceMonitoringTimeslotInt]?
        public var networkSsid: [Cloudflare.DigitalExperienceMonitoringTimeslotString]?
        public var ramAvailableKb: [Cloudflare.DigitalExperienceMonitoringTimeslotInt]?
        public var ramUsedPct: [Cloudflare.DigitalExperienceMonitoringTimeslotFloat]?
        public var rtt: [Cloudflare.DigitalExperienceMonitoringTimeslotRttStats]?
        public var status: [Cloudflare.DigitalExperienceMonitoringTimeslotString]?
        public var topCpuApplications: [Cloudflare.DigitalExperienceMonitoringTimeslotCpuApps]?
        public var topRamApplications: [Cloudflare.DigitalExperienceMonitoringTimeslotRamApps]?
        public var tunnelStats: [Cloudflare.DigitalExperienceMonitoringTimeslotTunnelStats]?
        public var tunnelType: [Cloudflare.DigitalExperienceMonitoringTimeslotString]?
        public var uniqueNetworks: [Cloudflare.DigitalExperienceMonitoringTimeslotInt]?
        public var wifiStrengthDbm: [Cloudflare.DigitalExperienceMonitoringTimeslotInt]?

        public init(
            batteryCycles: [Cloudflare.DigitalExperienceMonitoringTimeslotInt]? = nil,
            batteryPct: [Cloudflare.DigitalExperienceMonitoringTimeslotFloat]? = nil,
            connectionType: [Cloudflare.DigitalExperienceMonitoringTimeslotString]? = nil,
            cpuPct: [Cloudflare.DigitalExperienceMonitoringTimeslotFloat]? = nil,
            diskReadBps: [Cloudflare.DigitalExperienceMonitoringTimeslotInt]? = nil,
            diskUsagePct: [Cloudflare.DigitalExperienceMonitoringTimeslotFloat]? = nil,
            diskWriteBps: [Cloudflare.DigitalExperienceMonitoringTimeslotInt]? = nil,
            mode: [Cloudflare.DigitalExperienceMonitoringTimeslotString]? = nil,
            networkRcvdBps: [Cloudflare.DigitalExperienceMonitoringTimeslotInt]? = nil,
            networkSentBps: [Cloudflare.DigitalExperienceMonitoringTimeslotInt]? = nil,
            networkSsid: [Cloudflare.DigitalExperienceMonitoringTimeslotString]? = nil,
            ramAvailableKb: [Cloudflare.DigitalExperienceMonitoringTimeslotInt]? = nil,
            ramUsedPct: [Cloudflare.DigitalExperienceMonitoringTimeslotFloat]? = nil,
            rtt: [Cloudflare.DigitalExperienceMonitoringTimeslotRttStats]? = nil,
            status: [Cloudflare.DigitalExperienceMonitoringTimeslotString]? = nil,
            topCpuApplications: [Cloudflare.DigitalExperienceMonitoringTimeslotCpuApps]? = nil,
            topRamApplications: [Cloudflare.DigitalExperienceMonitoringTimeslotRamApps]? = nil,
            tunnelStats: [Cloudflare.DigitalExperienceMonitoringTimeslotTunnelStats]? = nil,
            tunnelType: [Cloudflare.DigitalExperienceMonitoringTimeslotString]? = nil,
            uniqueNetworks: [Cloudflare.DigitalExperienceMonitoringTimeslotInt]? = nil,
            wifiStrengthDbm: [Cloudflare.DigitalExperienceMonitoringTimeslotInt]? = nil
        ) {
            self.batteryCycles = batteryCycles
            self.batteryPct = batteryPct
            self.connectionType = connectionType
            self.cpuPct = cpuPct
            self.diskReadBps = diskReadBps
            self.diskUsagePct = diskUsagePct
            self.diskWriteBps = diskWriteBps
            self.mode = mode
            self.networkRcvdBps = networkRcvdBps
            self.networkSentBps = networkSentBps
            self.networkSsid = networkSsid
            self.ramAvailableKb = ramAvailableKb
            self.ramUsedPct = ramUsedPct
            self.rtt = rtt
            self.status = status
            self.topCpuApplications = topCpuApplications
            self.topRamApplications = topRamApplications
            self.tunnelStats = tunnelStats
            self.tunnelType = tunnelType
            self.uniqueNetworks = uniqueNetworks
            self.wifiStrengthDbm = wifiStrengthDbm
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringDeviceIsp: Hashable, Sendable, JSON.Coded {
        public var testId: String
        public var testResultId: String
        public var timeStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var ip: Cloudflare.DigitalExperienceMonitoringIpInfo?

        public init(testId: String, testResultId: String, timeStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, ip: Cloudflare.DigitalExperienceMonitoringIpInfo? = nil) {
            self.testId = testId
            self.testResultId = testResultId
            self.timeStart = timeStart
            self.ip = ip
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringTimingAggregates: Hashable, Sendable, JSON.Coded {
        public var history: [Cloudflare.DigitalExperienceMonitoringAggregateStat]
        @Named("avgMs")
        public var avgMs: Int64?
        @Named("overTime")
        public var overTime: Cloudflare.DigitalExperienceMonitoringTimingAggregates.OverTime?

        public init(history: [Cloudflare.DigitalExperienceMonitoringAggregateStat], avgMs: Int64? = nil, overTime: Cloudflare.DigitalExperienceMonitoringTimingAggregates.OverTime? = nil) {
            self.history = history
            self.avgMs = avgMs
            self.overTime = overTime
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTimingAggregates {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OverTime: Hashable, Sendable, JSON.Coded {
        @Named("timePeriod")
        public var timePeriod: Cloudflare.DigitalExperienceMonitoringAggregateTimePeriod
        public var values: [Cloudflare.DigitalExperienceMonitoringAggregateTimeSlot]

        public init(timePeriod: Cloudflare.DigitalExperienceMonitoringAggregateTimePeriod, values: [Cloudflare.DigitalExperienceMonitoringAggregateTimeSlot]) {
            self.timePeriod = timePeriod
            self.values = values
        }
    }
}

extension Cloudflare {
    public enum DnsSettingsNameserverSetResponse: Hashable, Sendable, JSON.Coded {
        indirect case dnsSettingsNameserverSetStandardResponse(Cloudflare.DnsSettingsNameserverSetStandardResponse)
        indirect case dnsSettingsNameserverSetAdvancedResponse(Cloudflare.DnsSettingsNameserverSetAdvancedResponse)
        case other(JSON)
    }
}

extension Cloudflare.DnsSettingsNameserverSetResponse {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["advanced"] == .bool(false) {
                    return .dnsSettingsNameserverSetStandardResponse(try Cloudflare.DnsSettingsNameserverSetStandardResponse.coder.parse(json: json))
                }
                if json.isObject && json["advanced"] == .bool(true) {
                    return .dnsSettingsNameserverSetAdvancedResponse(try Cloudflare.DnsSettingsNameserverSetAdvancedResponse.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dnsSettingsNameserverSetStandardResponse(let value): try Cloudflare.DnsSettingsNameserverSetStandardResponse.coder.json(value)
                case .dnsSettingsNameserverSetAdvancedResponse(let value): try Cloudflare.DnsSettingsNameserverSetAdvancedResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSettingsAccountSettings: Hashable, Sendable, JSON.Coded {
        public var zoneDefaults: Cloudflare.DnsSettingsDnsSettingsAccountResponse
        public var enforceDnsOnly: Bool?

        public init(zoneDefaults: Cloudflare.DnsSettingsDnsSettingsAccountResponse, enforceDnsOnly: Bool? = nil) {
            self.zoneDefaults = zoneDefaults
            self.enforceDnsOnly = enforceDnsOnly
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareK2K2Stream: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var http: Cloudflare.CloudflareK2K2StreamHttpInput
        public var id: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var retentionSeconds: Int64
        public var workerBinding: Cloudflare.CloudflareK2K2StreamWorkerBindingInput

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            http: Cloudflare.CloudflareK2K2StreamHttpInput,
            id: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            retentionSeconds: Int64,
            workerBinding: Cloudflare.CloudflareK2K2StreamWorkerBindingInput
        ) {
            self.createdAt = createdAt
            self.endpoint = endpoint
            self.http = http
            self.id = id
            self.modifiedAt = modifiedAt
            self.name = name
            self.retentionSeconds = retentionSeconds
            self.workerBinding = workerBinding
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflarePipelinesSink: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var latest: Int64
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var type: Cloudflare.CloudflarePipelinesSink.TypeValue
        public var version: Int64
        public var config: Cloudflare.CloudflarePipelinesSink.Config?
        public var format: Cloudflare.CloudflarePipelinesSinkFormat?
        public var schema: Cloudflare.CloudflarePipelinesConnectionSchema?
        public var usedBy: [Cloudflare.CloudflarePipelinesSink.UsedBy]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            latest: Int64,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            type: Cloudflare.CloudflarePipelinesSink.TypeValue,
            version: Int64,
            config: Cloudflare.CloudflarePipelinesSink.Config? = nil,
            format: Cloudflare.CloudflarePipelinesSinkFormat? = nil,
            schema: Cloudflare.CloudflarePipelinesConnectionSchema? = nil,
            usedBy: [Cloudflare.CloudflarePipelinesSink.UsedBy]? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.latest = latest
            self.modifiedAt = modifiedAt
            self.name = name
            self.type = type
            self.version = version
            self.config = config
            self.format = format
            self.schema = schema
            self.usedBy = usedBy
        }
    }
}

extension Cloudflare.CloudflarePipelinesSink.Config {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["account_id", "bucket", "table_name"]) {
                    return .cloudflarePipelinesR2DataCatalogTablePublic(try Cloudflare.CloudflarePipelinesR2DataCatalogTablePublic.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["account_id", "bucket"]) {
                    return .cloudflarePipelinesR2TablePublic(try Cloudflare.CloudflarePipelinesR2TablePublic.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cloudflarePipelinesR2TablePublic(let value): try Cloudflare.CloudflarePipelinesR2TablePublic.coder.json(value)
                case .cloudflarePipelinesR2DataCatalogTablePublic(let value): try Cloudflare.CloudflarePipelinesR2DataCatalogTablePublic.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.CloudflarePipelinesSink.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "r2": .r2
            case "r2_data_catalog": .r2DataCatalog
            case "basin_catalog": .basinCatalog
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .r2: "r2"
        case .r2DataCatalog: "r2_data_catalog"
        case .basinCatalog: "basin_catalog"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudflarePipelinesSink.UsedBy.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.CloudflarePipelinesSink.UsedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pipeline
    }
}

extension Cloudflare.CloudflarePipelinesSink {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case cloudflarePipelinesR2TablePublic(Cloudflare.CloudflarePipelinesR2TablePublic)
        indirect case cloudflarePipelinesR2DataCatalogTablePublic(Cloudflare.CloudflarePipelinesR2DataCatalogTablePublic)
        case other(JSON)
    }
}

extension Cloudflare.CloudflarePipelinesSink {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case r2
        case r2DataCatalog
        case basinCatalog
        case other(String)
    }
}

extension Cloudflare.CloudflarePipelinesSink {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsedBy: Hashable, Sendable, JSON.Coded {
        public var href: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var id: String
        public let type: Cloudflare.CloudflarePipelinesSink.UsedBy.TypeValue

        public init(href: Coder::Coder.Text<IETF.RFC.`3986`.URI>, id: String) {
            self.href = href
            self.id = id
            self.type = .pipeline
        }

        private init(href: Coder::Coder.Text<IETF.RFC.`3986`.URI>, id: String, type: Cloudflare.CloudflarePipelinesSink.UsedBy.TypeValue) {
            self.href = href
            self.id = id
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessScimConfig2: Hashable, Sendable, JSON.Coded {
        public var idpUid: String
        public var remoteUri: String
        public var authentication: Cloudflare.AccessScimConfig2.Authentication?
        public var deactivateOnDelete: Bool?
        public var enabled: Bool?
        public var mappings: [Cloudflare.AccessScimConfigMapping]?

        public init(
            idpUid: String,
            remoteUri: String,
            authentication: Cloudflare.AccessScimConfig2.Authentication? = nil,
            deactivateOnDelete: Bool? = nil,
            enabled: Bool? = nil,
            mappings: [Cloudflare.AccessScimConfigMapping]? = nil
        ) {
            self.idpUid = idpUid
            self.remoteUri = remoteUri
            self.authentication = authentication
            self.deactivateOnDelete = deactivateOnDelete
            self.enabled = enabled
            self.mappings = mappings
        }
    }
}

extension Cloudflare.AccessScimConfig2.Authentication {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .accessScimConfigSingleAuthentication2(try Cloudflare.AccessScimConfigSingleAuthentication2.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cloudflare.AccessScimConfigSingleAuthentication2.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessScimConfigSingleAuthentication2(let value): try Cloudflare.AccessScimConfigSingleAuthentication2.coder.json(value)
                case .list(let value): try JSON.Array(Cloudflare.AccessScimConfigSingleAuthentication2.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessScimConfig2 {
    public enum Authentication: Hashable, Sendable, JSON.Coded {
        indirect case accessScimConfigSingleAuthentication2(Cloudflare.AccessScimConfigSingleAuthentication2)
        indirect case list([Cloudflare.AccessScimConfigSingleAuthentication2])
        case other(JSON)
    }
}

extension Cloudflare {
    public enum ApiShieldOperationFeatures: Hashable, Sendable, JSON.Coded {
        indirect case apiShieldOperationFeatureThresholds(Cloudflare.ApiShieldOperationFeatureThresholds)
        indirect case apiShieldOperationFeatureParameterSchemas(Cloudflare.ApiShieldOperationFeatureParameterSchemas)
        indirect case apiShieldOperationFeatureApiRouting(Cloudflare.ApiShieldOperationFeatureApiRouting)
        indirect case apiShieldOperationFeatureConfidenceIntervals(Cloudflare.ApiShieldOperationFeatureConfidenceIntervals)
        indirect case apiShieldOperationFeatureSchemaInfo(Cloudflare.ApiShieldOperationFeatureSchemaInfo)
        case other(JSON)
    }
}

extension Cloudflare.ApiShieldOperationFeatures {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["period_seconds", "suggested_threshold", "p50", "p90", "p99", "requests", "auth_id_tokens", "data_points", "last_updated"]) {
                    return .apiShieldOperationFeatureThresholds(try Cloudflare.ApiShieldOperationFeatureThresholds.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["parameter_schemas", "last_updated"]) {
                    return .apiShieldOperationFeatureParameterSchemas(try Cloudflare.ApiShieldOperationFeatureParameterSchemas.coder.parse(json: json))
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .apiShieldOperationFeatureApiRouting(try Cloudflare.ApiShieldOperationFeatureApiRouting.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .apiShieldOperationFeatureConfidenceIntervals(try Cloudflare.ApiShieldOperationFeatureConfidenceIntervals.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .apiShieldOperationFeatureSchemaInfo(try Cloudflare.ApiShieldOperationFeatureSchemaInfo.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .apiShieldOperationFeatureThresholds(let value): try Cloudflare.ApiShieldOperationFeatureThresholds.coder.json(value)
                case .apiShieldOperationFeatureParameterSchemas(let value): try Cloudflare.ApiShieldOperationFeatureParameterSchemas.coder.json(value)
                case .apiShieldOperationFeatureApiRouting(let value): try Cloudflare.ApiShieldOperationFeatureApiRouting.coder.json(value)
                case .apiShieldOperationFeatureConfidenceIntervals(let value): try Cloudflare.ApiShieldOperationFeatureConfidenceIntervals.coder.json(value)
                case .apiShieldOperationFeatureSchemaInfo(let value): try Cloudflare.ApiShieldOperationFeatureSchemaInfo.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    public enum DnsRecordsDnsRecordWithoutData: Hashable, Sendable, JSON.Coded {
        indirect case dnsRecordsARecord(Cloudflare.DnsRecordsARecord)
        indirect case dnsRecordsAaaaRecord(Cloudflare.DnsRecordsAAAARecord)
        indirect case dnsRecordsCnameRecord(Cloudflare.DnsRecordsCNAMERecord)
        indirect case dnsRecordsMxRecord(Cloudflare.DnsRecordsMXRecord)
        indirect case dnsRecordsNsRecord(Cloudflare.DnsRecordsNSRecord)
        indirect case dnsRecordsOpenpgpkeyRecord(Cloudflare.DnsRecordsOPENPGPKEYRecord)
        indirect case dnsRecordsPtrRecord(Cloudflare.DnsRecordsPTRRecord)
        indirect case dnsRecordsTxtRecord(Cloudflare.DnsRecordsTXTRecord)
        case other(JSON)
    }
}

extension Cloudflare.DnsRecordsDnsRecordWithoutData {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsARecord(try Cloudflare.DnsRecordsARecord.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsAaaaRecord(try Cloudflare.DnsRecordsAAAARecord.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsCnameRecord(try Cloudflare.DnsRecordsCNAMERecord.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsMxRecord(try Cloudflare.DnsRecordsMXRecord.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsNsRecord(try Cloudflare.DnsRecordsNSRecord.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsOpenpgpkeyRecord(try Cloudflare.DnsRecordsOPENPGPKEYRecord.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsPtrRecord(try Cloudflare.DnsRecordsPTRRecord.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .dnsRecordsTxtRecord(try Cloudflare.DnsRecordsTXTRecord.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dnsRecordsARecord(let value): try Cloudflare.DnsRecordsARecord.coder.json(value)
                case .dnsRecordsAaaaRecord(let value): try Cloudflare.DnsRecordsAAAARecord.coder.json(value)
                case .dnsRecordsCnameRecord(let value): try Cloudflare.DnsRecordsCNAMERecord.coder.json(value)
                case .dnsRecordsMxRecord(let value): try Cloudflare.DnsRecordsMXRecord.coder.json(value)
                case .dnsRecordsNsRecord(let value): try Cloudflare.DnsRecordsNSRecord.coder.json(value)
                case .dnsRecordsOpenpgpkeyRecord(let value): try Cloudflare.DnsRecordsOPENPGPKEYRecord.coder.json(value)
                case .dnsRecordsPtrRecord(let value): try Cloudflare.DnsRecordsPTRRecord.coder.json(value)
                case .dnsRecordsTxtRecord(let value): try Cloudflare.DnsRecordsTXTRecord.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    public enum DnsRecordsDnsRecordWithData: Hashable, Sendable, JSON.Coded {
        indirect case dnsRecordsCaaRecord(Cloudflare.DnsRecordsCAARecord)
        indirect case dnsRecordsCertRecord(Cloudflare.DnsRecordsCERTRecord)
        indirect case dnsRecordsDnskeyRecord(Cloudflare.DnsRecordsDNSKEYRecord)
        indirect case dnsRecordsDsRecord(Cloudflare.DnsRecordsDSRecord)
        indirect case dnsRecordsHttpsRecord(Cloudflare.DnsRecordsHTTPSRecord)
        indirect case dnsRecordsLocRecord(Cloudflare.DnsRecordsLOCRecord)
        indirect case dnsRecordsNaptrRecord(Cloudflare.DnsRecordsNAPTRRecord)
        indirect case dnsRecordsSmimeaRecord(Cloudflare.DnsRecordsSMIMEARecord)
        indirect case dnsRecordsSrvRecord(Cloudflare.DnsRecordsSRVRecord)
        indirect case dnsRecordsSshfpRecord(Cloudflare.DnsRecordsSSHFPRecord)
        indirect case dnsRecordsSvcbRecord(Cloudflare.DnsRecordsSVCBRecord)
        indirect case dnsRecordsTlsaRecord(Cloudflare.DnsRecordsTLSARecord)
        indirect case dnsRecordsUriRecord(Cloudflare.DnsRecordsURIRecord)
        case other(JSON)
    }
}

extension Cloudflare.DnsRecordsDnsRecordWithData {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsCaaRecord(try Cloudflare.DnsRecordsCAARecord.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsCertRecord(try Cloudflare.DnsRecordsCERTRecord.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsDnskeyRecord(try Cloudflare.DnsRecordsDNSKEYRecord.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsDsRecord(try Cloudflare.DnsRecordsDSRecord.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsHttpsRecord(try Cloudflare.DnsRecordsHTTPSRecord.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsLocRecord(try Cloudflare.DnsRecordsLOCRecord.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsNaptrRecord(try Cloudflare.DnsRecordsNAPTRRecord.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsSmimeaRecord(try Cloudflare.DnsRecordsSMIMEARecord.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsSrvRecord(try Cloudflare.DnsRecordsSRVRecord.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsSshfpRecord(try Cloudflare.DnsRecordsSSHFPRecord.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsSvcbRecord(try Cloudflare.DnsRecordsSVCBRecord.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsTlsaRecord(try Cloudflare.DnsRecordsTLSARecord.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .dnsRecordsUriRecord(try Cloudflare.DnsRecordsURIRecord.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dnsRecordsCaaRecord(let value): try Cloudflare.DnsRecordsCAARecord.coder.json(value)
                case .dnsRecordsCertRecord(let value): try Cloudflare.DnsRecordsCERTRecord.coder.json(value)
                case .dnsRecordsDnskeyRecord(let value): try Cloudflare.DnsRecordsDNSKEYRecord.coder.json(value)
                case .dnsRecordsDsRecord(let value): try Cloudflare.DnsRecordsDSRecord.coder.json(value)
                case .dnsRecordsHttpsRecord(let value): try Cloudflare.DnsRecordsHTTPSRecord.coder.json(value)
                case .dnsRecordsLocRecord(let value): try Cloudflare.DnsRecordsLOCRecord.coder.json(value)
                case .dnsRecordsNaptrRecord(let value): try Cloudflare.DnsRecordsNAPTRRecord.coder.json(value)
                case .dnsRecordsSmimeaRecord(let value): try Cloudflare.DnsRecordsSMIMEARecord.coder.json(value)
                case .dnsRecordsSrvRecord(let value): try Cloudflare.DnsRecordsSRVRecord.coder.json(value)
                case .dnsRecordsSshfpRecord(let value): try Cloudflare.DnsRecordsSSHFPRecord.coder.json(value)
                case .dnsRecordsSvcbRecord(let value): try Cloudflare.DnsRecordsSVCBRecord.coder.json(value)
                case .dnsRecordsTlsaRecord(let value): try Cloudflare.DnsRecordsTLSARecord.coder.json(value)
                case .dnsRecordsUriRecord(let value): try Cloudflare.DnsRecordsURIRecord.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsDnsResponseBatchObject: Hashable, Sendable, JSON.Coded {
        public var deletes: [Cloudflare.DnsRecordsDnsRecordResponse]?
        public var patches: [Cloudflare.DnsRecordsDnsRecordResponse]?
        public var posts: [Cloudflare.DnsRecordsDnsRecordResponse]?
        public var puts: [Cloudflare.DnsRecordsDnsRecordResponse]?

        public init(
            deletes: [Cloudflare.DnsRecordsDnsRecordResponse]? = nil,
            patches: [Cloudflare.DnsRecordsDnsRecordResponse]? = nil,
            posts: [Cloudflare.DnsRecordsDnsRecordResponse]? = nil,
            puts: [Cloudflare.DnsRecordsDnsRecordResponse]? = nil
        ) {
            self.deletes = deletes
            self.patches = patches
            self.posts = posts
            self.puts = puts
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsDnsResponseReviewScanObject: Hashable, Sendable, JSON.Coded {
        public var accepts: [Cloudflare.DnsRecordsDnsRecordResponse]?
        public var rejects: [String]?

        public init(accepts: [Cloudflare.DnsRecordsDnsRecordResponse]? = nil, rejects: [String]? = nil) {
            self.accepts = accepts
            self.rejects = rejects
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSettingsDnsSettingsZoneResponse: Hashable, Sendable, JSON.Coded {
        public var flattenAllCnames: Bool
        public var internalDns: Cloudflare.DnsSettingsInternalDnsResponse
        public var multiProvider: Bool
        public var nsTtl: Int64
        public var secondaryOverrides: Bool
        public var soa: Cloudflare.DnsSettingsSoaResponse
        public var zoneMode: Cloudflare.DnsSettingsDnsSettingsZoneResponse.ZoneMode
        public var nameservers: Cloudflare.DnsSettingsZoneNameservers

        public init(
            flattenAllCnames: Bool,
            internalDns: Cloudflare.DnsSettingsInternalDnsResponse,
            multiProvider: Bool,
            nsTtl: Int64,
            secondaryOverrides: Bool,
            soa: Cloudflare.DnsSettingsSoaResponse,
            zoneMode: Cloudflare.DnsSettingsDnsSettingsZoneResponse.ZoneMode,
            nameservers: Cloudflare.DnsSettingsZoneNameservers
        ) {
            self.flattenAllCnames = flattenAllCnames
            self.internalDns = internalDns
            self.multiProvider = multiProvider
            self.nsTtl = nsTtl
            self.secondaryOverrides = secondaryOverrides
            self.soa = soa
            self.zoneMode = zoneMode
            self.nameservers = nameservers
        }
    }
}

extension Cloudflare.DnsSettingsDnsSettingsZoneResponse.ZoneMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "cdn_only": .cdnOnly
            case "dns_only": .dnsOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .cdnOnly: "cdn_only"
        case .dnsOnly: "dns_only"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DnsSettingsDnsSettingsZoneResponse {
    public enum ZoneMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case cdnOnly
        case dnsOnly
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnssecDnssecZsk: Hashable, Sendable, JSON.Coded {
        @Named("DNSKEY")
        public var dnskey: Cloudflare.DnssecDnskeyRecord?
        @Named("Location")
        public var location: Cloudflare.DnssecDnssecZsk.Location?
        @Named("Name")
        public var name: String?
        @Named("SigningKey")
        public var signingKey: Cloudflare.DnssecDnskeySigningKey?
        @Named("Tag")
        public var tag: Cloudflare.DnssecDnssecZsk.Tag?

        public init(
            dnskey: Cloudflare.DnssecDnskeyRecord? = nil,
            location: Cloudflare.DnssecDnssecZsk.Location? = nil,
            name: String? = nil,
            signingKey: Cloudflare.DnssecDnskeySigningKey? = nil,
            tag: Cloudflare.DnssecDnssecZsk.Tag? = nil
        ) {
            self.dnskey = dnskey
            self.location = location
            self.name = name
            self.signingKey = signingKey
            self.tag = tag
        }
    }
}

extension Cloudflare.DnssecDnssecZsk.Location {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "database": .database
            case "vault": .vault
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .database: "database"
        case .vault: "vault"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DnssecDnssecZsk.Tag {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "publish": .publish
            case "external": .external
            case "retired": .retired
            case "revoked": .revoked
            case "removed": .removed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .publish: "publish"
        case .external: "external"
        case .retired: "retired"
        case .revoked: "revoked"
        case .removed: "removed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DnssecDnssecZsk {
    public enum Location: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case database
        case vault
        case other(String)
    }
}

extension Cloudflare.DnssecDnssecZsk {
    public enum Tag: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case publish
        case external
        case retired
        case revoked
        case removed
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcUserDeploymentConfiguration: Hashable, Sendable, JSON.Coded {
        public var image: String
        public var authorizedKeys: [Cloudflare.CcUserSSHPublicKey]?
        public var command: [String]?
        public var entrypoint: [String]?
        public var environmentVariables: [Cloudflare.CcEnvironmentVariable]?
        public var instanceType: Cloudflare.CcUserDeploymentConfiguration.InstanceType?
        public var observability: Cloudflare.CcDeploymentObservability?

        public init(
            image: String,
            authorizedKeys: [Cloudflare.CcUserSSHPublicKey]? = nil,
            command: [String]? = nil,
            entrypoint: [String]? = nil,
            environmentVariables: [Cloudflare.CcEnvironmentVariable]? = nil,
            instanceType: Cloudflare.CcUserDeploymentConfiguration.InstanceType? = nil,
            observability: Cloudflare.CcDeploymentObservability? = nil
        ) {
            self.image = image
            self.authorizedKeys = authorizedKeys
            self.command = command
            self.entrypoint = entrypoint
            self.environmentVariables = environmentVariables
            self.instanceType = instanceType
            self.observability = observability
        }
    }
}

extension Cloudflare.CcUserDeploymentConfiguration.InstanceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "lite": .lite
            case "basic": .basic
            case "standard-1": .standard1
            case "standard-2": .standard2
            case "standard-3": .standard3
            case "standard-4": .standard4
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lite: "lite"
        case .basic: "basic"
        case .standard1: "standard-1"
        case .standard2: "standard-2"
        case .standard3: "standard-3"
        case .standard4: "standard-4"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CcUserDeploymentConfiguration {
    public enum InstanceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lite
        case basic
        case standard1
        case standard2
        case standard3
        case standard4
        case other(String)
    }
}
