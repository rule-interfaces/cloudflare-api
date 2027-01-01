public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Coder
import Coder_Macros
public import Domain
public import IETF_RFC_3339
public import IETF_RFC_4291
public import IETF_RFC_791
public import JSON
import JSON_Domain
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_4291
import JSON_IETF_RFC_791
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicVisibilityPcapsPcapsResponseFull: Hashable, Sendable, JSON.Coded {
        public var byteLimit: Int64?
        public var coloName: String?
        public var destinationConf: String?
        public var errorMessage: String?
        public var filterV1: Cloudflare.MagicVisibilityPcapsPcapsFilterV1?
        public var id: String?
        public var packetsCaptured: Int64?
        public var status: Cloudflare.MagicVisibilityPcapsPcapsResponseFull.Status?
        public var stopRequested: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var submitted: String?
        public var system: String?
        public var timeLimit: Int64?
        public var type: Cloudflare.MagicVisibilityPcapsPcapsResponseFull.TypeValue?

        public init(
            byteLimit: Int64? = nil,
            coloName: String? = nil,
            destinationConf: String? = nil,
            errorMessage: String? = nil,
            filterV1: Cloudflare.MagicVisibilityPcapsPcapsFilterV1? = nil,
            id: String? = nil,
            packetsCaptured: Int64? = nil,
            status: Cloudflare.MagicVisibilityPcapsPcapsResponseFull.Status? = nil,
            stopRequested: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            submitted: String? = nil,
            system: String? = nil,
            timeLimit: Int64? = nil,
            type: Cloudflare.MagicVisibilityPcapsPcapsResponseFull.TypeValue? = nil
        ) {
            self.byteLimit = byteLimit
            self.coloName = coloName
            self.destinationConf = destinationConf
            self.errorMessage = errorMessage
            self.filterV1 = filterV1
            self.id = id
            self.packetsCaptured = packetsCaptured
            self.status = status
            self.stopRequested = stopRequested
            self.submitted = submitted
            self.system = system
            self.timeLimit = timeLimit
            self.type = type
        }
    }
}

extension Cloudflare.MagicVisibilityPcapsPcapsResponseFull.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "success": .success
            case "pending": .pending
            case "running": .running
            case "conversion_pending": .conversionPending
            case "conversion_running": .conversionRunning
            case "complete": .complete
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .success: "success"
        case .pending: "pending"
        case .running: "running"
        case .conversionPending: "conversion_pending"
        case .conversionRunning: "conversion_running"
        case .complete: "complete"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicVisibilityPcapsPcapsResponseFull.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "simple": .simple
            case "full": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .simple: "simple"
        case .full: "full"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicVisibilityPcapsPcapsResponseFull {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case success
        case pending
        case running
        case conversionPending
        case conversionRunning
        case complete
        case failed
        case other(String)
    }
}

extension Cloudflare.MagicVisibilityPcapsPcapsResponseFull {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case simple
        case full
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicVisibilityPcapsPcapsRequestSimple: Hashable, Sendable, JSON.Coded {
        public var packetLimit: Int64
        public let system: Cloudflare.MagicVisibilityPcapsPcapsRequestSimple.System
        public var timeLimit: Int64
        public var type: Cloudflare.MagicVisibilityPcapsPcapsRequestSimple.TypeValue
        public var filterV1: Cloudflare.MagicVisibilityPcapsPcapsFilterV1?
        public var offsetTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            packetLimit: Int64,
            timeLimit: Int64,
            type: Cloudflare.MagicVisibilityPcapsPcapsRequestSimple.TypeValue,
            filterV1: Cloudflare.MagicVisibilityPcapsPcapsFilterV1? = nil,
            offsetTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.packetLimit = packetLimit
            self.timeLimit = timeLimit
            self.type = type
            self.filterV1 = filterV1
            self.offsetTime = offsetTime
            self.system = .magicTransit
        }

