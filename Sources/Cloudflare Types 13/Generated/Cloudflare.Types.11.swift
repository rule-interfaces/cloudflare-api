public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_11
public import Cloudflare_Types_4
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetDnsAs112TimeseriesByDnssecReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetDnsAs112TimeseriesByDnssecReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetDnsAs112TimeseriesByDnssecReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetDnsAs112TimeseriesByDnssecReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary0: Hashable, Sendable, JSON.Coded {
        @Named("NOT_SUPPORTED")
        public var notSupported: String
        @Named("SUPPORTED")
        public var supported: String

        public init(notSupported: String, supported: String) {
            self.notSupported = notSupported
            self.supported = supported
        }
    }
}

extension Cloudflare.RadarGetDnsAs112TimeseriesByDnssecReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta4
        @Named("summary_0")
        public var summary0: Cloudflare.RadarGetDnsAs112TimeseriesByDnssecReply.Result.Summary0

        public init(meta: Cloudflare.Meta4, summary0: Cloudflare.RadarGetDnsAs112TimeseriesByDnssecReply.Result.Summary0) {
            self.meta = meta
            self.summary0 = summary0
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetDnsAs112TimeseriesByIpVersionReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetDnsAs112TimeseriesByIpVersionReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetDnsAs112TimeseriesByIpVersionReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetDnsAs112TimeseriesByIpVersionReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary0: Hashable, Sendable, JSON.Coded {
        @Named("IPv4")
        public var ipv4: String
        @Named("IPv6")
        public var ipv6: String

        public init(ipv4: String, ipv6: String) {
            self.ipv4 = ipv4
            self.ipv6 = ipv6
        }
    }
}

extension Cloudflare.RadarGetDnsAs112TimeseriesByIpVersionReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta4
        @Named("summary_0")
        public var summary0: Cloudflare.RadarGetDnsAs112TimeseriesByIpVersionReply.Result.Summary0

        public init(meta: Cloudflare.Meta4, summary0: Cloudflare.RadarGetDnsAs112TimeseriesByIpVersionReply.Result.Summary0) {
            self.meta = meta
            self.summary0 = summary0
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetDnsAs112TimeseriesByProtocolReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetDnsAs112TimeseriesByProtocolReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetDnsAs112TimeseriesByProtocolReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetDnsAs112TimeseriesByProtocolReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary0: Hashable, Sendable, JSON.Coded {
        @Named("HTTPS")
        public var https: String
        @Named("TCP")
        public var tcp: String
        @Named("TLS")
        public var tls: String
        @Named("UDP")
        public var udp: String

        public init(https: String, tcp: String, tls: String, udp: String) {
            self.https = https
            self.tcp = tcp
            self.tls = tls
            self.udp = udp
        }
    }
}

extension Cloudflare.RadarGetDnsAs112TimeseriesByProtocolReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta4
        @Named("summary_0")
        public var summary0: Cloudflare.RadarGetDnsAs112TimeseriesByProtocolReply.Result.Summary0

        public init(meta: Cloudflare.Meta4, summary0: Cloudflare.RadarGetDnsAs112TimeseriesByProtocolReply.Result.Summary0) {
            self.meta = meta
            self.summary0 = summary0
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetDnsAs112SummaryReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetDnsAs112SummaryReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetDnsAs112SummaryReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetDnsAs112SummaryReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta4
        @Named("summary_0")
        public var summary0: [String: String]

        public init(meta: Cloudflare.Meta4, summary0: [String: String]) {
            self.meta = meta
            self.summary0 = summary0
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetDnsAs112TimeseriesGroupByDnssecReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetDnsAs112TimeseriesGroupByDnssecReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetDnsAs112TimeseriesGroupByDnssecReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetDnsAs112TimeseriesGroupByDnssecReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        @Named("NOT_SUPPORTED")
        public var notSupported: [String]
        @Named("SUPPORTED")
        public var supported: [String]

        public init(notSupported: [String], supported: [String]) {
            self.notSupported = notSupported
            self.supported = supported
        }
    }
}

