public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedDdosProtectionPrefixListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AdvancedDdosProtectionPrefixListResponse.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AdvancedDdosProtectionPrefix]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AdvancedDdosProtectionPrefix]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AdvancedDdosProtectionPrefixListResponse.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AdvancedDdosProtectionPrefix]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AdvancedDdosProtectionPrefixListResponse.Success {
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

extension Cloudflare.AdvancedDdosProtectionPrefixListResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedDdosProtectionPrefixResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AdvancedDdosProtectionPrefixResponse.Success
        public var result: Cloudflare.AdvancedDdosProtectionPrefix?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AdvancedDdosProtectionPrefix? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AdvancedDdosProtectionPrefixResponse.Success, result: Cloudflare.AdvancedDdosProtectionPrefix?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AdvancedDdosProtectionPrefixResponse.Success {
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

extension Cloudflare.AdvancedDdosProtectionPrefixResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedDdosProtectionExpressionFilterListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AdvancedDdosProtectionExpressionFilterListResponse.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AdvancedDdosProtectionExpressionFilter]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AdvancedDdosProtectionExpressionFilter]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AdvancedDdosProtectionExpressionFilterListResponse.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AdvancedDdosProtectionExpressionFilter]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AdvancedDdosProtectionExpressionFilterListResponse.Success {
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

extension Cloudflare.AdvancedDdosProtectionExpressionFilterListResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedDdosProtectionExpressionFilterResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AdvancedDdosProtectionExpressionFilterResponse.Success
        public var result: Cloudflare.AdvancedDdosProtectionExpressionFilter?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AdvancedDdosProtectionExpressionFilter? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AdvancedDdosProtectionExpressionFilterResponse.Success,
            result: Cloudflare.AdvancedDdosProtectionExpressionFilter?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AdvancedDdosProtectionExpressionFilterResponse.Success {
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

extension Cloudflare.AdvancedDdosProtectionExpressionFilterResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedDdosProtectionSynProtectionRuleListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AdvancedDdosProtectionSynProtectionRuleListResponse.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AdvancedDdosProtectionSynProtectionRule]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AdvancedDdosProtectionSynProtectionRule]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AdvancedDdosProtectionSynProtectionRuleListResponse.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AdvancedDdosProtectionSynProtectionRule]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AdvancedDdosProtectionSynProtectionRuleListResponse.Success {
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

extension Cloudflare.AdvancedDdosProtectionSynProtectionRuleListResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedDdosProtectionSynProtectionRuleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AdvancedDdosProtectionSynProtectionRuleResponse.Success
        public var result: Cloudflare.AdvancedDdosProtectionSynProtectionRule?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AdvancedDdosProtectionSynProtectionRule? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AdvancedDdosProtectionSynProtectionRuleResponse.Success,
            result: Cloudflare.AdvancedDdosProtectionSynProtectionRule?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AdvancedDdosProtectionSynProtectionRuleResponse.Success {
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

extension Cloudflare.AdvancedDdosProtectionSynProtectionRuleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedDdosProtectionTcpFlowProtectionRuleListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRuleListResponse.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRule]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRule]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRuleListResponse.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRule]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRuleListResponse.Success {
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

extension Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRuleListResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedDdosProtectionTcpFlowProtectionRuleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRuleResponse.Success
        public var result: Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRule?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRule? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRuleResponse.Success,
            result: Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRule?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRuleResponse.Success {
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

extension Cloudflare.AdvancedDdosProtectionTcpFlowProtectionRuleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedDdosProtectionProtectionStatusResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AdvancedDdosProtectionProtectionStatusResponse.Success
        public var result: Cloudflare.AdvancedDdosProtectionProtectionStatus?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AdvancedDdosProtectionProtectionStatus? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AdvancedDdosProtectionProtectionStatusResponse.Success,
            result: Cloudflare.AdvancedDdosProtectionProtectionStatus?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AdvancedDdosProtectionProtectionStatusResponse.Success {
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

extension Cloudflare.AdvancedDdosProtectionProtectionStatusResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Datasets: Hashable, Sendable, JSON.Coded {
        public var dataset: String
        public var enabled: Bool
        public var sendTo: [Cloudflare.SendTo]
        public var config: Cloudflare.Config5?
        public var headSamplingRate: Double?
        public var overrides: [Cloudflare.Overrides]?

        public init(dataset: String, enabled: Bool, sendTo: [Cloudflare.SendTo], config: Cloudflare.Config5? = nil, headSamplingRate: Double? = nil, overrides: [Cloudflare.Overrides]? = nil) {
            self.dataset = dataset
            self.enabled = enabled
            self.sendTo = sendTo
            self.config = config
            self.headSamplingRate = headSamplingRate
            self.overrides = overrides
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentConfigs: Hashable, Sendable, JSON.Coded {
        public var preview: Cloudflare.PagesDeploymentConfigValuesRequest?
        public var production: Cloudflare.PagesDeploymentConfigValuesRequest?

        public init(preview: Cloudflare.PagesDeploymentConfigValuesRequest? = nil, production: Cloudflare.PagesDeploymentConfigValuesRequest? = nil) {
            self.preview = preview
            self.production = production
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflarePipelinesWorkersPipelinesPipeline: Hashable, Sendable, JSON.Coded {
        public var destination: Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline.Destination
        public var endpoint: String
        public var id: String
        public var name: String
        public var source: [Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline.Source]
        public var version: Double

        public init(
            destination: Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline.Destination,
            endpoint: String,
            id: String,
            name: String,
            source: [Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline.Source],
            version: Double
        ) {
            self.destination = destination
            self.endpoint = endpoint
            self.id = id
            self.name = name
            self.source = source
            self.version = version
        }
    }
}

extension Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline.Destination.Compression.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "gzip": .gzip
            case "deflate": .deflate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .gzip: "gzip"
        case .deflate: "deflate"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline.Destination.Compression {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case gzip
        case deflate
        case other(String)
    }
}

extension Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline.Destination.Format {
    public var description: String { rawValue }
}

extension Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline.Destination.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline.Destination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Batch: Hashable, Sendable, JSON.Coded {
        public var maxBytes: Int64
        public var maxDurationS: Double
        public var maxRows: Int64

        public init(maxBytes: Int64, maxDurationS: Double, maxRows: Int64) {
            self.maxBytes = maxBytes
            self.maxDurationS = maxDurationS
            self.maxRows = maxRows
        }
    }
}

extension Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline.Destination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Compression: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline.Destination.Compression.TypeValue

        public init(type: Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline.Destination.Compression.TypeValue) {
            self.type = type
        }
    }
}

extension Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline.Destination {
    public enum Format: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case json
    }
}

extension Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline.Destination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case r2
    }
}

