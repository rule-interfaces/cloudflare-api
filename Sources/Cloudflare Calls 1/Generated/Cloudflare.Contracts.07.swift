public import Cloudflare_Contracts_31
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Radar.Attacks.Layer7.Summary {
    public struct ManagedRules: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Summary {
    public var managedRules: Cloudflare.Path.Radar.Attacks.Layer7.Summary.ManagedRules { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Summary.ManagedRules {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery.IpVersion]? = nil,
        httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery.HttpVersion]? = nil,
        httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery.HttpMethod]? = nil,
        mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery.MitigationProduct]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply {
        try await self.contract.radar.attacks.layer7.summary.managedRules.get(
            CloudflareContracts31.Radar.Attacks.Layer7.Summary.ManagedRules.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                httpVersion: httpVersion,
                httpMethod: httpMethod,
                mitigationProduct: mitigationProduct,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Summary {
    public struct MitigationProduct: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Summary {
    public var mitigationProduct: Cloudflare.Path.Radar.Attacks.Layer7.Summary.MitigationProduct { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Summary.MitigationProduct {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Request.GetQuery.IpVersion]? = nil,
        httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Request.GetQuery.HttpVersion]? = nil,
        httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Request.GetQuery.HttpMethod]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply {
        try await self.contract.radar.attacks.layer7.summary.mitigationProduct.get(
            CloudflareContracts31.Radar.Attacks.Layer7.Summary.MitigationProduct.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                httpVersion: httpVersion,
                httpMethod: httpMethod,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Summary {
    public struct Vertical: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Summary {
    public var vertical: Cloudflare.Path.Radar.Attacks.Layer7.Summary.Vertical { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Summary.Vertical {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery.IpVersion]? = nil,
        httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery.HttpVersion]? = nil,
        httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery.HttpMethod]? = nil,
        mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery.MitigationProduct]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply {
        try await self.contract.radar.attacks.layer7.summary.vertical.get(
            CloudflareContracts31.Radar.Attacks.Layer7.Summary.Vertical.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                httpVersion: httpVersion,
                httpMethod: httpMethod,
                mitigationProduct: mitigationProduct,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Summary {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Summary {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Attacks.Layer7.Summary.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Summary.Item {
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        asCategory: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery.AsCategory]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery.IpVersion]? = nil,
        httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery.HttpVersion]? = nil,
        httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery.HttpMethod]? = nil,
        mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery.MitigationProduct]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112SummaryReply {
        try await self.contract.radar.attacks.layer7.summary.get(
            dimension: self.dimension,
            CloudflareContracts31.Radar.Attacks.Layer7.Summary.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                asCategory: asCategory,
                ipVersion: ipVersion,
                httpVersion: httpVersion,
                httpMethod: httpMethod,
                mitigationProduct: mitigationProduct,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7 {
    public struct Timeseries: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7 {
    public var timeseries: Cloudflare.Path.Radar.Attacks.Layer7.Timeseries { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.Timeseries {
    public func get(
        aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        normalization: CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.Normalization? = nil,
        asCategory: [CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.AsCategory]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.IpVersion]? = nil,
        httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.HttpVersion]? = nil,
        httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.HttpMethod]? = nil,
        mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.MitigationProduct]? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer7TimeseriesReply {
        try await self.contract.radar.attacks.layer7.timeseries.get(
            CloudflareContracts31.Radar.Attacks.Layer7.Timeseries.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                normalization: normalization,
                asCategory: asCategory,
                ipVersion: ipVersion,
                httpVersion: httpVersion,
                httpMethod: httpMethod,
                mitigationProduct: mitigationProduct,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7 {
    public struct TimeseriesGroups: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7 {
    public var timeseriesGroups: Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups {
    public struct HttpMethod: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups {
    public var httpMethod: Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery.IpVersion]? = nil,
        httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery.HttpVersion]? = nil,
        mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery.MitigationProduct]? = nil,
        normalization: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery.Normalization? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.attacks.layer7.timeseriesGroups.httpMethod.get(
            CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpMethod.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                httpVersion: httpVersion,
                mitigationProduct: mitigationProduct,
                normalization: normalization,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups {
    public struct HttpVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups {
    public var httpVersion: Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery.IpVersion]? = nil,
        httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery.HttpMethod]? = nil,
        mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery.MitigationProduct]? = nil,
        normalization: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery.Normalization? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer7TimeseriesGroupByHttpVersionReply {
        try await self.contract.radar.attacks.layer7.timeseriesGroups.httpVersion.get(
            CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.HttpVersion.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                httpMethod: httpMethod,
                mitigationProduct: mitigationProduct,
                normalization: normalization,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups {
    public struct Industry: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups {
    public var industry: Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups.Industry { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups.Industry {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.IpVersion]? = nil,
        httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.HttpVersion]? = nil,
        httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.HttpMethod]? = nil,
        mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.MitigationProduct]? = nil,
        normalization: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.Normalization? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.attacks.layer7.timeseriesGroups.industry.get(
            CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Industry.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                httpVersion: httpVersion,
                httpMethod: httpMethod,
                mitigationProduct: mitigationProduct,
                normalization: normalization,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups {
    public struct IpVersion: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups {
    public var ipVersion: Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery.HttpVersion]? = nil,
        httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery.HttpMethod]? = nil,
        mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery.MitigationProduct]? = nil,
        normalization: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery.Normalization? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer3TimeseriesGroupByIpVersionReply {
        try await self.contract.radar.attacks.layer7.timeseriesGroups.ipVersion.get(
            CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.IpVersion.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                httpVersion: httpVersion,
                httpMethod: httpMethod,
                mitigationProduct: mitigationProduct,
                normalization: normalization,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups {
    public struct ManagedRules: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups {
    public var managedRules: Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.IpVersion]? = nil,
        httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.HttpVersion]? = nil,
        httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.HttpMethod]? = nil,
        mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.MitigationProduct]? = nil,
        normalization: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.Normalization? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.attacks.layer7.timeseriesGroups.managedRules.get(
            CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.ManagedRules.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                httpVersion: httpVersion,
                httpMethod: httpMethod,
                mitigationProduct: mitigationProduct,
                normalization: normalization,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups {
    public struct MitigationProduct: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups {
    public var mitigationProduct: Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery.IpVersion]? = nil,
        httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery.HttpVersion]? = nil,
        httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery.HttpMethod]? = nil,
        normalization: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery.Normalization? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.attacks.layer7.timeseriesGroups.mitigationProduct.get(
            CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.MitigationProduct.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                httpVersion: httpVersion,
                httpMethod: httpMethod,
                normalization: normalization,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups {
    public struct Vertical: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups {
    public var vertical: Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups.Vertical { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Attacks.Layer7.TimeseriesGroups.Vertical {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        ipVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.IpVersion]? = nil,
        httpVersion: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.HttpVersion]? = nil,
        httpMethod: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.HttpMethod]? = nil,
        mitigationProduct: [CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.MitigationProduct]? = nil,
        normalization: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.Normalization? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.attacks.layer7.timeseriesGroups.vertical.get(
            CloudflareContracts31.Radar.Attacks.Layer7.TimeseriesGroups.Vertical.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                ipVersion: ipVersion,
                httpVersion: httpVersion,
                httpMethod: httpMethod,
                mitigationProduct: mitigationProduct,
                normalization: normalization,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}