extension Cloudflare.RadarGetDnsAs112TimeseriesGroupByDnssecReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: Cloudflare.RadarGetDnsAs112TimeseriesGroupByDnssecReply.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: Cloudflare.RadarGetDnsAs112TimeseriesGroupByDnssecReply.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetDnsAs112TimeseriesGroupByIpVersionReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetDnsAs112TimeseriesGroupByIpVersionReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetDnsAs112TimeseriesGroupByIpVersionReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetDnsAs112TimeseriesGroupByIpVersionReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        @Named("IPv4")
        public var ipv4: [String]
        @Named("IPv6")
        public var ipv6: [String]

        public init(ipv4: [String], ipv6: [String]) {
            self.ipv4 = ipv4
            self.ipv6 = ipv6
        }
    }
}

extension Cloudflare.RadarGetDnsAs112TimeseriesGroupByIpVersionReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: Cloudflare.RadarGetDnsAs112TimeseriesGroupByIpVersionReply.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: Cloudflare.RadarGetDnsAs112TimeseriesGroupByIpVersionReply.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetDnsAs112TimeseriesGroupByProtocolReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetDnsAs112TimeseriesGroupByProtocolReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetDnsAs112TimeseriesGroupByProtocolReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetDnsAs112TimeseriesGroupByProtocolReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        @Named("HTTPS")
        public var https: [String]
        @Named("TCP")
        public var tcp: [String]
        @Named("TLS")
        public var tls: [String]
        @Named("UDP")
        public var udp: [String]

        public init(https: [String], tcp: [String], tls: [String], udp: [String]) {
            self.https = https
            self.tcp = tcp
            self.tls = tls
            self.udp = udp
        }
    }
}

extension Cloudflare.RadarGetDnsAs112TimeseriesGroupByProtocolReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: Cloudflare.RadarGetDnsAs112TimeseriesGroupByProtocolReply.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: Cloudflare.RadarGetDnsAs112TimeseriesGroupByProtocolReply.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetDnsAs112TopLocationsReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetDnsAs112TopLocationsReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetDnsAs112TopLocationsReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetDnsAs112TopLocationsReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta6
        @Named("top_0")
        public var top0: [Cloudflare.Annotations3]

        public init(meta: Cloudflare.Meta6, top0: [Cloudflare.Annotations3]) {
            self.meta = meta
            self.top0 = top0
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetAttacksLayer3TimeseriesGroupByIpVersionReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetAttacksLayer3TimeseriesGroupByIpVersionReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetAttacksLayer3TimeseriesGroupByIpVersionReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetAttacksLayer3TimeseriesGroupByIpVersionReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        @Named("IPv4")
        public var ipv4: [String]
        @Named("IPv6")
        public var ipv6: [String]
        public var timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]

        public init(ipv4: [String], ipv6: [String], timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]) {
            self.ipv4 = ipv4
            self.ipv6 = ipv6
            self.timestamps = timestamps
        }
    }
}

extension Cloudflare.RadarGetAttacksLayer3TimeseriesGroupByIpVersionReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: Cloudflare.RadarGetAttacksLayer3TimeseriesGroupByIpVersionReply.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: Cloudflare.RadarGetAttacksLayer3TimeseriesGroupByIpVersionReply.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetAttacksLayer3TopIndustriesReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetAttacksLayer3TopIndustriesReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetAttacksLayer3TopIndustriesReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetAttacksLayer3TopIndustriesReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta6
        @Named("top_0")
        public var top0: [Cloudflare.Attributes]

        public init(meta: Cloudflare.Meta6, top0: [Cloudflare.Attributes]) {
            self.meta = meta
            self.top0 = top0
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetAttacksLayer3TopOriginLocationsReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetAttacksLayer3TopOriginLocationsReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetAttacksLayer3TopOriginLocationsReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetAttacksLayer3TopOriginLocationsReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Top0: Hashable, Sendable, JSON.Coded {
        @Named("originCountryAlpha2")
        public var originCountryAlpha2: String
        @Named("originCountryName")
        public var originCountryName: String
        public var rank: Int64
        public var value: String

        public init(originCountryAlpha2: String, originCountryName: String, rank: Int64, value: String) {
            self.originCountryAlpha2 = originCountryAlpha2
            self.originCountryName = originCountryName
            self.rank = rank
            self.value = value
        }
    }
}