extension Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline.Source {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("http") && json["format"] == .string("json") {
                    return .cloudflarePipelinesWorkersPipelinesHttpSource(try Cloudflare.CloudflarePipelinesWorkersPipelinesHttpSource.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("binding") && json["format"] == .string("json") {
                    return .cloudflarePipelinesWorkersPipelinesBindingSource(try Cloudflare.CloudflarePipelinesWorkersPipelinesBindingSource.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cloudflarePipelinesWorkersPipelinesHttpSource(let value): try Cloudflare.CloudflarePipelinesWorkersPipelinesHttpSource.coder.json(value)
                case .cloudflarePipelinesWorkersPipelinesBindingSource(let value): try Cloudflare.CloudflarePipelinesWorkersPipelinesBindingSource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Destination: Hashable, Sendable, JSON.Coded {
        public var batch: Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline.Destination.Batch
        public var compression: Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline.Destination.Compression
        public let format: Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline.Destination.Format
        public var path: Cloudflare.PathValue
        public let type: Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline.Destination.TypeValue

        public init(
            batch: Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline.Destination.Batch,
            compression: Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline.Destination.Compression,
            path: Cloudflare.PathValue
        ) {
            self.batch = batch
            self.compression = compression
            self.path = path
            self.format = .json
            self.type = .r2
        }

        private init(
            batch: Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline.Destination.Batch,
            compression: Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline.Destination.Compression,
            format: Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline.Destination.Format,
            path: Cloudflare.PathValue,
            type: Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline.Destination.TypeValue
        ) {
            self.batch = batch
            self.compression = compression
            self.format = format
            self.path = path
            self.type = type
        }
    }
}

extension Cloudflare.CloudflarePipelinesWorkersPipelinesPipeline {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case cloudflarePipelinesWorkersPipelinesHttpSource(Cloudflare.CloudflarePipelinesWorkersPipelinesHttpSource)
        indirect case cloudflarePipelinesWorkersPipelinesBindingSource(Cloudflare.CloudflarePipelinesWorkersPipelinesBindingSource)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlexandriaGetApplicationsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AlexandriaGetApplicationsResponse.Success
        public var resultInfo: Cloudflare.AlexandriaGetApplicationsResponse.ResultInfo?
        public var result: [Cloudflare.AlexandriaApplicationListItem]?

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            resultInfo: Cloudflare.AlexandriaGetApplicationsResponse.ResultInfo? = nil,
            result: [Cloudflare.AlexandriaApplicationListItem]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AlexandriaGetApplicationsResponse.Success,
            resultInfo: Cloudflare.AlexandriaGetApplicationsResponse.ResultInfo?,
            result: [Cloudflare.AlexandriaApplicationListItem]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AlexandriaGetApplicationsResponse.Success {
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

extension Cloudflare.AlexandriaGetApplicationsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.AlexandriaGetApplicationsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var cursor: String?
        public var page: Int64?
        public var perPage: Int64?
        public var totalCount: Int64?
        public var totalPages: Int64?

        public init(count: Int64? = nil, cursor: String? = nil, page: Int64? = nil, perPage: Int64? = nil, totalCount: Int64? = nil, totalPages: Int64? = nil) {
            self.count = count
            self.cursor = cursor
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
            self.totalPages = totalPages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlexandriaApplicationReferencesResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AlexandriaApplicationReferencesResponse.Success
        public var result: [Cloudflare.AlexandriaApplicationReference]

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.AlexandriaApplicationReference]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AlexandriaApplicationReferencesResponse.Success,
            result: [Cloudflare.AlexandriaApplicationReference]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AlexandriaApplicationReferencesResponse.Success {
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

extension Cloudflare.AlexandriaApplicationReferencesResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlexandriaGetApplicationResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AlexandriaGetApplicationResponse.Success
        public var result: Cloudflare.AlexandriaApplication?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AlexandriaApplication? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AlexandriaGetApplicationResponse.Success, result: Cloudflare.AlexandriaApplication?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AlexandriaGetApplicationResponse.Success {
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

extension Cloudflare.AlexandriaGetApplicationResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct AlexandriaDeleteApplicationResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AlexandriaDeleteApplicationResponse.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AlexandriaDeleteApplicationResponse.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AlexandriaDeleteApplicationResponse.Success {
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

extension Cloudflare.AlexandriaDeleteApplicationResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlexandriaGetCategoriesResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AlexandriaGetCategoriesResponse.Success
        public var resultInfo: Cloudflare.AlexandriaGetCategoriesResponse.ResultInfo?
        public var result: [Cloudflare.AlexandriaCategory]?

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            resultInfo: Cloudflare.AlexandriaGetCategoriesResponse.ResultInfo? = nil,
            result: [Cloudflare.AlexandriaCategory]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AlexandriaGetCategoriesResponse.Success,
            resultInfo: Cloudflare.AlexandriaGetCategoriesResponse.ResultInfo?,
            result: [Cloudflare.AlexandriaCategory]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AlexandriaGetCategoriesResponse.Success {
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

extension Cloudflare.AlexandriaGetCategoriesResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.AlexandriaGetCategoriesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var cursor: String?
        public var page: Int64?
        public var perPage: Int64?
        public var totalCount: Int64?
        public var totalPages: Int64?

        public init(count: Int64? = nil, cursor: String? = nil, page: Int64? = nil, perPage: Int64? = nil, totalCount: Int64? = nil, totalPages: Int64? = nil) {
            self.count = count
            self.cursor = cursor
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
            self.totalPages = totalPages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlexandriaGetCategoryResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AlexandriaGetCategoryResponse.Success
        public var result: Cloudflare.AlexandriaCategory?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AlexandriaCategory? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AlexandriaGetCategoryResponse.Success, result: Cloudflare.AlexandriaCategory?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AlexandriaGetCategoryResponse.Success {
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

extension Cloudflare.AlexandriaGetCategoryResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsAccountSubscriptionResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.BillSubsSubscription
        public let success: Cloudflare.BillSubsAccountSubscriptionResponseSingle.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.BillSubsSubscription) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.BillSubsSubscription,
            success: Cloudflare.BillSubsAccountSubscriptionResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.BillSubsAccountSubscriptionResponseSingle.Success {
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

extension Cloudflare.BillSubsAccountSubscriptionResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
