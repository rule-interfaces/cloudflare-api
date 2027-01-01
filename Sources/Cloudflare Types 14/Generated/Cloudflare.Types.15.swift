public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_13
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_9
import Coder_Macros
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnScannerBolaReportV1: Hashable, Sendable, JSON.Coded {
        public var summary: Cloudflare.VulnScannerBolaReportSummary
        public var tests: [Cloudflare.VulnScannerBolaTest]

        public init(summary: Cloudflare.VulnScannerBolaReportSummary, tests: [Cloudflare.VulnScannerBolaTest]) {
            self.summary = summary
            self.tests = tests
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersObservabilityQueryResults: Hashable, Sendable, JSON.Coded {
        public var run: Cloudflare.WorkersObservabilityQueryRun
        public var statistics: Cloudflare.WorkersObservabilityPerformanceInformation
        public var agents: [Cloudflare.WorkersObservabilityQueryResults.Agents]?
        public var calculations: [Cloudflare.Calculations2]?
        public var compare: [Cloudflare.Calculations2]?
        public var distribution: Cloudflare.WorkersObservabilityDistributionResult?
        public var events: Cloudflare.WorkersObservabilityQueryResults.Events?
        public var invocations: [String: [Cloudflare.WorkersObservabilityTelemetryEvent]]?
        public var traces: [Cloudflare.WorkersObservabilityQueryResults.Traces]?

        @inline(never)
        public init(
            run: Cloudflare.WorkersObservabilityQueryRun,
            statistics: Cloudflare.WorkersObservabilityPerformanceInformation,
            agents: [Cloudflare.WorkersObservabilityQueryResults.Agents]? = nil,
            calculations: [Cloudflare.Calculations2]? = nil,
            compare: [Cloudflare.Calculations2]? = nil,
            distribution: Cloudflare.WorkersObservabilityDistributionResult? = nil,
            events: Cloudflare.WorkersObservabilityQueryResults.Events? = nil,
            invocations: [String: [Cloudflare.WorkersObservabilityTelemetryEvent]]? = nil,
            traces: [Cloudflare.WorkersObservabilityQueryResults.Traces]? = nil
        ) {
            self.run = run
            self.statistics = statistics
            self.agents = agents
            self.calculations = calculations
            self.compare = compare
            self.distribution = distribution
            self.events = events
            self.invocations = invocations
            self.traces = traces
        }
    }
}

extension Cloudflare.WorkersObservabilityQueryResults.Agents.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersObservabilityQueryResults.Agents {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case error
        case other(String)
    }
}

extension Cloudflare.WorkersObservabilityQueryResults.Events.Series.Data.Groups {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.WorkersObservabilityQueryResults.Events.Series.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Aggregates: Hashable, Sendable, JSON.Coded {
        @Named("_count")
        public var count: Int64
        @Named("_interval")
        public var interval: Double
        @Named("_firstSeen")
        public var firstSeen: String?
        @Named("_lastSeen")
        public var lastSeen: String?
        public var bin: JSON?

        public init(count: Int64, interval: Double, firstSeen: String? = nil, lastSeen: String? = nil, bin: JSON? = nil) {
            self.count = count
            self.interval = interval
            self.firstSeen = firstSeen
            self.lastSeen = lastSeen
            self.bin = bin
        }
    }
}

extension Cloudflare.WorkersObservabilityQueryResults.Events.Series.Data {
    public enum Groups: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare.WorkersObservabilityQueryResults.Events.Series {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var aggregates: Cloudflare.WorkersObservabilityQueryResults.Events.Series.Data.Aggregates
        public var count: Int64
        public var interval: Double
        @Named("sampleInterval")
        public var sampleInterval: Double
        public var errors: Double?
        public var groups: [String: Cloudflare.WorkersObservabilityQueryResults.Events.Series.Data.Groups]?

        public init(
            aggregates: Cloudflare.WorkersObservabilityQueryResults.Events.Series.Data.Aggregates,
            count: Int64,
            interval: Double,
            sampleInterval: Double,
            errors: Double? = nil,
            groups: [String: Cloudflare.WorkersObservabilityQueryResults.Events.Series.Data.Groups]? = nil
        ) {
            self.aggregates = aggregates
            self.count = count
            self.interval = interval
            self.sampleInterval = sampleInterval
            self.errors = errors
            self.groups = groups
        }
    }
}