extension Cloudflare.RadarGetAttacksLayer3TopOriginLocationsReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta6
        @Named("top_0")
        public var top0: [Cloudflare.RadarGetAttacksLayer3TopOriginLocationsReply.Result.Top0]

        public init(meta: Cloudflare.Meta6, top0: [Cloudflare.RadarGetAttacksLayer3TopOriginLocationsReply.Result.Top0]) {
            self.meta = meta
            self.top0 = top0
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetAttacksLayer3TopTargetLocationsReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetAttacksLayer3TopTargetLocationsReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetAttacksLayer3TopTargetLocationsReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetAttacksLayer3TopTargetLocationsReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Top0: Hashable, Sendable, JSON.Coded {
        public var rank: Int64
        @Named("targetCountryAlpha2")
        public var targetCountryAlpha2: String
        @Named("targetCountryName")
        public var targetCountryName: String
        public var value: String

        public init(rank: Int64, targetCountryAlpha2: String, targetCountryName: String, value: String) {
            self.rank = rank
            self.targetCountryAlpha2 = targetCountryAlpha2
            self.targetCountryName = targetCountryName
            self.value = value
        }
    }
}

extension Cloudflare.RadarGetAttacksLayer3TopTargetLocationsReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta6
        @Named("top_0")
        public var top0: [Cloudflare.RadarGetAttacksLayer3TopTargetLocationsReply.Result.Top0]

        public init(meta: Cloudflare.Meta6, top0: [Cloudflare.RadarGetAttacksLayer3TopTargetLocationsReply.Result.Top0]) {
            self.meta = meta
            self.top0 = top0
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetAttacksLayer7TimeseriesReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetAttacksLayer7TimeseriesReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetAttacksLayer7TimeseriesReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetAttacksLayer7TimeseriesReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: Cloudflare.Result52

        public init(meta: Cloudflare.Meta5, serie0: Cloudflare.Result52) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetAttacksLayer7TimeseriesGroupByHttpVersionReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetAttacksLayer7TimeseriesGroupByHttpVersionReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetAttacksLayer7TimeseriesGroupByHttpVersionReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetAttacksLayer7TimeseriesGroupByHttpVersionReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        @Named("HTTP/1.x")
        public var http1X: [String]
        @Named("HTTP/2")
        public var http2: [String]
        @Named("HTTP/3")
        public var http3: [String]
        public var timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]

        public init(http1X: [String], http2: [String], http3: [String], timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]) {
            self.http1X = http1X
            self.http2 = http2
            self.http3 = http3
            self.timestamps = timestamps
        }
    }
}

extension Cloudflare.RadarGetAttacksLayer7TimeseriesGroupByHttpVersionReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: Cloudflare.RadarGetAttacksLayer7TimeseriesGroupByHttpVersionReply.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: Cloudflare.RadarGetAttacksLayer7TimeseriesGroupByHttpVersionReply.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetDnsSummaryByCacheHitStatusReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetDnsSummaryByCacheHitStatusReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetDnsSummaryByCacheHitStatusReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetDnsSummaryByCacheHitStatusReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary0: Hashable, Sendable, JSON.Coded {
        @Named("NEGATIVE")
        public var negative: String
        @Named("POSITIVE")
        public var positive: String

        public init(negative: String, positive: String) {
            self.negative = negative
            self.positive = positive
        }
    }
}