        private init(
            packetLimit: Int64,
            system: Cloudflare.MagicVisibilityPcapsPcapsRequestSimple.System,
            timeLimit: Int64,
            type: Cloudflare.MagicVisibilityPcapsPcapsRequestSimple.TypeValue,
            filterV1: Cloudflare.MagicVisibilityPcapsPcapsFilterV1?,
            offsetTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.packetLimit = packetLimit
            self.system = system
            self.timeLimit = timeLimit
            self.type = type
            self.filterV1 = filterV1
            self.offsetTime = offsetTime
        }
    }
}

extension Cloudflare.MagicVisibilityPcapsPcapsRequestSimple.System {
    public var description: String { rawValue }
}

extension Cloudflare.MagicVisibilityPcapsPcapsRequestSimple.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "simple": .simple
            case "full": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .simple: "simple"
        case .full: "full"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicVisibilityPcapsPcapsRequestSimple {
    public enum System: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case magicTransit = "magic-transit"
    }
}

extension Cloudflare.MagicVisibilityPcapsPcapsRequestSimple {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case simple
        case full
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicVisibilityPcapsPcapsRequestFull: Hashable, Sendable, JSON.Coded {
        public var coloName: String
        public var destinationConf: String
        public let system: Cloudflare.MagicVisibilityPcapsPcapsRequestFull.System
        public var timeLimit: Int64
        public var type: Cloudflare.MagicVisibilityPcapsPcapsRequestFull.TypeValue
        public var byteLimit: Int64?
        public var filterV1: Cloudflare.MagicVisibilityPcapsPcapsFilterV1?
        public var packetLimit: Int64?

        public init(
            coloName: String,
            destinationConf: String,
            timeLimit: Int64,
            type: Cloudflare.MagicVisibilityPcapsPcapsRequestFull.TypeValue,
            byteLimit: Int64? = nil,
            filterV1: Cloudflare.MagicVisibilityPcapsPcapsFilterV1? = nil,
            packetLimit: Int64? = nil
        ) {
            self.coloName = coloName
            self.destinationConf = destinationConf
            self.timeLimit = timeLimit
            self.type = type
            self.byteLimit = byteLimit
            self.filterV1 = filterV1
            self.packetLimit = packetLimit
            self.system = .magicTransit
        }

        private init(
            coloName: String,
            destinationConf: String,
            system: Cloudflare.MagicVisibilityPcapsPcapsRequestFull.System,
            timeLimit: Int64,
            type: Cloudflare.MagicVisibilityPcapsPcapsRequestFull.TypeValue,
            byteLimit: Int64?,
            filterV1: Cloudflare.MagicVisibilityPcapsPcapsFilterV1?,
            packetLimit: Int64?
        ) {
            self.coloName = coloName
            self.destinationConf = destinationConf
            self.system = system
            self.timeLimit = timeLimit
            self.type = type
            self.byteLimit = byteLimit
            self.filterV1 = filterV1
            self.packetLimit = packetLimit
        }
    }
}

extension Cloudflare.MagicVisibilityPcapsPcapsRequestFull.System {
    public var description: String { rawValue }
}

extension Cloudflare.MagicVisibilityPcapsPcapsRequestFull.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "simple": .simple
            case "full": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .simple: "simple"
        case .full: "full"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicVisibilityPcapsPcapsRequestFull {
    public enum System: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case magicTransit = "magic-transit"
    }
}

extension Cloudflare.MagicVisibilityPcapsPcapsRequestFull {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case simple
        case full
        case other(String)
    }
}

extension Cloudflare {
    public enum ListsOperation: Hashable, Sendable, JSON.Coded {
        indirect case listsBulkOperationPendingOrRunning(Cloudflare.ListsBulkOperationPendingOrRunning)
        indirect case listsBulkOperationCompleted(Cloudflare.ListsBulkOperationCompleted)
        indirect case listsBulkOperationFailed(Cloudflare.ListsBulkOperationFailed)
        case other(JSON)
    }
}

