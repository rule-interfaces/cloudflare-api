public import Cloudflare_Contracts_31
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Radar.Ai.Bots {
    public struct Timeseries: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ai.Bots {
    public var timeseries: Cloudflare.Path.Radar.Ai.Bots.Timeseries { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ai.Bots.Timeseries {
    public func get(
        aggInterval: CloudflareContracts31.Radar.Ai.Bots.Timeseries.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        crawlPurpose: [String]? = nil,
        userAgent: [String]? = nil,
        industry: [String]? = nil,
        vertical: [String]? = nil,
        contentType: [CloudflareContracts31.Radar.Ai.Bots.Timeseries.Request.GetQuery.ContentType]? = nil,
        responseStatus: [String]? = nil,
        responseStatusCategory: [CloudflareContracts31.Radar.Ai.Bots.Timeseries.Request.GetQuery.ResponseStatusCategory]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Ai.Bots.Timeseries.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesReply {
        try await self.contract.radar.ai.bots.timeseries.get(
            CloudflareContracts31.Radar.Ai.Bots.Timeseries.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                crawlPurpose: crawlPurpose,
                userAgent: userAgent,
                industry: industry,
                vertical: vertical,
                contentType: contentType,
                responseStatus: responseStatus,
                responseStatusCategory: responseStatusCategory,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Ai.Bots {
    public struct TimeseriesGroups: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ai.Bots {
    public var timeseriesGroups: Cloudflare.Path.Radar.Ai.Bots.TimeseriesGroups { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ai.Bots.TimeseriesGroups {
    public struct UserAgent: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ai.Bots.TimeseriesGroups {
    public var userAgent: Cloudflare.Path.Radar.Ai.Bots.TimeseriesGroups.UserAgent { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ai.Bots.TimeseriesGroups.UserAgent {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.UserAgent.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.UserAgent.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.ai.bots.timeseriesGroups.userAgent.get(
            CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.UserAgent.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Ai.Bots.TimeseriesGroups {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Ai.Bots.TimeseriesGroups {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Ai.Bots.TimeseriesGroups.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Ai.Bots.TimeseriesGroups.Item {
    public func get(
        aggInterval: CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        crawlPurpose: [String]? = nil,
        userAgent: [String]? = nil,
        industry: [String]? = nil,
        vertical: [String]? = nil,
        contentType: [CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery.ContentType]? = nil,
        responseStatus: [String]? = nil,
        responseStatusCategory: [CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery.ResponseStatusCategory]? = nil,
        limitPerGroup: Int64? = nil,
        normalization: CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery.Normalization? = nil,
        format: CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.ai.bots.timeseriesGroups.get(
            dimension: self.dimension,
            CloudflareContracts31.Radar.Ai.Bots.TimeseriesGroups.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                crawlPurpose: crawlPurpose,
                userAgent: userAgent,
                industry: industry,
                vertical: vertical,
                contentType: contentType,
                responseStatus: responseStatus,
                responseStatusCategory: responseStatusCategory,
                limitPerGroup: limitPerGroup,
                normalization: normalization,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Ai {
    public struct Inference: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ai {
    public var inference: Cloudflare.Path.Radar.Ai.Inference { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ai.Inference {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ai.Inference {
    public var summary: Cloudflare.Path.Radar.Ai.Inference.Summary { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ai.Inference.Summary {
    public struct Model: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ai.Inference.Summary {
    public var model: Cloudflare.Path.Radar.Ai.Inference.Summary.Model { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ai.Inference.Summary.Model {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Ai.Inference.Summary.ModelValue.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply {
        try await self.contract.radar.ai.inference.summary.modelValue.get(
            CloudflareContracts31.Radar.Ai.Inference.Summary.ModelValue.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Ai.Inference.Summary {
    public struct Task: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ai.Inference.Summary {
    public var task: Cloudflare.Path.Radar.Ai.Inference.Summary.Task { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ai.Inference.Summary.Task {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Ai.Inference.Summary.Task.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply {
        try await self.contract.radar.ai.inference.summary.task.get(
            CloudflareContracts31.Radar.Ai.Inference.Summary.Task.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Ai.Inference.Summary {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Ai.Inference.Summary {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Ai.Inference.Summary.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Ai.Inference.Summary.Item {
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Ai.Inference.Summary.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsSummaryByUserAgentReply {
        try await self.contract.radar.ai.inference.summary.get(
            dimension: self.dimension,
            CloudflareContracts31.Radar.Ai.Inference.Summary.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Ai.Inference {
    public struct TimeseriesGroups: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ai.Inference {
    public var timeseriesGroups: Cloudflare.Path.Radar.Ai.Inference.TimeseriesGroups { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ai.Inference.TimeseriesGroups {
    public struct Model: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ai.Inference.TimeseriesGroups {
    public var model: Cloudflare.Path.Radar.Ai.Inference.TimeseriesGroups.Model { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ai.Inference.TimeseriesGroups.Model {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.ModelValue.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.ModelValue.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.ai.inference.timeseriesGroups.modelValue.get(
            CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.ModelValue.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Ai.Inference.TimeseriesGroups {
    public struct Task: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ai.Inference.TimeseriesGroups {
    public var task: Cloudflare.Path.Radar.Ai.Inference.TimeseriesGroups.Task { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ai.Inference.TimeseriesGroups.Task {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        aggInterval: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Task.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        limitPerGroup: Int64? = nil,
        format: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Task.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.ai.inference.timeseriesGroups.task.get(
            CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Task.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                limitPerGroup: limitPerGroup,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Ai.Inference.TimeseriesGroups {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let dimension: String
    }
}

extension Cloudflare.Path.Radar.Ai.Inference.TimeseriesGroups {
    public func callAsFunction(_ dimension: String) -> Cloudflare.Path.Radar.Ai.Inference.TimeseriesGroups.Item { .init(contract: contract, dimension: dimension) }
}

extension Cloudflare.Path.Radar.Ai.Inference.TimeseriesGroups.Item {
    public func get(
        aggInterval: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        asn: [String]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        limitPerGroup: Int64? = nil,
        normalization: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Request.GetQuery.Normalization? = nil,
        format: CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply {
        try await self.contract.radar.ai.inference.timeseriesGroups.get(
            dimension: self.dimension,
            CloudflareContracts31.Radar.Ai.Inference.TimeseriesGroups.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                asn: asn,
                location: location,
                continent: continent,
                limitPerGroup: limitPerGroup,
                normalization: normalization,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Ai {
    public struct MarkdownForAgents: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ai {
    public var markdownForAgents: Cloudflare.Path.Radar.Ai.MarkdownForAgents { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ai.MarkdownForAgents {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ai.MarkdownForAgents {
    public var summary: Cloudflare.Path.Radar.Ai.MarkdownForAgents.Summary { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ai.MarkdownForAgents.Summary {
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        format: CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary.Reply.Get {
        try await self.contract.radar.ai.markdownForAgents.summary.get(
            CloudflareContracts31.Radar.Ai.MarkdownForAgents.Summary.Request.GetQuery(name: name, dateRange: dateRange, dateStart: dateStart, dateEnd: dateEnd, format: format)
        )
    }
}

extension Cloudflare.Path.Radar.Ai.MarkdownForAgents {
    public struct Timeseries: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Ai.MarkdownForAgents {
    public var timeseries: Cloudflare.Path.Radar.Ai.MarkdownForAgents.Timeseries { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Ai.MarkdownForAgents.Timeseries {
    public func get(
        aggInterval: CloudflareContracts31.Radar.Ai.MarkdownForAgents.Timeseries.Request.GetQuery.AggInterval? = nil,
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        format: CloudflareContracts31.Radar.Ai.MarkdownForAgents.Timeseries.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesReply {
        try await self.contract.radar.ai.markdownForAgents.timeseries.get(
            CloudflareContracts31.Radar.Ai.MarkdownForAgents.Timeseries.Request.GetQuery(
                aggInterval: aggInterval,
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar {
    public struct Annotations: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var annotations: Cloudflare.Path.Radar.Annotations { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Annotations {
    public func get(
        limit: Int64? = nil,
        offset: Int64? = nil,
        dateRange: String? = nil,
        dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dataSource: CloudflareContracts31.Radar.Annotations.Request.GetQuery.DataSource? = nil,
        eventType: CloudflareContracts31.Radar.Annotations.Request.GetQuery.EventType? = nil,
        outageType: CloudflareContracts31.Radar.Annotations.Request.GetQuery.OutageType? = nil,
        outageCause: CloudflareContracts31.Radar.Annotations.Request.GetQuery.OutageCause? = nil,
        tags: [CloudflareContracts31.Radar.Annotations.Request.GetQuery.Tags]? = nil,
        query: String? = nil,
        asn: Int64? = nil,
        location: String? = nil,
        geoId: String? = nil,
        origin: String? = nil,
        tld: String? = nil,
        ca: String? = nil,
        log: String? = nil,
        bot: String? = nil,
        format: CloudflareContracts31.Radar.Annotations.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Annotations.Reply.GetQuery {
        try await self.contract.radar.annotations.get(
            CloudflareContracts31.Radar.Annotations.Request.GetQuery(
                limit: limit,
                offset: offset,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                dataSource: dataSource,
                eventType: eventType,
                outageType: outageType,
                outageCause: outageCause,
                tags: tags,
                query: query,
                asn: asn,
                location: location,
                geoId: geoId,
                origin: origin,
                tld: tld,
                ca: ca,
                log: log,
                bot: bot,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Annotations {
    public struct Outages: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Annotations {
    public var outages: Cloudflare.Path.Radar.Annotations.Outages { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Annotations.Outages {
    public func get(
        limit: Int64? = nil,
        offset: Int64? = nil,
        dateRange: String? = nil,
        dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dataSource: CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery.DataSource? = nil,
        outageType: CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery.OutageType? = nil,
        outageCause: CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery.OutageCause? = nil,
        tags: [CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery.Tags]? = nil,
        query: String? = nil,
        asn: Int64? = nil,
        location: String? = nil,
        geoId: String? = nil,
        origin: String? = nil,
        tld: String? = nil,
        ca: String? = nil,
        log: String? = nil,
        bot: String? = nil,
        format: CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Annotations.Outages.Reply.Get {
        try await self.contract.radar.annotations.outages.get(
            CloudflareContracts31.Radar.Annotations.Outages.Request.GetQuery(
                limit: limit,
                offset: offset,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                dataSource: dataSource,
                outageType: outageType,
                outageCause: outageCause,
                tags: tags,
                query: query,
                asn: asn,
                location: location,
                geoId: geoId,
                origin: origin,
                tld: tld,
                ca: ca,
                log: log,
                bot: bot,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.Annotations.Outages {
    public struct Locations: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.Annotations.Outages {
    public var locations: Cloudflare.Path.Radar.Annotations.Outages.Locations { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.Annotations.Outages.Locations {
    public func get(
        limit: Int64? = nil,
        dateRange: String? = nil,
        dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        format: CloudflareContracts31.Radar.Annotations.Outages.Locations.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts31.Radar.Annotations.Outages.Locations.Reply.Get {
        try await self.contract.radar.annotations.outages.locations.get(
            CloudflareContracts31.Radar.Annotations.Outages.Locations.Request.GetQuery(limit: limit, dateRange: dateRange, dateStart: dateStart, dateEnd: dateEnd, format: format)
        )
    }
}

extension Cloudflare.Path.Radar {
    public struct As112: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar {
    public var as112: Cloudflare.Path.Radar.As112 { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.As112 {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.As112 {
    public var summary: Cloudflare.Path.Radar.As112.Summary { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.As112.Summary {
    public struct Dnssec: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.As112.Summary {
    public var dnssec: Cloudflare.Path.Radar.As112.Summary.Dnssec { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.As112.Summary.Dnssec {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        queryType: [CloudflareContracts31.Radar.As112.Summary.Dnssec.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts31.Radar.As112.Summary.Dnssec.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts31.Radar.As112.Summary.Dnssec.Request.GetQuery.ResponseCode]? = nil,
        format: CloudflareContracts31.Radar.As112.Summary.Dnssec.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesByDnssecReply {
        try await self.contract.radar.as112.summary.dnssec.get(
            CloudflareContracts31.Radar.As112.Summary.Dnssec.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                queryType: queryType,
                protocol: `protocol`,
                responseCode: responseCode,
                format: format
            )
        )
    }
}

extension Cloudflare.Path.Radar.As112.Summary {
    public struct Edns: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Radar.As112.Summary {
    public var edns: Cloudflare.Path.Radar.As112.Summary.Edns { .init(contract: contract) }
}

extension Cloudflare.Path.Radar.As112.Summary.Edns {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        name: [String]? = nil,
        dateRange: [String]? = nil,
        dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
        location: [String]? = nil,
        continent: [String]? = nil,
        queryType: [CloudflareContracts31.Radar.As112.Summary.Edns.Request.GetQuery.QueryType]? = nil,
        protocol: [CloudflareContracts31.Radar.As112.Summary.Edns.Request.GetQuery.ProtocolValue]? = nil,
        responseCode: [CloudflareContracts31.Radar.As112.Summary.Edns.Request.GetQuery.ResponseCode]? = nil,
        format: CloudflareContracts31.Radar.As112.Summary.Edns.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112TimeseriesByDnssecReply {
        try await self.contract.radar.as112.summary.edns.get(
            CloudflareContracts31.Radar.As112.Summary.Edns.Request.GetQuery(
                name: name,
                dateRange: dateRange,
                dateStart: dateStart,
                dateEnd: dateEnd,
                location: location,
                continent: continent,
                queryType: queryType,
                protocol: `protocol`,
                responseCode: responseCode,
                format: format
            )
        )
    }
}
