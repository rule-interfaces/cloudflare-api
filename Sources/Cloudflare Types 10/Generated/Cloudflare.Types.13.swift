public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSingleResponse19: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessSingleResponse19.Success
        public var result: Cloudflare.AccessServiceTokens2?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessServiceTokens2? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessSingleResponse19.Success, result: Cloudflare.AccessServiceTokens2?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessSingleResponse19.Success {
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

extension Cloudflare.AccessSingleResponse19 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlsApiResponseCommon: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DlsApiResponseCommon.Success

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message]) {
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.DlsApiResponseCommon.Success) {
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare.DlsApiResponseCommon.Success {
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

extension Cloudflare.DlsApiResponseCommon {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiAuditRobotsRules: Hashable, Sendable, JSON.Coded {
        @Named("userAgents")
        public var userAgents: [String: Cloudflare.AiAuditUserAgentRules]
        public var sitemaps: [String]?
        public var status: Int64?

        public init(userAgents: [String: Cloudflare.AiAuditUserAgentRules], sitemaps: [String]? = nil, status: Int64? = nil) {
            self.userAgents = userAgents
            self.sitemaps = sitemaps
            self.status = status
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldConfigurationSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.ApiShieldConfigurationSingleResponse.Success
        public var result: Cloudflare.ApiShieldConfiguration

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldConfiguration) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.ApiShieldConfigurationSingleResponse.Success, result: Cloudflare.ApiShieldConfiguration) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ApiShieldConfigurationSingleResponse.Success {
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

extension Cloudflare.ApiShieldConfigurationSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldPatchDiscoveriesResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.ApiShieldPatchDiscoveriesResponse.Success
        public var result: [String: Cloudflare.ApiShieldApiDiscoveryPatchMultipleRequestEntry]

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [String: Cloudflare.ApiShieldApiDiscoveryPatchMultipleRequestEntry]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.ApiShieldPatchDiscoveriesResponse.Success,
            result: [String: Cloudflare.ApiShieldApiDiscoveryPatchMultipleRequestEntry]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ApiShieldPatchDiscoveriesResponse.Success {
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

extension Cloudflare.ApiShieldPatchDiscoveriesResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldPatchDiscoveryResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.ApiShieldPatchDiscoveryResponse.Success
        public var result: Cloudflare.ApiShieldPatchDiscoveryResponse.Result

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldPatchDiscoveryResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.ApiShieldPatchDiscoveryResponse.Success,
            result: Cloudflare.ApiShieldPatchDiscoveryResponse.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ApiShieldPatchDiscoveryResponse.Success {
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

extension Cloudflare.ApiShieldPatchDiscoveryResponse.Result.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "review": .review
            case "saved": .saved
            case "ignored": .ignored
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .review: "review"
        case .saved: "saved"
        case .ignored: "ignored"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ApiShieldPatchDiscoveryResponse.Result {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case review
        case saved
        case ignored
        case other(String)
    }
}

extension Cloudflare.ApiShieldPatchDiscoveryResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.ApiShieldPatchDiscoveryResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var state: Cloudflare.ApiShieldPatchDiscoveryResponse.Result.State?

        public init(state: Cloudflare.ApiShieldPatchDiscoveryResponse.Result.State? = nil) {
            self.state = state
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldSchemaResponseDiscovery: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.ApiShieldSchemaResponseDiscovery.Success
        public var result: Cloudflare.ApiShieldSchemaResponseDiscovery.Result

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldSchemaResponseDiscovery.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.ApiShieldSchemaResponseDiscovery.Success,
            result: Cloudflare.ApiShieldSchemaResponseDiscovery.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ApiShieldSchemaResponseDiscovery.Success {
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

extension Cloudflare.ApiShieldSchemaResponseDiscovery {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.ApiShieldSchemaResponseDiscovery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var schemas: [JSON]
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(schemas: [JSON], timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.schemas = schemas
            self.timestamp = timestamp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldApiResponseCommon: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.ApiShieldApiResponseCommon.Success

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message]) {
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.ApiShieldApiResponseCommon.Success) {
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare.ApiShieldApiResponseCommon.Success {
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

extension Cloudflare.ApiShieldApiResponseCommon {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldSchemaResponseWithThresholds: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.ApiShieldSchemaResponseWithThresholds.Success
        public var result: Cloudflare.ApiShieldSchemaResponseWithThresholds.Result

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldSchemaResponseWithThresholds.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.ApiShieldSchemaResponseWithThresholds.Success,
            result: Cloudflare.ApiShieldSchemaResponseWithThresholds.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ApiShieldSchemaResponseWithThresholds.Success {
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

extension Cloudflare.ApiShieldSchemaResponseWithThresholds {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.ApiShieldSchemaResponseWithThresholds {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var schemas: [JSON]?
        public var timestamp: String?

        public init(schemas: [JSON]? = nil, timestamp: String? = nil) {
            self.schemas = schemas
            self.timestamp = timestamp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldOldSchemaUploadResponse: Hashable, Sendable, JSON.Coded {
        public var schema: Cloudflare.ApiShieldOldPublicSchema
        public var uploadDetails: Cloudflare.ApiShieldOldSchemaUploadDetailsWarningsOnly?

        public init(schema: Cloudflare.ApiShieldOldPublicSchema, uploadDetails: Cloudflare.ApiShieldOldSchemaUploadDetailsWarningsOnly? = nil) {
            self.schema = schema
            self.uploadDetails = uploadDetails
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldApiResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.ApiShieldApiResponseSingle.Success

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message]) {
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.ApiShieldApiResponseSingle.Success) {
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare.ApiShieldApiResponseSingle.Success {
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

extension Cloudflare.ApiShieldApiResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsPlanResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.BillSubsSchemasRatePlan]
        public let success: Cloudflare.BillSubsPlanResponseCollection.Success
        public var resultInfo: Cloudflare.BillSubsResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.BillSubsSchemasRatePlan], resultInfo: Cloudflare.BillSubsResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.BillSubsSchemasRatePlan],
            success: Cloudflare.BillSubsPlanResponseCollection.Success,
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

extension Cloudflare.BillSubsPlanResponseCollection.Success {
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

extension Cloudflare.BillSubsPlanResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotManagementBotManagementResponseBody: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.BotManagementBotManagementResponseBody.Success
        public var result: Cloudflare.BotManagementBotManagementResponseBody.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.BotManagementBotManagementResponseBody.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.BotManagementBotManagementResponseBody.Success,
            result: Cloudflare.BotManagementBotManagementResponseBody.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.BotManagementBotManagementResponseBody.Success {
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

extension Cloudflare.BotManagementBotManagementResponseBody.Result {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .botManagementBotFightModeConfig(try Cloudflare.BotManagementBotFightModeConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .botManagementSbfmDefinitelyConfig(try Cloudflare.BotManagementSbfmDefinitelyConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .botManagementSbfmLikelyConfig(try Cloudflare.BotManagementSbfmLikelyConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .botManagementBmSubscriptionConfig(try Cloudflare.BotManagementBmSubscriptionConfig.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .botManagementBotFightModeConfig(let value): try Cloudflare.BotManagementBotFightModeConfig.coder.json(value)
                case .botManagementSbfmDefinitelyConfig(let value): try Cloudflare.BotManagementSbfmDefinitelyConfig.coder.json(value)
                case .botManagementSbfmLikelyConfig(let value): try Cloudflare.BotManagementSbfmLikelyConfig.coder.json(value)
                case .botManagementBmSubscriptionConfig(let value): try Cloudflare.BotManagementBmSubscriptionConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.BotManagementBotManagementResponseBody {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.BotManagementBotManagementResponseBody {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case botManagementBotFightModeConfig(Cloudflare.BotManagementBotFightModeConfig)
        indirect case botManagementSbfmDefinitelyConfig(Cloudflare.BotManagementSbfmDefinitelyConfig)
        indirect case botManagementSbfmLikelyConfig(Cloudflare.BotManagementSbfmLikelyConfig)
        indirect case botManagementBmSubscriptionConfig(Cloudflare.BotManagementBmSubscriptionConfig)
        case other(JSON)
    }
}

extension Cloudflare {
    public enum BotManagementConfigSingle: Hashable, Sendable, JSON.Coded {
        indirect case botManagementBotFightModeConfig(Cloudflare.BotManagementBotFightModeConfig)
        indirect case botManagementSbfmDefinitelyConfig(Cloudflare.BotManagementSbfmDefinitelyConfig)
        indirect case botManagementSbfmLikelyConfig(Cloudflare.BotManagementSbfmLikelyConfig)
        indirect case botManagementBmSubscriptionConfig(Cloudflare.BotManagementBmSubscriptionConfig)
        case other(JSON)
    }
}

extension Cloudflare.BotManagementConfigSingle {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .botManagementBotFightModeConfig(try Cloudflare.BotManagementBotFightModeConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .botManagementSbfmDefinitelyConfig(try Cloudflare.BotManagementSbfmDefinitelyConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .botManagementSbfmLikelyConfig(try Cloudflare.BotManagementSbfmLikelyConfig.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .botManagementBmSubscriptionConfig(try Cloudflare.BotManagementBmSubscriptionConfig.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .botManagementBotFightModeConfig(let value): try Cloudflare.BotManagementBotFightModeConfig.coder.json(value)
                case .botManagementSbfmDefinitelyConfig(let value): try Cloudflare.BotManagementSbfmDefinitelyConfig.coder.json(value)
                case .botManagementSbfmLikelyConfig(let value): try Cloudflare.BotManagementSbfmLikelyConfig.coder.json(value)
                case .botManagementBmSubscriptionConfig(let value): try Cloudflare.BotManagementBmSubscriptionConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsCustomNameserversGetResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsCustomNameserversGetResponse.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var enabled: Bool?
        public var nsSet: Int64?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, enabled: Bool? = nil, nsSet: Int64? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.enabled = enabled
            self.nsSet = nsSet
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.DnsCustomNameserversGetResponse.Success,
            resultInfo: Cloudflare.ResultInfo?,
            enabled: Bool?,
            nsSet: Int64?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.enabled = enabled
            self.nsSet = nsSet
        }
    }
}

extension Cloudflare.DnsCustomNameserversGetResponse.Success {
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

extension Cloudflare.DnsCustomNameserversGetResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsCustomNameserversEmptyResponse2: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsCustomNameserversEmptyResponse2.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [String]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [String]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.DnsCustomNameserversEmptyResponse2.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [String]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.DnsCustomNameserversEmptyResponse2.Success {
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

extension Cloudflare.DnsCustomNameserversEmptyResponse2 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsDnsResponseImportScan: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsRecordsDnsResponseImportScan.Success
        public var result: Cloudflare.DnsRecordsDnsResponseImportScan.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DnsRecordsDnsResponseImportScan.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.DnsRecordsDnsResponseImportScan.Success,
            result: Cloudflare.DnsRecordsDnsResponseImportScan.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.DnsRecordsDnsResponseImportScan.Success {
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

extension Cloudflare.DnsRecordsDnsResponseImportScan {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.DnsRecordsDnsResponseImportScan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var recsAdded: Double?
        public var totalRecordsParsed: Double?

        public init(recsAdded: Double? = nil, totalRecordsParsed: Double? = nil) {
            self.recsAdded = recsAdded
            self.totalRecordsParsed = totalRecordsParsed
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsDnsResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsRecordsDnsResponseCollection.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.DnsRecordsDnsRecordResponse]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.DnsRecordsDnsRecordResponse]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.DnsRecordsDnsResponseCollection.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.DnsRecordsDnsRecordResponse]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.DnsRecordsDnsResponseCollection.Success {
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

extension Cloudflare.DnsRecordsDnsResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsDnsResponseTriggerScan: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsRecordsDnsResponseTriggerScan.Success

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message]) {
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.DnsRecordsDnsResponseTriggerScan.Success) {
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare.DnsRecordsDnsResponseTriggerScan.Success {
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

extension Cloudflare.DnsRecordsDnsResponseTriggerScan {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsDnsResponseZoneUsage: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsRecordsDnsResponseZoneUsage.Success
        public var result: Cloudflare.DnsRecordsDnsResponseZoneUsage.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DnsRecordsDnsResponseZoneUsage.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.DnsRecordsDnsResponseZoneUsage.Success,
            result: Cloudflare.DnsRecordsDnsResponseZoneUsage.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.DnsRecordsDnsResponseZoneUsage.Success {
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

extension Cloudflare.DnsRecordsDnsResponseZoneUsage {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.DnsRecordsDnsResponseZoneUsage {
    @Coded(keys: .snake)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var recordUsage: Int64
        public var recordQuota: Int64?

        public init(recordUsage: Int64, recordQuota: Int64? = nil) {
            self.recordUsage = recordUsage
            self.recordQuota = recordQuota
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsDnsResponseList: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsRecordsDnsResponseList.Success
        public var resultInfo: Cloudflare.DnsRecordsDnsResponseList.ResultInfo?
        public var result: [Cloudflare.DnsRecordsDnsRecordResponse]?

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            resultInfo: Cloudflare.DnsRecordsDnsResponseList.ResultInfo? = nil,
            result: [Cloudflare.DnsRecordsDnsRecordResponse]? = nil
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
            success: Cloudflare.DnsRecordsDnsResponseList.Success,
            resultInfo: Cloudflare.DnsRecordsDnsResponseList.ResultInfo?,
            result: [Cloudflare.DnsRecordsDnsRecordResponse]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.DnsRecordsDnsResponseList.Success {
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

extension Cloudflare.DnsRecordsDnsResponseList {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.DnsRecordsDnsResponseList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var page: Int64?
        public var perPage: Int64?
        public var totalCount: Int64?
        public var totalPages: Int64?
        public var cursor: String?
        public var prevCursor: String?

        public init(count: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil, totalCount: Int64? = nil, totalPages: Int64? = nil, cursor: String? = nil, prevCursor: String? = nil) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
            self.totalPages = totalPages
            self.cursor = cursor
            self.prevCursor = prevCursor
        }
    }
}