extension Cloudflare.ListsOperation {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["status"] == .string("failed") { return .listsBulkOperationFailed(try Cloudflare.ListsBulkOperationFailed.coder.parse(json: json)) }
                if json.isObject && json["status"] == .string("completed") { return .listsBulkOperationCompleted(try Cloudflare.ListsBulkOperationCompleted.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["id", "status"]) { return .listsBulkOperationPendingOrRunning(try Cloudflare.ListsBulkOperationPendingOrRunning.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .listsBulkOperationPendingOrRunning(let value): try Cloudflare.ListsBulkOperationPendingOrRunning.coder.json(value)
                case .listsBulkOperationCompleted(let value): try Cloudflare.ListsBulkOperationCompleted.coder.json(value)
                case .listsBulkOperationFailed(let value): try Cloudflare.ListsBulkOperationFailed.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScimGroupSummary: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var id: String
        public var schemas: [String]
        @Named("externalId")
        public var externalId: String?
        public var meta: Cloudflare.IamScimGroupMeta?

        public init(displayName: String, id: String, schemas: [String], externalId: String? = nil, meta: Cloudflare.IamScimGroupMeta? = nil) {
            self.displayName = displayName
            self.id = id
            self.schemas = schemas
            self.externalId = externalId
            self.meta = meta
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamSsoConnector: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var emailDomain: String?
        public var enabled: Bool?
        public var id: String?
        public var updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var useFedrampLanguage: Bool?
        public var verification: Cloudflare.IamSsoConnectorVerificationInfo?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            emailDomain: String? = nil,
            enabled: Bool? = nil,
            id: String? = nil,
            updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            useFedrampLanguage: Bool? = nil,
            verification: Cloudflare.IamSsoConnectorVerificationInfo? = nil
        ) {
            self.createdOn = createdOn
            self.emailDomain = emailDomain
            self.enabled = enabled
            self.id = id
            self.updatedOn = updatedOn
            self.useFedrampLanguage = useFedrampLanguage
            self.verification = verification
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsCustomNameserversCustomNS2: Hashable, Sendable, JSON.Coded {
        public var dnsRecords: [Cloudflare.DnsRecords]
        public var nsName: Coder::Coder.Text<Domain::Domain>
        public var status: Cloudflare.DnsCustomNameserversCustomNS2.Status
        public var zoneTag: String
        public var nsSet: Int64?

        public init(dnsRecords: [Cloudflare.DnsRecords], nsName: Coder::Coder.Text<Domain::Domain>, status: Cloudflare.DnsCustomNameserversCustomNS2.Status, zoneTag: String, nsSet: Int64? = nil) {
            self.dnsRecords = dnsRecords
            self.nsName = nsName
            self.status = status
            self.zoneTag = zoneTag
            self.nsSet = nsSet
        }
    }
}

extension Cloudflare.DnsCustomNameserversCustomNS2.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "moved": .moved
            case "pending": .pending
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .moved: "moved"
        case .pending: "pending"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DnsCustomNameserversCustomNS2 {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case moved
        case pending
        case verified
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingAnalytics: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var origins: [Cloudflare.LoadBalancingOriginAnalytics]?
        public var pool: JSON?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(id: Int64? = nil, origins: [Cloudflare.LoadBalancingOriginAnalytics]? = nil, pool: JSON? = nil, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.id = id
            self.origins = origins
            self.pool = pool
            self.timestamp = timestamp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsDnsRecordResponse: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var meta: Cloudflare.DnsRecordsDnsRecordResponse.Meta
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var proxiable: Bool
        public var comment: String
        public var name: String
        public var proxied: Bool
        public var settings: Cloudflare.DnsRecordsDnsRecordResponse.Settings
        public var tags: [String]
        public var ttl: Cloudflare.DnsRecordsTtl
        public var content: Cloudflare.DnsRecordsDnsRecordResponse.Content
        public var type: Cloudflare.DnsRecordsDnsRecordResponse.TypeValue
        public var data: Cloudflare.DnsRecordsDnsRecordResponse.Data
        public var commentModifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tagsModifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var privateRouting: Bool?
        public var priority: Int64?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            meta: Cloudflare.DnsRecordsDnsRecordResponse.Meta,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            proxiable: Bool,
            comment: String,
            name: String,
            proxied: Bool,
            settings: Cloudflare.DnsRecordsDnsRecordResponse.Settings,
            tags: [String],
            ttl: Cloudflare.DnsRecordsTtl,
            content: Cloudflare.DnsRecordsDnsRecordResponse.Content,
            type: Cloudflare.DnsRecordsDnsRecordResponse.TypeValue,
            data: Cloudflare.DnsRecordsDnsRecordResponse.Data,
            commentModifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tagsModifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            privateRouting: Bool? = nil,
            priority: Int64? = nil
        ) {
            self.createdOn = createdOn
            self.id = id
            self.meta = meta
            self.modifiedOn = modifiedOn
            self.proxiable = proxiable
            self.comment = comment
            self.name = name
            self.proxied = proxied
            self.settings = settings
            self.tags = tags
            self.ttl = ttl
            self.content = content
            self.type = type
            self.data = data
            self.commentModifiedOn = commentModifiedOn
            self.tagsModifiedOn = tagsModifiedOn
            self.privateRouting = privateRouting
            self.priority = priority
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordResponse.Settings {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsSettings(try Cloudflare.DnsRecordsSettings.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .flattenCname(try Cloudflare.DnsRecordsDnsRecordResponse.Settings.FlattenCname.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dnsRecordsSettings(let value): try Cloudflare.DnsRecordsSettings.coder.json(value)
                case .flattenCname(let value): try Cloudflare.DnsRecordsDnsRecordResponse.Settings.FlattenCname.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.DnsRecordsDnsRecordResponse.Settings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlattenCname: Hashable, Sendable, JSON.Coded {
        public var ipv4Only: Bool?
        public var ipv6Only: Bool?
        public var flattenCname: Bool?

        public init(ipv4Only: Bool? = nil, ipv6Only: Bool? = nil, flattenCname: Bool? = nil) {
            self.ipv4Only = ipv4Only
            self.ipv6Only = ipv6Only
            self.flattenCname = flattenCname
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordResponse.Content {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .ipv4(try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .ipv6(try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .hostname(try Coder::Coder.Text<Domain::Domain>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text2(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text3(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text4(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text5(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text6(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ipv4(let value): try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.json(value)
                case .ipv6(let value): try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .hostname(let value): try Coder::Coder.Text<Domain::Domain>.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .text3(let value): try String.coder.json(value)
                case .text4(let value): try String.coder.json(value)
                case .text5(let value): try String.coder.json(value)
                case .text6(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.DnsRecordsDnsRecordResponse.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A": .a
            case "AAAA": .aaaa
            case "CNAME": .cname
            case "MX": .mx
            case "NS": .ns
            case "OPENPGPKEY": .openpgpkey
            case "PTR": .ptr
            case "TXT": .txt
            case "CAA": .caa
            case "CERT": .cert
            case "DNSKEY": .dnskey
            case "DS": .ds
            case "HTTPS": .https
            case "LOC": .loc
            case "NAPTR": .naptr
            case "SMIMEA": .smimea
            case "SRV": .srv
            case "SSHFP": .sshfp
            case "SVCB": .svcb
            case "TLSA": .tlsa
            case "URI": .uri
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "A"
        case .aaaa: "AAAA"
        case .cname: "CNAME"
        case .mx: "MX"
        case .ns: "NS"
        case .openpgpkey: "OPENPGPKEY"
        case .ptr: "PTR"
        case .txt: "TXT"
        case .caa: "CAA"
        case .cert: "CERT"
        case .dnskey: "DNSKEY"
        case .ds: "DS"
        case .https: "HTTPS"
        case .loc: "LOC"
        case .naptr: "NAPTR"
        case .smimea: "SMIMEA"
        case .srv: "SRV"
        case .sshfp: "SSHFP"
        case .svcb: "SVCB"
        case .tlsa: "TLSA"
        case .uri: "URI"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordResponse.Data.Altitude.LatDirection {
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

extension Cloudflare.DnsRecordsDnsRecordResponse.Data.Altitude.LongDirection {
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

extension Cloudflare.DnsRecordsDnsRecordResponse.Data.Altitude {
    public enum LatDirection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case n
        case s
        case other(String)
    }
}

extension Cloudflare.DnsRecordsDnsRecordResponse.Data.Altitude {
    public enum LongDirection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case e
        case w
        case other(String)
    }
}

extension Cloudflare.DnsRecordsDnsRecordResponse.Data {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .tag(try Cloudflare.DnsRecordsDnsRecordResponse.Data.Tag.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .object(try Cloudflare.DnsRecordsDnsRecordResponse.Data.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .`protocol`(try Cloudflare.DnsRecordsDnsRecordResponse.Data.ProtocolValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .digest(try Cloudflare.DnsRecordsDnsRecordResponse.Data.Digest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .data(try Cloudflare.Data.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .altitude(try Cloudflare.DnsRecordsDnsRecordResponse.Data.Altitude.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .order(try Cloudflare.DnsRecordsDnsRecordResponse.Data.Order.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .data2(try Cloudflare.Data2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .port(try Cloudflare.DnsRecordsDnsRecordResponse.Data.Port.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .fingerprint(try Cloudflare.DnsRecordsDnsRecordResponse.Data.Fingerprint.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .object2(try Cloudflare.DnsRecordsDnsRecordResponse.Data.Object2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .tag(let value): try Cloudflare.DnsRecordsDnsRecordResponse.Data.Tag.coder.json(value)
                case .object(let value): try Cloudflare.DnsRecordsDnsRecordResponse.Data.Object.coder.json(value)
                case .`protocol`(let value): try Cloudflare.DnsRecordsDnsRecordResponse.Data.ProtocolValue.coder.json(value)
                case .digest(let value): try Cloudflare.DnsRecordsDnsRecordResponse.Data.Digest.coder.json(value)
                case .data(let value): try Cloudflare.Data.coder.json(value)
                case .altitude(let value): try Cloudflare.DnsRecordsDnsRecordResponse.Data.Altitude.coder.json(value)
                case .order(let value): try Cloudflare.DnsRecordsDnsRecordResponse.Data.Order.coder.json(value)
                case .data2(let value): try Cloudflare.Data2.coder.json(value)
                case .port(let value): try Cloudflare.DnsRecordsDnsRecordResponse.Data.Port.coder.json(value)
                case .fingerprint(let value): try Cloudflare.DnsRecordsDnsRecordResponse.Data.Fingerprint.coder.json(value)
                case .object2(let value): try Cloudflare.DnsRecordsDnsRecordResponse.Data.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.DnsRecordsDnsRecordResponse.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tag: Hashable, Sendable, JSON.Coded {
        public var flags: Int64?
        public var tag: String?
        public var value: String?

        public init(flags: Int64? = nil, tag: String? = nil, value: String? = nil) {
            self.flags = flags
            self.tag = tag
            self.value = value
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordResponse.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var algorithm: Int64?
        public var certificate: String?
        public var keyTag: Int64?
        public var type: Int64?

        public init(algorithm: Int64? = nil, certificate: String? = nil, keyTag: Int64? = nil, type: Int64? = nil) {
            self.algorithm = algorithm
            self.certificate = certificate
            self.keyTag = keyTag
            self.type = type
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordResponse.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtocolValue: Hashable, Sendable, JSON.Coded {
        public var algorithm: Int64?
        public var flags: Int64?
        public var `protocol`: Int64?
        public var publicKey: String?

        public init(algorithm: Int64? = nil, flags: Int64? = nil, protocol: Int64? = nil, publicKey: String? = nil) {
            self.algorithm = algorithm
            self.flags = flags
            self.`protocol` = `protocol`
            self.publicKey = publicKey
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordResponse.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Digest: Hashable, Sendable, JSON.Coded {
        public var algorithm: Int64?
        public var digest: String?
        public var digestType: Int64?
        public var keyTag: Int64?

        public init(algorithm: Int64? = nil, digest: String? = nil, digestType: Int64? = nil, keyTag: Int64? = nil) {
            self.algorithm = algorithm
            self.digest = digest
            self.digestType = digestType
            self.keyTag = keyTag
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordResponse.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Altitude: Hashable, Sendable, JSON.Coded {
        public var altitude: Double?
        public var latDegrees: Int64?
        public var latDirection: Cloudflare.DnsRecordsDnsRecordResponse.Data.Altitude.LatDirection?
        public var latMinutes: Int64?
        public var latSeconds: Double?
        public var longDegrees: Int64?
        public var longDirection: Cloudflare.DnsRecordsDnsRecordResponse.Data.Altitude.LongDirection?
        public var longMinutes: Int64?
        public var longSeconds: Double?
        public var precisionHorz: Double?
        public var precisionVert: Double?
        public var size: Int64?

        public init(
            altitude: Double? = nil,
            latDegrees: Int64? = nil,
            latDirection: Cloudflare.DnsRecordsDnsRecordResponse.Data.Altitude.LatDirection? = nil,
            latMinutes: Int64? = nil,
            latSeconds: Double? = nil,
            longDegrees: Int64? = nil,
            longDirection: Cloudflare.DnsRecordsDnsRecordResponse.Data.Altitude.LongDirection? = nil,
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

extension Cloudflare.DnsRecordsDnsRecordResponse.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Order: Hashable, Sendable, JSON.Coded {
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

extension Cloudflare.DnsRecordsDnsRecordResponse.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Port: Hashable, Sendable, JSON.Coded {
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

extension Cloudflare.DnsRecordsDnsRecordResponse.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fingerprint: Hashable, Sendable, JSON.Coded {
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

extension Cloudflare.DnsRecordsDnsRecordResponse.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var target: String?
        public var weight: Int64?

        public init(target: String? = nil, weight: Int64? = nil) {
            self.target = target
            self.weight = weight
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var deadGlue: Bool?
        public var isGlue: Bool?
        public var shadowedBy: [String]?
        public var shadowedRecordsCount: Int64?

        public init(deadGlue: Bool? = nil, isGlue: Bool? = nil, shadowedBy: [String]? = nil, shadowedRecordsCount: Int64? = nil) {
            self.deadGlue = deadGlue
            self.isGlue = isGlue
            self.shadowedBy = shadowedBy
            self.shadowedRecordsCount = shadowedRecordsCount
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordResponse {
    public enum Settings: Hashable, Sendable, JSON.Coded {
        indirect case dnsRecordsSettings(Cloudflare.DnsRecordsSettings)
        indirect case flattenCname(Cloudflare.DnsRecordsDnsRecordResponse.Settings.FlattenCname)
        case other(JSON)
    }
}

extension Cloudflare.DnsRecordsDnsRecordResponse {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case ipv4(Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>)
        indirect case ipv6(Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>)
        indirect case text(String)
        indirect case hostname(Coder::Coder.Text<Domain::Domain>)
        indirect case text2(String)
        indirect case text3(String)
        indirect case text4(String)
        indirect case text5(String)
        indirect case text6(String)
        case other(JSON)
    }
}

extension Cloudflare.DnsRecordsDnsRecordResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case aaaa
        case cname
        case mx
        case ns
        case openpgpkey
        case ptr
        case txt
        case caa
        case cert
        case dnskey
        case ds
        case https
        case loc
        case naptr
        case smimea
        case srv
        case sshfp
        case svcb
        case tlsa
        case uri
        case other(String)
    }
}

extension Cloudflare.DnsRecordsDnsRecordResponse {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case tag(Cloudflare.DnsRecordsDnsRecordResponse.Data.Tag)
        indirect case object(Cloudflare.DnsRecordsDnsRecordResponse.Data.Object)
        indirect case `protocol`(Cloudflare.DnsRecordsDnsRecordResponse.Data.ProtocolValue)
        indirect case digest(Cloudflare.DnsRecordsDnsRecordResponse.Data.Digest)
        indirect case data(Cloudflare.Data)
        indirect case altitude(Cloudflare.DnsRecordsDnsRecordResponse.Data.Altitude)
        indirect case order(Cloudflare.DnsRecordsDnsRecordResponse.Data.Order)
        indirect case data2(Cloudflare.Data2)
        indirect case port(Cloudflare.DnsRecordsDnsRecordResponse.Data.Port)
        indirect case fingerprint(Cloudflare.DnsRecordsDnsRecordResponse.Data.Fingerprint)
        indirect case object2(Cloudflare.DnsRecordsDnsRecordResponse.Data.Object2)
        case other(JSON)
    }
}