extension Cloudflare.WorkersObservabilityQueryResults.Events {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fields: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: String

        public init(key: String, type: String) {
            self.key = key
            self.type = type
        }
    }
}

extension Cloudflare.WorkersObservabilityQueryResults.Events {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Series: Hashable, Sendable, JSON.Coded {
        public var data: [Cloudflare.WorkersObservabilityQueryResults.Events.Series.Data]
        public var time: String

        public init(data: [Cloudflare.WorkersObservabilityQueryResults.Events.Series.Data], time: String) {
            self.data = data
            self.time = time
        }
    }
}

extension Cloudflare.WorkersObservabilityQueryResults {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Agents: Hashable, Sendable, JSON.Coded {
        public var errors: [String]
        public var id: String
        public var models: [String]
        public var providers: [String]
        public var services: [String]
        public var spans: Double
        public var status: Cloudflare.WorkersObservabilityQueryResults.Agents.Status
        @Named("traceDurationMs")
        public var traceDurationMs: Double
        @Named("traceEndMs")
        public var traceEndMs: Double
        @Named("traceId")
        public var traceId: String
        @Named("traceStartMs")
        public var traceStartMs: Double
        @Named("agentId")
        public var agentId: String?
        @Named("agentName")
        public var agentName: String?
        @Named("conversationId")
        public var conversationId: String?
        @Named("inputTokens")
        public var inputTokens: Double?
        @Named("outputTokens")
        public var outputTokens: Double?

        public init(
            errors: [String],
            id: String,
            models: [String],
            providers: [String],
            services: [String],
            spans: Double,
            status: Cloudflare.WorkersObservabilityQueryResults.Agents.Status,
            traceDurationMs: Double,
            traceEndMs: Double,
            traceId: String,
            traceStartMs: Double,
            agentId: String? = nil,
            agentName: String? = nil,
            conversationId: String? = nil,
            inputTokens: Double? = nil,
            outputTokens: Double? = nil
        ) {
            self.errors = errors
            self.id = id
            self.models = models
            self.providers = providers
            self.services = services
            self.spans = spans
            self.status = status
            self.traceDurationMs = traceDurationMs
            self.traceEndMs = traceEndMs
            self.traceId = traceId
            self.traceStartMs = traceStartMs
            self.agentId = agentId
            self.agentName = agentName
            self.conversationId = conversationId
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
        }
    }
}

extension Cloudflare.WorkersObservabilityQueryResults {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Events: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var events: [Cloudflare.WorkersObservabilityTelemetryEvent]?
        public var fields: [Cloudflare.WorkersObservabilityQueryResults.Events.Fields]?
        public var series: [Cloudflare.WorkersObservabilityQueryResults.Events.Series]?

        public init(
            count: Int64? = nil,
            events: [Cloudflare.WorkersObservabilityTelemetryEvent]? = nil,
            fields: [Cloudflare.WorkersObservabilityQueryResults.Events.Fields]? = nil,
            series: [Cloudflare.WorkersObservabilityQueryResults.Events.Series]? = nil
        ) {
            self.count = count
            self.events = events
            self.fields = fields
            self.series = series
        }
    }
}

extension Cloudflare.WorkersObservabilityQueryResults {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Traces: Hashable, Sendable, JSON.Coded {
        @Named("rootSpanName")
        public var rootSpanName: String
        @Named("rootTransactionName")
        public var rootTransactionName: String
        public var service: [String]
        public var spans: Double
        @Named("traceDurationMs")
        public var traceDurationMs: Double
        @Named("traceEndMs")
        public var traceEndMs: Double
        @Named("traceId")
        public var traceId: String
        @Named("traceStartMs")
        public var traceStartMs: Double
        public var errors: [String]?

        public init(
            rootSpanName: String,
            rootTransactionName: String,
            service: [String],
            spans: Double,
            traceDurationMs: Double,
            traceEndMs: Double,
            traceId: String,
            traceStartMs: Double,
            errors: [String]? = nil
        ) {
            self.rootSpanName = rootSpanName
            self.rootTransactionName = rootTransactionName
            self.service = service
            self.spans = spans
            self.traceDurationMs = traceDurationMs
            self.traceEndMs = traceEndMs
            self.traceId = traceId
            self.traceStartMs = traceStartMs
            self.errors = errors
        }
    }
}
