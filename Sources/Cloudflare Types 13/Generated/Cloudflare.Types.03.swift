public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureFindingInstanceResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.PostureFindingInstanceResponse.Errors]
        public var messages: [Cloudflare.PostureFindingInstanceResponse.Messages]
        public var success: Bool
        public var result: Cloudflare.PostureFindingInstance?

        public init(
            errors: [Cloudflare.PostureFindingInstanceResponse.Errors],
            messages: [Cloudflare.PostureFindingInstanceResponse.Messages],
            success: Bool,
            result: Cloudflare.PostureFindingInstance? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.PostureFindingInstanceResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare.PostureFindingInstanceResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PosturePaginatedFindingInstanceList: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.PosturePaginatedFindingInstanceList.Errors]
        public var messages: [Cloudflare.PosturePaginatedFindingInstanceList.Messages]
        public var resultInfo: Cloudflare.PostureResultInfo
        public var success: Bool
        public var result: [Cloudflare.PostureFindingInstance]?

        public init(
            errors: [Cloudflare.PosturePaginatedFindingInstanceList.Errors],
            messages: [Cloudflare.PosturePaginatedFindingInstanceList.Messages],
            resultInfo: Cloudflare.PostureResultInfo,
            success: Bool,
            result: [Cloudflare.PostureFindingInstance]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.PosturePaginatedFindingInstanceList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare.PosturePaginatedFindingInstanceList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PosturePaginatedFindingList: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.PosturePaginatedFindingList.Errors]
        public var messages: [Cloudflare.PosturePaginatedFindingList.Messages]
        public var resultInfo: Cloudflare.PostureResultInfo
        public var success: Bool
        public var result: [Cloudflare.PostureFinding]?

        public init(
            errors: [Cloudflare.PosturePaginatedFindingList.Errors],
            messages: [Cloudflare.PosturePaginatedFindingList.Messages],
            resultInfo: Cloudflare.PostureResultInfo,
            success: Bool,
            result: [Cloudflare.PostureFinding]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.PosturePaginatedFindingList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare.PosturePaginatedFindingList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PosturePaginatedRemediationJobList: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [JSON]
        public var result: [Cloudflare.PostureRemediationJob]
        public var resultInfo: Cloudflare.PosturePaginatedRemediationJobList.ResultInfo
        public var success: Bool

        public init(errors: [JSON], messages: [JSON], result: [Cloudflare.PostureRemediationJob], resultInfo: Cloudflare.PosturePaginatedRemediationJobList.ResultInfo, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare.PosturePaginatedRemediationJobList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var cursor: String?
        public var page: Int64?
        public var perPage: Int64?
        public var totalCount: Int64?

        public init(count: Int64? = nil, cursor: String? = nil, page: Int64? = nil, perPage: Int64? = nil, totalCount: Int64? = nil) {
            self.count = count
            self.cursor = cursor
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureCreateRemediationJobResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [JSON]
        public var result: Cloudflare.PostureCreateRemediationJobResponse.Result
        public var success: Bool

        public init(errors: [JSON], messages: [JSON], result: Cloudflare.PostureCreateRemediationJobResponse.Result, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.PostureCreateRemediationJobResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var created: [Cloudflare.PostureRemediationJob]
        public var failed: [Cloudflare.PostureRemediationJobFailure]

        public init(created: [Cloudflare.PostureRemediationJob], failed: [Cloudflare.PostureRemediationJobFailure]) {
            self.created = created
            self.failed = failed
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesDeviceSettingsResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.TeamsDevicesDeviceSettingsPolicy]
        public let success: Cloudflare.TeamsDevicesDeviceSettingsResponseCollection.Success
        public var resultInfo: Cloudflare.TeamsDevicesResultInfo?

        public init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.TeamsDevicesDeviceSettingsPolicy],
            resultInfo: Cloudflare.TeamsDevicesResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.TeamsDevicesDeviceSettingsPolicy],
            success: Cloudflare.TeamsDevicesDeviceSettingsResponseCollection.Success,
            resultInfo: Cloudflare.TeamsDevicesResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.TeamsDevicesDeviceSettingsResponseCollection.Success {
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

extension Cloudflare.TeamsDevicesDeviceSettingsResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesDefaultDeviceSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.TeamsDevicesDefaultDeviceSettingsPolicy
        public let success: Cloudflare.TeamsDevicesDefaultDeviceSettingsResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.TeamsDevicesDefaultDeviceSettingsPolicy) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.TeamsDevicesDefaultDeviceSettingsPolicy,
            success: Cloudflare.TeamsDevicesDefaultDeviceSettingsResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.TeamsDevicesDefaultDeviceSettingsResponse.Success {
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

extension Cloudflare.TeamsDevicesDefaultDeviceSettingsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesDeviceSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.TeamsDevicesDeviceSettingsPolicy
        public let success: Cloudflare.TeamsDevicesDeviceSettingsResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.TeamsDevicesDeviceSettingsPolicy) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.TeamsDevicesDeviceSettingsPolicy,
            success: Cloudflare.TeamsDevicesDeviceSettingsResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.TeamsDevicesDeviceSettingsResponse.Success {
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

extension Cloudflare.TeamsDevicesDeviceSettingsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.TeamsDevicesDevicePostureRules]
        public let success: Cloudflare.TeamsDevicesResponseCollection.Success
        public var resultInfo: Cloudflare.TeamsDevicesResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.TeamsDevicesDevicePostureRules], resultInfo: Cloudflare.TeamsDevicesResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.TeamsDevicesDevicePostureRules],
            success: Cloudflare.TeamsDevicesResponseCollection.Success,
            resultInfo: Cloudflare.TeamsDevicesResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.TeamsDevicesResponseCollection.Success {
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

extension Cloudflare.TeamsDevicesResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.TeamsDevicesDevicePostureRules
        public let success: Cloudflare.TeamsDevicesSingleResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.TeamsDevicesDevicePostureRules) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.TeamsDevicesDevicePostureRules,
            success: Cloudflare.TeamsDevicesSingleResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.TeamsDevicesSingleResponse.Success {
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

extension Cloudflare.TeamsDevicesSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringDeviceStatusOverTimeResult: Hashable, Sendable, JSON.Coded {
        public var overTime: Cloudflare.DigitalExperienceMonitoringDeviceStateOverTime
        public var topNetworks: [Cloudflare.DigitalExperienceMonitoringDeviceStateTopNetworksSummary]

        public init(overTime: Cloudflare.DigitalExperienceMonitoringDeviceStateOverTime, topNetworks: [Cloudflare.DigitalExperienceMonitoringDeviceStateTopNetworksSummary]) {
            self.overTime = overTime
            self.topNetworks = topNetworks
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringDeviceIspsResponse: Hashable, Sendable, JSON.Coded {
        public var isps: [Cloudflare.DigitalExperienceMonitoringDeviceIsp]

        public init(isps: [Cloudflare.DigitalExperienceMonitoringDeviceIsp]) {
            self.isps = isps
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringTestsResponse: Hashable, Sendable, JSON.Coded {
        @Named("overviewMetrics")
        public var overviewMetrics: Cloudflare.DigitalExperienceMonitoringTestsResponse.OverviewMetrics
        public var tests: [Cloudflare.DigitalExperienceMonitoringTestsResponse.Tests]

        public init(overviewMetrics: Cloudflare.DigitalExperienceMonitoringTestsResponse.OverviewMetrics, tests: [Cloudflare.DigitalExperienceMonitoringTestsResponse.Tests]) {
            self.overviewMetrics = overviewMetrics
            self.tests = tests
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTestsResponse.Tests.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "traceroute": .traceroute
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .traceroute: "traceroute"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTestsResponse.Tests {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HttpResults: Hashable, Sendable, JSON.Coded {
        @Named("resourceFetchTime")
        public var resourceFetchTime: Cloudflare.DigitalExperienceMonitoringTimingAggregates

        public init(resourceFetchTime: Cloudflare.DigitalExperienceMonitoringTimingAggregates) {
            self.resourceFetchTime = resourceFetchTime
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTestsResponse.Tests {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HttpResultsByColo: Hashable, Sendable, JSON.Coded {
        public var colo: String
        @Named("resourceFetchTime")
        public var resourceFetchTime: Cloudflare.DigitalExperienceMonitoringTimingAggregates

        public init(colo: String, resourceFetchTime: Cloudflare.DigitalExperienceMonitoringTimingAggregates) {
            self.colo = colo
            self.resourceFetchTime = resourceFetchTime
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTestsResponse.Tests {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case traceroute
        case other(String)
    }
}

extension Cloudflare.DigitalExperienceMonitoringTestsResponse.Tests {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TracerouteResults: Hashable, Sendable, JSON.Coded {
        @Named("roundTripTime")
        public var roundTripTime: Cloudflare.DigitalExperienceMonitoringTimingAggregates

        public init(roundTripTime: Cloudflare.DigitalExperienceMonitoringTimingAggregates) {
            self.roundTripTime = roundTripTime
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTestsResponse.Tests {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TracerouteResultsByColo: Hashable, Sendable, JSON.Coded {
        public var colo: String
        @Named("roundTripTime")
        public var roundTripTime: Cloudflare.DigitalExperienceMonitoringTimingAggregates

        public init(colo: String, roundTripTime: Cloudflare.DigitalExperienceMonitoringTimingAggregates) {
            self.colo = colo
            self.roundTripTime = roundTripTime
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTestsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OverviewMetrics: Hashable, Sendable, JSON.Coded {
        @Named("testsTotal")
        public var testsTotal: Int64
        @Named("avgHttpAvailabilityPct")
        public var avgHttpAvailabilityPct: Double?
        @Named("avgTracerouteAvailabilityPct")
        public var avgTracerouteAvailabilityPct: Double?

        public init(testsTotal: Int64, avgHttpAvailabilityPct: Double? = nil, avgTracerouteAvailabilityPct: Double? = nil) {
            self.testsTotal = testsTotal
            self.avgHttpAvailabilityPct = avgHttpAvailabilityPct
            self.avgTracerouteAvailabilityPct = avgTracerouteAvailabilityPct
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTestsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tests: Hashable, Sendable, JSON.Coded {
        public var created: String
        public var description: String
        public var enabled: Bool
        public var host: String
        public var id: String
        public var interval: String
        public var kind: Cloudflare.DigitalExperienceMonitoringTestsResponse.Tests.Kind
        public var name: String
        public var updated: String
        @Named("httpResults")
        public var httpResults: Cloudflare.DigitalExperienceMonitoringTestsResponse.Tests.HttpResults?
        @Named("httpResultsByColo")
        public var httpResultsByColo: [Cloudflare.DigitalExperienceMonitoringTestsResponse.Tests.HttpResultsByColo]?
        public var method: String?
        public var targetPolicies: [Cloudflare.TargetPolicies]?
        public var targeted: Bool?
        @Named("tracerouteResults")
        public var tracerouteResults: Cloudflare.DigitalExperienceMonitoringTestsResponse.Tests.TracerouteResults?
        @Named("tracerouteResultsByColo")
        public var tracerouteResultsByColo: [Cloudflare.DigitalExperienceMonitoringTestsResponse.Tests.TracerouteResultsByColo]?

        public init(
            created: String,
            description: String,
            enabled: Bool,
            host: String,
            id: String,
            interval: String,
            kind: Cloudflare.DigitalExperienceMonitoringTestsResponse.Tests.Kind,
            name: String,
            updated: String,
            httpResults: Cloudflare.DigitalExperienceMonitoringTestsResponse.Tests.HttpResults? = nil,
            httpResultsByColo: [Cloudflare.DigitalExperienceMonitoringTestsResponse.Tests.HttpResultsByColo]? = nil,
            method: String? = nil,
            targetPolicies: [Cloudflare.TargetPolicies]? = nil,
            targeted: Bool? = nil,
            tracerouteResults: Cloudflare.DigitalExperienceMonitoringTestsResponse.Tests.TracerouteResults? = nil,
            tracerouteResultsByColo: [Cloudflare.DigitalExperienceMonitoringTestsResponse.Tests.TracerouteResultsByColo]? = nil
        ) {
            self.created = created
            self.description = description
            self.enabled = enabled
            self.host = host
            self.id = id
            self.interval = interval
            self.kind = kind
            self.name = name
            self.updated = updated
            self.httpResults = httpResults
            self.httpResultsByColo = httpResultsByColo
            self.method = method
            self.targetPolicies = targetPolicies
            self.targeted = targeted
            self.tracerouteResults = tracerouteResults
            self.tracerouteResultsByColo = tracerouteResultsByColo
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSettingsNameserverSetResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsSettingsNameserverSetResponseCollection.Success
        public var resultInfo: Cloudflare.ResultInfo
        public var result: [Cloudflare.DnsSettingsNameserverSetResponse]

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo, result: [Cloudflare.DnsSettingsNameserverSetResponse]) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.DnsSettingsNameserverSetResponseCollection.Success,
            resultInfo: Cloudflare.ResultInfo,
            result: [Cloudflare.DnsSettingsNameserverSetResponse]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.DnsSettingsNameserverSetResponseCollection.Success {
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

extension Cloudflare.DnsSettingsNameserverSetResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSettingsNameserverSetResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsSettingsNameserverSetResponseSingle.Success
        public var result: Cloudflare.DnsSettingsNameserverSetResponse

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DnsSettingsNameserverSetResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.DnsSettingsNameserverSetResponseSingle.Success,
            result: Cloudflare.DnsSettingsNameserverSetResponse
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.DnsSettingsNameserverSetResponseSingle.Success {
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

extension Cloudflare.DnsSettingsNameserverSetResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
