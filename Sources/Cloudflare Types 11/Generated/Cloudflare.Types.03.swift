public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesImagesStatsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var result: Cloudflare.ImagesImagesStats
        public let success: Cloudflare.ImagesImagesStatsResponse.Success

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.ImagesImagesStats) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.ImagesImagesStats, success: Cloudflare.ImagesImagesStatsResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ImagesImagesStatsResponse.Success {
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

extension Cloudflare.ImagesImagesStatsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesImageVariantFlatResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var result: Cloudflare.ImagesImageVariantDefinition
        public let success: Cloudflare.ImagesImageVariantFlatResponse.Success

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.ImagesImageVariantDefinition) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ImagesMessages2],
            messages: [Cloudflare.ImagesMessages2],
            result: Cloudflare.ImagesImageVariantDefinition,
            success: Cloudflare.ImagesImageVariantFlatResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ImagesImageVariantFlatResponse.Success {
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

extension Cloudflare.ImagesImageVariantFlatResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesImagesListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var result: Cloudflare.Result5
        public let success: Cloudflare.ImagesImagesListResponse.Success

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.Result5) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.Result5, success: Cloudflare.ImagesImagesListResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ImagesImagesListResponse.Success {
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

extension Cloudflare.ImagesImagesListResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InfraTarget: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var hostname: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var targetType: Cloudflare.InfraTarget.TargetType
        public var ip: Cloudflare.InfraIPInfo?
        public var tags: [String: String]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            hostname: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            targetType: Cloudflare.InfraTarget.TargetType,
            ip: Cloudflare.InfraIPInfo? = nil,
            tags: [String: String]? = nil
        ) {
            self.createdAt = createdAt
            self.hostname = hostname
            self.id = id
            self.modifiedAt = modifiedAt
            self.targetType = targetType
            self.ip = ip
            self.tags = tags
        }
    }
}

extension Cloudflare.InfraTarget.TargetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ip": .ip
            case "hostname": .hostname
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ip: "ip"
        case .hostname: "hostname"
        case .other(let value): value
        }
    }
}