extension Cloudflare.RadarGetDnsSummaryByCacheHitStatusReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta4
        @Named("summary_0")
        public var summary0: Cloudflare.RadarGetDnsSummaryByCacheHitStatusReply.Result.Summary0

        public init(meta: Cloudflare.Meta4, summary0: Cloudflare.RadarGetDnsSummaryByCacheHitStatusReply.Result.Summary0) {
            self.meta = meta
            self.summary0 = summary0
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetDnsTimeseriesGroupByCacheHitStatusReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetDnsTimeseriesGroupByCacheHitStatusReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetDnsTimeseriesGroupByCacheHitStatusReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetDnsTimeseriesGroupByCacheHitStatusReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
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

extension Cloudflare.RadarGetDnsTimeseriesGroupByCacheHitStatusReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: Cloudflare.RadarGetDnsTimeseriesGroupByCacheHitStatusReply.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: Cloudflare.RadarGetDnsTimeseriesGroupByCacheHitStatusReply.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetDnsTopAsesReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetDnsTopAsesReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetDnsTopAsesReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetDnsTopAsesReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Top0: Hashable, Sendable, JSON.Coded {
        @Named("clientASN")
        public var clientAsn: Int64
        @Named("clientASName")
        public var clientAsName: String
        public var value: String

        public init(clientAsn: Int64, clientAsName: String, value: String) {
            self.clientAsn = clientAsn
            self.clientAsName = clientAsName
            self.value = value
        }
    }
}

extension Cloudflare.RadarGetDnsTopAsesReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta6
        @Named("top_0")
        public var top0: [Cloudflare.RadarGetDnsTopAsesReply.Result.Top0]

        public init(meta: Cloudflare.Meta6, top0: [Cloudflare.RadarGetDnsTopAsesReply.Result.Top0]) {
            self.meta = meta
            self.top0 = top0
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetEmailRoutingSummaryByArcReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetEmailRoutingSummaryByArcReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetEmailRoutingSummaryByArcReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetEmailRoutingSummaryByArcReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary0: Hashable, Sendable, JSON.Coded {
        @Named("FAIL")
        public var fail: String
        @Named("NONE")
        public var none: String
        @Named("PASS")
        public var pass: String

        public init(fail: String, none: String, pass: String) {
            self.fail = fail
            self.none = none
            self.pass = pass
        }
    }
}

extension Cloudflare.RadarGetEmailRoutingSummaryByArcReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta4
        @Named("summary_0")
        public var summary0: Cloudflare.RadarGetEmailRoutingSummaryByArcReply.Result.Summary0

        public init(meta: Cloudflare.Meta4, summary0: Cloudflare.RadarGetEmailRoutingSummaryByArcReply.Result.Summary0) {
            self.meta = meta
            self.summary0 = summary0
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetEmailRoutingTimeseriesGroupByArcReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        @Named("FAIL")
        public var fail: [String]
        @Named("NONE")
        public var none: [String]
        @Named("PASS")
        public var pass: [String]

        public init(fail: [String], none: [String], pass: [String]) {
            self.fail = fail
            self.none = none
            self.pass = pass
        }
    }
}

extension Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: Cloudflare.RadarGetEmailRoutingTimeseriesGroupByArcReply.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetEmailSecurityTopTldsByMessagesReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetEmailSecurityTopTldsByMessagesReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetEmailSecurityTopTldsByMessagesReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetEmailSecurityTopTldsByMessagesReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Top0: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension Cloudflare.RadarGetEmailSecurityTopTldsByMessagesReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta6
        @Named("top_0")
        public var top0: [Cloudflare.RadarGetEmailSecurityTopTldsByMessagesReply.Result.Top0]

        public init(meta: Cloudflare.Meta6, top0: [Cloudflare.RadarGetEmailSecurityTopTldsByMessagesReply.Result.Top0]) {
            self.meta = meta
            self.top0 = top0
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarGetHttpSummaryByBotClassReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.RadarGetHttpSummaryByBotClassReply.Result
        public var success: Bool

        public init(result: Cloudflare.RadarGetHttpSummaryByBotClassReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RadarGetHttpSummaryByBotClassReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary0: Hashable, Sendable, JSON.Coded {
        public var bot: String
        public var human: String

        public init(bot: String, human: String) {
            self.bot = bot
            self.human = human
        }
    }
}

extension Cloudflare.RadarGetHttpSummaryByBotClassReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta4
        @Named("summary_0")
        public var summary0: Cloudflare.RadarGetHttpSummaryByBotClassReply.Result.Summary0

        public init(meta: Cloudflare.Meta4, summary0: Cloudflare.RadarGetHttpSummaryByBotClassReply.Result.Summary0) {
            self.meta = meta
            self.summary0 = summary0
        }
    }
}
