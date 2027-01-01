public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts32.Radar.Ct {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timeseries: Timeseries.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesReply
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Timeseries: HTTP.Interface {}

extension CloudflareContracts32.Radar.Ct.Timeseries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/ct/timeseries"
        HTTP.Query.form(CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Ct.Timeseries {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Ct.Timeseries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var ca: [String]?
        @Named("caOwner")
        public var caOwner: [String]?
        public var duration: [CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.Duration]?
        @Named("entryType")
        public var entryType: [CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.EntryType]?
        @Named("expirationStatus")
        public var expirationStatus: [CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.ExpirationStatus]?
        @Named("hasIps")
        public var hasIps: [Bool]?
        @Named("hasWildcards")
        public var hasWildcards: [Bool]?
        public var log: [String]?
        @Named("logApi")
        public var logApi: [CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.LogApi]?
        @Named("logOperator")
        public var logOperator: [String]?
        @Named("publicKeyAlgorithm")
        public var publicKeyAlgorithm: [CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.PublicKeyAlgorithm]?
        @Named("signatureAlgorithm")
        public var signatureAlgorithm: [CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.SignatureAlgorithm]?
        public var tld: [String]?
        @Named("validationLevel")
        public var validationLevel: [CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.ValidationLevel]?
        @Named("uniqueEntries")
        public var uniqueEntries: [CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.UniqueEntries]?
        public var format: CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            ca: [String]? = nil,
            caOwner: [String]? = nil,
            duration: [CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.Duration]? = nil,
            entryType: [CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.EntryType]? = nil,
            expirationStatus: [CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.ExpirationStatus]? = nil,
            hasIps: [Bool]? = nil,
            hasWildcards: [Bool]? = nil,
            log: [String]? = nil,
            logApi: [CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.LogApi]? = nil,
            logOperator: [String]? = nil,
            publicKeyAlgorithm: [CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.PublicKeyAlgorithm]? = nil,
            signatureAlgorithm: [CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.SignatureAlgorithm]? = nil,
            tld: [String]? = nil,
            validationLevel: [CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.ValidationLevel]? = nil,
            uniqueEntries: [CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.UniqueEntries]? = nil,
            format: CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.ca = ca
            self.caOwner = caOwner
            self.duration = duration
            self.entryType = entryType
            self.expirationStatus = expirationStatus
            self.hasIps = hasIps
            self.hasWildcards = hasWildcards
            self.log = log
            self.logApi = logApi
            self.logOperator = logOperator
            self.publicKeyAlgorithm = publicKeyAlgorithm
            self.signatureAlgorithm = signatureAlgorithm
            self.tld = tld
            self.validationLevel = validationLevel
            self.uniqueEntries = uniqueEntries
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.Duration {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.EntryType {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.ExpirationStatus {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.LogApi {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.PublicKeyAlgorithm {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.SignatureAlgorithm {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.ValidationLevel {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.UniqueEntries {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery {
    public enum Duration: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lte3D = "LTE_3D"
        case gt3DLte7D = "GT_3D_LTE_7D"
        case gt7DLte10D = "GT_7D_LTE_10D"
        case gt10DLte47D = "GT_10D_LTE_47D"
        case gt47DLte100D = "GT_47D_LTE_100D"
        case gt100DLte200D = "GT_100D_LTE_200D"
        case gt200D = "GT_200D"
    }
}

extension CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery {
    public enum EntryType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case precertificate = "PRECERTIFICATE"
        case certificate = "CERTIFICATE"
    }
}

extension CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery {
    public enum ExpirationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case expired = "EXPIRED"
        case valid = "VALID"
    }
}

extension CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery {
    public enum LogApi: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case rfc6962 = "RFC6962"
        case `static` = "STATIC"
    }
}

extension CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery {
    public enum PublicKeyAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dsa = "DSA"
        case ecdsa = "ECDSA"
        case rsa = "RSA"
    }
}

extension CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery {
    public enum SignatureAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dsaSha1 = "DSA_SHA_1"
        case dsaSha256 = "DSA_SHA_256"
        case ecdsaSha1 = "ECDSA_SHA_1"
        case ecdsaSha256 = "ECDSA_SHA_256"
        case ecdsaSha384 = "ECDSA_SHA_384"
        case ecdsaSha512 = "ECDSA_SHA_512"
        case pssSha256 = "PSS_SHA_256"
        case pssSha384 = "PSS_SHA_384"
        case pssSha512 = "PSS_SHA_512"
        case rsaMd2 = "RSA_MD2"
        case rsaMd5 = "RSA_MD5"
        case rsaSha1 = "RSA_SHA_1"
        case rsaSha256 = "RSA_SHA_256"
        case rsaSha384 = "RSA_SHA_384"
        case rsaSha512 = "RSA_SHA_512"
    }
}

extension CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery {
    public enum ValidationLevel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case domain = "DOMAIN"
        case organization = "ORGANIZATION"
        case extended = "EXTENDED"
    }
}

extension CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery {
    public enum UniqueEntries: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension CloudflareContracts32.Radar.Ct.Timeseries.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Ct {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeseriesGroups: TimeseriesGroups.Interface, Sendable {
        public protocol Interface {
            func get(
                dimension: String,
                _ query: CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups: HTTP.Interface {}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/ct/timeseries_groups"
        \.dimension
        HTTP.Query.form(CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var ca: [String]?
        @Named("caOwner")
        public var caOwner: [String]?
        public var duration: [CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.Duration]?
        @Named("entryType")
        public var entryType: [CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.EntryType]?
        @Named("expirationStatus")
        public var expirationStatus: [CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.ExpirationStatus]?
        @Named("hasIps")
        public var hasIps: [Bool]?
        @Named("hasWildcards")
        public var hasWildcards: [Bool]?
        public var log: [String]?
        @Named("logApi")
        public var logApi: [CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.LogApi]?
        @Named("logOperator")
        public var logOperator: [String]?
        @Named("publicKeyAlgorithm")
        public var publicKeyAlgorithm: [CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.PublicKeyAlgorithm]?
        @Named("signatureAlgorithm")
        public var signatureAlgorithm: [CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.SignatureAlgorithm]?
        @Named("validationLevel")
        public var validationLevel: [CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.ValidationLevel]?
        public var tld: [String]?
        public var normalization: CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.Normalization?
        @Named("uniqueEntries")
        public var uniqueEntries: [CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.UniqueEntries]?
        public var format: CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            limitPerGroup: Int64? = nil,
            ca: [String]? = nil,
            caOwner: [String]? = nil,
            duration: [CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.Duration]? = nil,
            entryType: [CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.EntryType]? = nil,
            expirationStatus: [CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.ExpirationStatus]? = nil,
            hasIps: [Bool]? = nil,
            hasWildcards: [Bool]? = nil,
            log: [String]? = nil,
            logApi: [CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.LogApi]? = nil,
            logOperator: [String]? = nil,
            publicKeyAlgorithm: [CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.PublicKeyAlgorithm]? = nil,
            signatureAlgorithm: [CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.SignatureAlgorithm]? = nil,
            validationLevel: [CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.ValidationLevel]? = nil,
            tld: [String]? = nil,
            normalization: CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.Normalization? = nil,
            uniqueEntries: [CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.UniqueEntries]? = nil,
            format: CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.limitPerGroup = limitPerGroup
            self.ca = ca
            self.caOwner = caOwner
            self.duration = duration
            self.entryType = entryType
            self.expirationStatus = expirationStatus
            self.hasIps = hasIps
            self.hasWildcards = hasWildcards
            self.log = log
            self.logApi = logApi
            self.logOperator = logOperator
            self.publicKeyAlgorithm = publicKeyAlgorithm
            self.signatureAlgorithm = signatureAlgorithm
            self.validationLevel = validationLevel
            self.tld = tld
            self.normalization = normalization
            self.uniqueEntries = uniqueEntries
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.Duration {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.EntryType {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.ExpirationStatus {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.LogApi {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.PublicKeyAlgorithm {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.SignatureAlgorithm {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.ValidationLevel {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.UniqueEntries {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery {
    public enum Duration: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lte3D = "LTE_3D"
        case gt3DLte7D = "GT_3D_LTE_7D"
        case gt7DLte10D = "GT_7D_LTE_10D"
        case gt10DLte47D = "GT_10D_LTE_47D"
        case gt47DLte100D = "GT_47D_LTE_100D"
        case gt100DLte200D = "GT_100D_LTE_200D"
        case gt200D = "GT_200D"
    }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery {
    public enum EntryType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case precertificate = "PRECERTIFICATE"
        case certificate = "CERTIFICATE"
    }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery {
    public enum ExpirationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case expired = "EXPIRED"
        case valid = "VALID"
    }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery {
    public enum LogApi: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case rfc6962 = "RFC6962"
        case `static` = "STATIC"
    }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery {
    public enum PublicKeyAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dsa = "DSA"
        case ecdsa = "ECDSA"
        case rsa = "RSA"
    }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery {
    public enum SignatureAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dsaSha1 = "DSA_SHA_1"
        case dsaSha256 = "DSA_SHA_256"
        case ecdsaSha1 = "ECDSA_SHA_1"
        case ecdsaSha256 = "ECDSA_SHA_256"
        case ecdsaSha384 = "ECDSA_SHA_384"
        case ecdsaSha512 = "ECDSA_SHA_512"
        case pssSha256 = "PSS_SHA_256"
        case pssSha384 = "PSS_SHA_384"
        case pssSha512 = "PSS_SHA_512"
        case rsaMd2 = "RSA_MD2"
        case rsaMd5 = "RSA_MD5"
        case rsaSha1 = "RSA_SHA_1"
        case rsaSha256 = "RSA_SHA_256"
        case rsaSha384 = "RSA_SHA_384"
        case rsaSha512 = "RSA_SHA_512"
    }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery {
    public enum ValidationLevel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case domain = "DOMAIN"
        case organization = "ORGANIZATION"
        case extended = "EXTENDED"
    }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case rawValues = "RAW_VALUES"
        case percentage = "PERCENTAGE"
    }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery {
    public enum UniqueEntries: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0 {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["gt_31d_lte_91d", "gt_121d", "lte_3d", "gt_91d_lte_121d", "gt_16d_lte_31d", "gt_3d_lte_16d"]) {
                    return .gt121D(try CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0.Gt121D.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["domain", "organization", "unknown", "extended"]) {
                    return .domain(try CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0.Domain.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["RSA", "ECDSA", "DSA"]) {
                    return .dsa(try CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0.Dsa.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["rfc6962", "static"]) {
                    return .rfc6962(try CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0.Rfc6962.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["CERTIFICATE", "PRECERTIFICATE"]) {
                    return .certificate(try CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0.Certificate.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["VALID", "EXPIRED"]) {
                    return .expired(try CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0.Expired.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["POSITIVE", "NEGATIVE"]) {
                    return .negative(try CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0.Negative.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["timestamps"]) {
                    return .timestamps(try CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0.Timestamps.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .timestamps(let value): try CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0.Timestamps.coder.json(value)
                case .rfc6962(let value): try CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0.Rfc6962.coder.json(value)
                case .gt121D(let value): try CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0.Gt121D.coder.json(value)
                case .certificate(let value): try CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0.Certificate.coder.json(value)
                case .expired(let value): try CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0.Expired.coder.json(value)
                case .negative(let value): try CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0.Negative.coder.json(value)
                case .dsa(let value): try CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0.Dsa.coder.json(value)
                case .domain(let value): try CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0.Domain.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Timestamps: Hashable, Sendable, JSON.Coded {
        public var timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]
        @Rest
        public var additional: [String: [String]]

        public init(timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>], additional: [String: [String]] = [:]) {
            self.timestamps = timestamps
            self.additional = additional
        }
    }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rfc6962: Hashable, Sendable, JSON.Coded {
        public var rfc6962: [String]
        public var `static`: [String]

        public init(rfc6962: [String], static: [String]) {
            self.rfc6962 = rfc6962
            self.`static` = `static`
        }
    }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gt121D: Hashable, Sendable, JSON.Coded {
        @Named("gt_121d")
        public var gt121D: [String]
        @Named("gt_16d_lte_31d")
        public var gt16DLte31D: [String]
        @Named("gt_31d_lte_91d")
        public var gt31DLte91D: [String]
        @Named("gt_3d_lte_16d")
        public var gt3DLte16D: [String]
        @Named("gt_91d_lte_121d")
        public var gt91DLte121D: [String]
        @Named("lte_3d")
        public var lte3D: [String]

        public init(gt121D: [String], gt16DLte31D: [String], gt31DLte91D: [String], gt3DLte16D: [String], gt91DLte121D: [String], lte3D: [String]) {
            self.gt121D = gt121D
            self.gt16DLte31D = gt16DLte31D
            self.gt31DLte91D = gt31DLte91D
            self.gt3DLte16D = gt3DLte16D
            self.gt91DLte121D = gt91DLte121D
            self.lte3D = lte3D
        }
    }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Certificate: Hashable, Sendable, JSON.Coded {
        @Named("CERTIFICATE")
        public var certificate: [String]
        @Named("PRECERTIFICATE")
        public var precertificate: [String]

        public init(certificate: [String], precertificate: [String]) {
            self.certificate = certificate
            self.precertificate = precertificate
        }
    }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Expired: Hashable, Sendable, JSON.Coded {
        @Named("EXPIRED")
        public var expired: [String]
        @Named("VALID")
        public var valid: [String]

        public init(expired: [String], valid: [String]) {
            self.expired = expired
            self.valid = valid
        }
    }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Negative: Hashable, Sendable, JSON.Coded {
        @Named("NEGATIVE")
        public var negative: [String]
        @Named("POSITIVE")
        public var positive: [String]

        public init(negative: [String], positive: [String]) {
            self.negative = negative
            self.positive = positive
        }
    }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dsa: Hashable, Sendable, JSON.Coded {
        @Named("DSA")
        public var dsa: [String]
        @Named("ECDSA")
        public var ecdsa: [String]
        @Named("RSA")
        public var rsa: [String]

        public init(dsa: [String], ecdsa: [String], rsa: [String]) {
            self.dsa = dsa
            self.ecdsa = ecdsa
            self.rsa = rsa
        }
    }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domain: Hashable, Sendable, JSON.Coded {
        public var domain: [String]
        public var extended: [String]
        public var organization: [String]
        public var unknown: [String]

        public init(domain: [String], extended: [String], organization: [String], unknown: [String]) {
            self.domain = domain
            self.extended = extended
            self.organization = organization
            self.unknown = unknown
        }
    }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result {
    public enum Serie0: Hashable, Sendable, JSON.Coded {
        indirect case timestamps(CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0.Timestamps)
        indirect case rfc6962(CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0.Rfc6962)
        indirect case gt121D(CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0.Gt121D)
        indirect case certificate(CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0.Certificate)
        indirect case expired(CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0.Expired)
        indirect case negative(CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0.Negative)
        indirect case dsa(CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0.Dsa)
        indirect case domain(CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0.Domain)
        case other(JSON)
    }
}

extension CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: CloudflareContracts32.Radar.Ct.TimeseriesGroups.Reply.Get.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension CloudflareContracts32.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ct: Ct.Interface, Sendable {
        public protocol Interface {
            var authorities: CloudflareContracts32.Radar.Ct.Authorities { get }
            var logs: CloudflareContracts32.Radar.Ct.Logs { get }
            var summary: CloudflareContracts32.Radar.Ct.Summary { get }
            var timeseries: CloudflareContracts32.Radar.Ct.Timeseries { get }
            var timeseriesGroups: CloudflareContracts32.Radar.Ct.TimeseriesGroups { get }
        }
    }
}

extension CloudflareContracts32.Radar.Ct: HTTP.Interface {}

extension CloudflareContracts32.Radar.Cves {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Capecs: Capecs.Interface, Sendable {
        public protocol Interface {
            func get(capecId: String, _ query: CloudflareContracts32.Radar.Cves.Capecs.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Cves.Capecs.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Capecs: HTTP.Interface {}

extension CloudflareContracts32.Radar.Cves.Capecs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/cves/capecs"
        \.capecId
        HTTP.Query.form(CloudflareContracts32.Radar.Cves.Capecs.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Cves.Capecs.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Cves.Capecs.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Cves.Capecs {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Cves.Capecs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var format: CloudflareContracts32.Radar.Cves.Capecs.Request.GetQuery.Format?

        public init(format: CloudflareContracts32.Radar.Cves.Capecs.Request.GetQuery.Format? = nil) {
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Capecs {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Cves.Capecs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Cves.Capecs.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Cves.Capecs.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Capecs.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Cves.Capecs.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Cves.Capecs.Reply.Get.Result.Capec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionFlow: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var phase: String?
        public var step: Int64?
        public var techniques: [String]?

        public init(description: String? = nil, phase: String? = nil, step: Int64? = nil, techniques: [String]? = nil) {
            self.description = description
            self.phase = phase
            self.step = step
            self.techniques = techniques
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Capecs.Reply.Get.Result.Capec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelatedPatterns: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var nature: String

        public init(id: String, nature: String) {
            self.id = id
            self.nature = nature
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Capecs.Reply.Get.Result.Capec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skills: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var level: String?

        public init(description: String? = nil, level: String? = nil) {
            self.description = description
            self.level = level
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Capecs.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capec: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var status: String
        @Named("alternateTerms")
        public var alternateTerms: [Cloudflare.AlternateTerms]?
        @Named("attackTechniques")
        public var attackTechniques: [Cloudflare.AttackTechniques]?
        public var consequences: [Cloudflare.Consequences]?
        public var description: String?
        public var examples: [String]?
        @Named("executionFlow")
        public var executionFlow: [CloudflareContracts32.Radar.Cves.Capecs.Reply.Get.Result.Capec.ExecutionFlow]?
        @Named("extendedDescription")
        public var extendedDescription: String?
        public var indicators: [String]?
        public var likelihood: String?
        public var mitigations: [String]?
        public var modified: String?
        public var notes: [Cloudflare.Notes]?
        public var prerequisites: [String]?
        public var references: [Cloudflare.References]?
        @Named("relatedPatterns")
        public var relatedPatterns: [CloudflareContracts32.Radar.Cves.Capecs.Reply.Get.Result.Capec.RelatedPatterns]?
        @Named("relatedWeaknesses")
        public var relatedWeaknesses: [String]?
        public var resources: [String]?
        public var severity: String?
        public var skills: [CloudflareContracts32.Radar.Cves.Capecs.Reply.Get.Result.Capec.Skills]?
        public var submitted: String?
        @Named("taxonomyMappings")
        public var taxonomyMappings: [Cloudflare.TaxonomyMappings]?

        public init(
            id: String,
            name: String,
            status: String,
            alternateTerms: [Cloudflare.AlternateTerms]? = nil,
            attackTechniques: [Cloudflare.AttackTechniques]? = nil,
            consequences: [Cloudflare.Consequences]? = nil,
            description: String? = nil,
            examples: [String]? = nil,
            executionFlow: [CloudflareContracts32.Radar.Cves.Capecs.Reply.Get.Result.Capec.ExecutionFlow]? = nil,
            extendedDescription: String? = nil,
            indicators: [String]? = nil,
            likelihood: String? = nil,
            mitigations: [String]? = nil,
            modified: String? = nil,
            notes: [Cloudflare.Notes]? = nil,
            prerequisites: [String]? = nil,
            references: [Cloudflare.References]? = nil,
            relatedPatterns: [CloudflareContracts32.Radar.Cves.Capecs.Reply.Get.Result.Capec.RelatedPatterns]? = nil,
            relatedWeaknesses: [String]? = nil,
            resources: [String]? = nil,
            severity: String? = nil,
            skills: [CloudflareContracts32.Radar.Cves.Capecs.Reply.Get.Result.Capec.Skills]? = nil,
            submitted: String? = nil,
            taxonomyMappings: [Cloudflare.TaxonomyMappings]? = nil
        ) {
            self.id = id
            self.name = name
            self.status = status
            self.alternateTerms = alternateTerms
            self.attackTechniques = attackTechniques
            self.consequences = consequences
            self.description = description
            self.examples = examples
            self.executionFlow = executionFlow
            self.extendedDescription = extendedDescription
            self.indicators = indicators
            self.likelihood = likelihood
            self.mitigations = mitigations
            self.modified = modified
            self.notes = notes
            self.prerequisites = prerequisites
            self.references = references
            self.relatedPatterns = relatedPatterns
            self.relatedWeaknesses = relatedWeaknesses
            self.resources = resources
            self.severity = severity
            self.skills = skills
            self.submitted = submitted
            self.taxonomyMappings = taxonomyMappings
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Capecs.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var capec: CloudflareContracts32.Radar.Cves.Capecs.Reply.Get.Result.Capec

        public init(capec: CloudflareContracts32.Radar.Cves.Capecs.Reply.Get.Result.Capec) {
            self.capec = capec
        }
    }
}