extension Cloudflare.InfraTarget {
    public enum TargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ip
        case hostname
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelAsnComponentsSchemasResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IntelAsnComponentsSchemasResponse.Success
        public var result: Int64?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Int64? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.IntelAsnComponentsSchemasResponse.Success, result: Int64?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.IntelAsnComponentsSchemasResponse.Success {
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

extension Cloudflare.IntelAsnComponentsSchemasResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelComponentsSchemasSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IntelComponentsSchemasSingleResponse.Success
        public var resultInfo: Cloudflare.IntelSchemasResultInfo?
        public var result: Cloudflare.IntelPassiveDnsByIp?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.IntelSchemasResultInfo? = nil, result: Cloudflare.IntelPassiveDnsByIp? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.IntelComponentsSchemasSingleResponse.Success,
            resultInfo: Cloudflare.IntelSchemasResultInfo?,
            result: Cloudflare.IntelPassiveDnsByIp?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.IntelComponentsSchemasSingleResponse.Success {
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

extension Cloudflare.IntelComponentsSchemasSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IntelSingleResponse.Success
        public var result: Cloudflare.IntelDomain?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IntelDomain? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.IntelSingleResponse.Success, result: Cloudflare.IntelDomain?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.IntelSingleResponse.Success {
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

extension Cloudflare.IntelSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelSchemasResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.IntelSchemasIp]
        public let success: Cloudflare.IntelSchemasResponse.Success
        public var resultInfo: Cloudflare.IntelResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.IntelSchemasIp], resultInfo: Cloudflare.IntelResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.IntelSchemasIp],
            success: Cloudflare.IntelSchemasResponse.Success,
            resultInfo: Cloudflare.IntelResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.IntelSchemasResponse.Success {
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

extension Cloudflare.IntelSchemasResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelApiResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IntelApiResponseSingle.Success

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message]) {
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.IntelApiResponseSingle.Success) {
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare.IntelApiResponseSingle.Success {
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

extension Cloudflare.IntelApiResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelSinkholesIngressCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IntelSinkholesIngressCollectionResponse.Success
        public var result: [Cloudflare.IntelSinkholesIngressItem]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.IntelSinkholesIngressItem]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.IntelSinkholesIngressCollectionResponse.Success,
            result: [Cloudflare.IntelSinkholesIngressItem]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.IntelSinkholesIngressCollectionResponse.Success {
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

extension Cloudflare.IntelSinkholesIngressCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelSinkholesSinkholeCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IntelSinkholesSinkholeCollectionResponse.Success
        public var result: [Cloudflare.IntelSinkholesSinkholeItem]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.IntelSinkholesSinkholeItem]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.IntelSinkholesSinkholeCollectionResponse.Success,
            result: [Cloudflare.IntelSinkholesSinkholeItem]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.IntelSinkholesSinkholeCollectionResponse.Success {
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

extension Cloudflare.IntelSinkholesSinkholeCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelSinkholesSinkholeSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IntelSinkholesSinkholeSingleResponse.Success
        public var result: Cloudflare.IntelSinkholesSinkholeItem?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IntelSinkholesSinkholeItem? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.IntelSinkholesSinkholeSingleResponse.Success, result: Cloudflare.IntelSinkholesSinkholeItem?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.IntelSinkholesSinkholeSingleResponse.Success {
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

extension Cloudflare.IntelSinkholesSinkholeSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelSinkholesApiResponseSingleEmpty: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IntelSinkholesApiResponseSingleEmpty.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.IntelSinkholesApiResponseSingleEmpty.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.IntelSinkholesApiResponseSingleEmpty.Success {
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

extension Cloudflare.IntelSinkholesApiResponseSingleEmpty {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelUrlIntelligenceSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IntelUrlIntelligenceSingleResponse.Success
        public var result: Cloudflare.IntelUrlIntelligence?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IntelUrlIntelligence? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.IntelUrlIntelligenceSingleResponse.Success, result: Cloudflare.IntelUrlIntelligence?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.IntelUrlIntelligenceSingleResponse.Success {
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

extension Cloudflare.IntelUrlIntelligenceSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingMonitorGroupResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.LoadBalancingMonitorGroupResponseCollection.Success
        public var result: [Cloudflare.LoadBalancingMonitorGroup]
        public var resultInfo: Cloudflare.LoadBalancingResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.LoadBalancingMonitorGroup], resultInfo: Cloudflare.LoadBalancingResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.LoadBalancingMonitorGroupResponseCollection.Success,
            result: [Cloudflare.LoadBalancingMonitorGroup],
            resultInfo: Cloudflare.LoadBalancingResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.LoadBalancingMonitorGroupResponseCollection.Success {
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

extension Cloudflare.LoadBalancingMonitorGroupResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingMonitorGroupSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.LoadBalancingMonitorGroupSingleResponse.Success
        public var result: Cloudflare.LoadBalancingMonitorGroup

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.LoadBalancingMonitorGroup) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.LoadBalancingMonitorGroupSingleResponse.Success,
            result: Cloudflare.LoadBalancingMonitorGroup
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LoadBalancingMonitorGroupSingleResponse.Success {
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

extension Cloudflare.LoadBalancingMonitorGroupSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingPoolSet: Hashable, Sendable, JSON.Coded {
        public var disabled: Bool?
        public var fixedResponse: Cloudflare.LoadBalancingFixedResponse?
        public var match: Cloudflare.LoadBalancingMatch?
        public var name: String?
        public var overrides: Cloudflare.LoadBalancingPoolSetOverrides?

        public init(
            disabled: Bool? = nil,
            fixedResponse: Cloudflare.LoadBalancingFixedResponse? = nil,
            match: Cloudflare.LoadBalancingMatch? = nil,
            name: String? = nil,
            overrides: Cloudflare.LoadBalancingPoolSetOverrides? = nil
        ) {
            self.disabled = disabled
            self.fixedResponse = fixedResponse
            self.match = match
            self.name = name
            self.overrides = overrides
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogpushLogpushFieldResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.LogpushLogpushFieldResponseCollection.Success
        public var result: [String: String]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [String: String]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.LogpushLogpushFieldResponseCollection.Success, result: [String: String]?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LogpushLogpushFieldResponseCollection.Success {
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

extension Cloudflare.LogpushLogpushFieldResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogpushLogpushJobResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.LogpushLogpushJobResponseCollection.Success
        public var result: [Cloudflare.LogpushLogpushJobResponseCollection.Result?]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.LogpushLogpushJobResponseCollection.Result?]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.LogpushLogpushJobResponseCollection.Success,
            result: [Cloudflare.LogpushLogpushJobResponseCollection.Result?]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LogpushLogpushJobResponseCollection.Success {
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

extension Cloudflare.LogpushLogpushJobResponseCollection.Result.Dataset {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "access_requests": .accessRequests
            case "account_abuse_protection_events": .accountAbuseProtectionEvents
            case "ai_gateway_events": .aiGatewayEvents
            case "audit_logs": .auditLogs
            case "audit_logs_v2": .auditLogsV2
            case "biso_user_actions": .bisoUserActions
            case "casb_findings": .casbFindings
            case "device_posture_results": .devicePostureResults
            case "dex_application_tests": .dexApplicationTests
            case "dex_device_state_events": .dexDeviceStateEvents
            case "dlp_forensic_copies": .dlpForensicCopies
            case "dns_firewall_logs": .dnsFirewallLogs
            case "dns_logs": .dnsLogs
            case "email_security_alerts": .emailSecurityAlerts
            case "email_security_post_delivery_events": .emailSecurityPostDeliveryEvents
            case "firewall_events": .firewallEvents
            case "gateway_dns": .gatewayDns
            case "gateway_http": .gatewayHttp
            case "gateway_network": .gatewayNetwork
            case "http_requests": .httpRequests
            case "ipsec_logs": .ipsecLogs
            case "magic_bgp_logs": .magicBgpLogs
            case "magic_ids_detections": .magicIdsDetections
            case "mcp_portal_logs": .mcpPortalLogs
            case "mnm_flow_logs": .mnmFlowLogs
            case "nel_reports": .nelReports
            case "network_analytics_logs": .networkAnalyticsLogs
            case "page_shield_events": .pageShieldEvents
            case "sinkhole_http_logs": .sinkholeHttpLogs
            case "spectrum_events": .spectrumEvents
            case "ssh_logs": .sshLogs
            case "turnstile_events": .turnstileEvents
            case "warp_config_changes": .warpConfigChanges
            case "warp_toggle_changes": .warpToggleChanges
            case "websocket_analytics": .websocketAnalytics
            case "workers_trace_events": .workersTraceEvents
            case "zaraz_events": .zarazEvents
            case "zero_trust_network_sessions": .zeroTrustNetworkSessions
            case "zero_trust_risk_events": .zeroTrustRiskEvents
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessRequests: "access_requests"
        case .accountAbuseProtectionEvents: "account_abuse_protection_events"
        case .aiGatewayEvents: "ai_gateway_events"
        case .auditLogs: "audit_logs"
        case .auditLogsV2: "audit_logs_v2"
        case .bisoUserActions: "biso_user_actions"
        case .casbFindings: "casb_findings"
        case .devicePostureResults: "device_posture_results"
        case .dexApplicationTests: "dex_application_tests"
        case .dexDeviceStateEvents: "dex_device_state_events"
        case .dlpForensicCopies: "dlp_forensic_copies"
        case .dnsFirewallLogs: "dns_firewall_logs"
        case .dnsLogs: "dns_logs"
        case .emailSecurityAlerts: "email_security_alerts"
        case .emailSecurityPostDeliveryEvents: "email_security_post_delivery_events"
        case .firewallEvents: "firewall_events"
        case .gatewayDns: "gateway_dns"
        case .gatewayHttp: "gateway_http"
        case .gatewayNetwork: "gateway_network"
        case .httpRequests: "http_requests"
        case .ipsecLogs: "ipsec_logs"
        case .magicBgpLogs: "magic_bgp_logs"
        case .magicIdsDetections: "magic_ids_detections"
        case .mcpPortalLogs: "mcp_portal_logs"
        case .mnmFlowLogs: "mnm_flow_logs"
        case .nelReports: "nel_reports"
        case .networkAnalyticsLogs: "network_analytics_logs"
        case .pageShieldEvents: "page_shield_events"
        case .sinkholeHttpLogs: "sinkhole_http_logs"
        case .spectrumEvents: "spectrum_events"
        case .sshLogs: "ssh_logs"
        case .turnstileEvents: "turnstile_events"
        case .warpConfigChanges: "warp_config_changes"
        case .warpToggleChanges: "warp_toggle_changes"
        case .websocketAnalytics: "websocket_analytics"
        case .workersTraceEvents: "workers_trace_events"
        case .zarazEvents: "zaraz_events"
        case .zeroTrustNetworkSessions: "zero_trust_network_sessions"
        case .zeroTrustRiskEvents: "zero_trust_risk_events"
        case .other(let value): value
        }
    }
}

extension Cloudflare.LogpushLogpushJobResponseCollection.Result.Frequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "high": .high
            case "low": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "high"
        case .low: "low"
        case .other(let value): value
        }
    }
}

extension Cloudflare.LogpushLogpushJobResponseCollection.Result {
    public enum Dataset: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessRequests
        case accountAbuseProtectionEvents
        case aiGatewayEvents
        case auditLogs
        case auditLogsV2
        case bisoUserActions
        case casbFindings
        case devicePostureResults
        case dexApplicationTests
        case dexDeviceStateEvents
        case dlpForensicCopies
        case dnsFirewallLogs
        case dnsLogs
        case emailSecurityAlerts
        case emailSecurityPostDeliveryEvents
        case firewallEvents
        case gatewayDns
        case gatewayHttp
        case gatewayNetwork
        case httpRequests
        case ipsecLogs
        case magicBgpLogs
        case magicIdsDetections
        case mcpPortalLogs
        case mnmFlowLogs
        case nelReports
        case networkAnalyticsLogs
        case pageShieldEvents
        case sinkholeHttpLogs
        case spectrumEvents
        case sshLogs
        case turnstileEvents
        case warpConfigChanges
        case warpToggleChanges
        case websocketAnalytics
        case workersTraceEvents
        case zarazEvents
        case zeroTrustNetworkSessions
        case zeroTrustRiskEvents
        case other(String)
    }
}

extension Cloudflare.LogpushLogpushJobResponseCollection.Result {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case low
        case other(String)
    }
}

extension Cloudflare.LogpushLogpushJobResponseCollection.Result: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "dataset": dataset as Any,
                "destinationConf": destinationConf.map { _ in "hidden" } as Any,
                "destinationName": destinationName as Any,
                "enabled": enabled as Any,
                "errorMessage": errorMessage as Any,
                "filterAttackTraffic": filterAttackTraffic as Any,
                "frequency": frequency as Any,
                "id": id as Any,
                "kind": kind as Any,
                "lastComplete": lastComplete as Any,
                "lastError": lastError as Any,
                "logpullOptions": logpullOptions as Any,
                "maxUploadBytes": maxUploadBytes as Any,
                "maxUploadIntervalSeconds": maxUploadIntervalSeconds as Any,
                "maxUploadRecords": maxUploadRecords as Any,
                "name": name as Any,
                "outputOptions": outputOptions as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.LogpushLogpushJobResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.LogpushLogpushJobResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var dataset: Cloudflare.LogpushLogpushJobResponseCollection.Result.Dataset?
        public var destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var destinationName: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var enabled: Bool?
        public var errorMessage: String?
        public var filterAttackTraffic: Bool?
        public var frequency: Cloudflare.LogpushLogpushJobResponseCollection.Result.Frequency?
        public var id: Int64?
        public var kind: String?
        public var lastComplete: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastError: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var logpullOptions: String?
        public var maxUploadBytes: Cloudflare.LogpushMaxUploadBytes?
        public var maxUploadIntervalSeconds: Cloudflare.LogpushMaxUploadIntervalSeconds?
        public var maxUploadRecords: Cloudflare.LogpushMaxUploadRecords?
        public var name: String?
        public var outputOptions: Cloudflare.LogpushOutputOptions?

        public init(
            dataset: Cloudflare.LogpushLogpushJobResponseCollection.Result.Dataset? = nil,
            destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            destinationName: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            enabled: Bool? = nil,
            errorMessage: String? = nil,
            filterAttackTraffic: Bool? = nil,
            frequency: Cloudflare.LogpushLogpushJobResponseCollection.Result.Frequency? = nil,
            id: Int64? = nil,
            kind: String? = nil,
            lastComplete: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastError: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            logpullOptions: String? = nil,
            maxUploadBytes: Cloudflare.LogpushMaxUploadBytes? = nil,
            maxUploadIntervalSeconds: Cloudflare.LogpushMaxUploadIntervalSeconds? = nil,
            maxUploadRecords: Cloudflare.LogpushMaxUploadRecords? = nil,
            name: String? = nil,
            outputOptions: Cloudflare.LogpushOutputOptions? = nil
        ) {
            self.dataset = dataset
            self.destinationConf = destinationConf
            self.destinationName = destinationName
            self.enabled = enabled
            self.errorMessage = errorMessage
            self.filterAttackTraffic = filterAttackTraffic
            self.frequency = frequency
            self.id = id
            self.kind = kind
            self.lastComplete = lastComplete
            self.lastError = lastError
            self.logpullOptions = logpullOptions
            self.maxUploadBytes = maxUploadBytes
            self.maxUploadIntervalSeconds = maxUploadIntervalSeconds
            self.maxUploadRecords = maxUploadRecords
            self.name = name
            self.outputOptions = outputOptions
        }
    }
}
