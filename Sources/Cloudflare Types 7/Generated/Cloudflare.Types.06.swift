public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesSourcingkitSourceCreateResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var result: Cloudflare.ImagesSourcingkitSource
        public let success: Cloudflare.ImagesSourcingkitSourceCreateResponse.Success

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.ImagesSourcingkitSource) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ImagesMessages2],
            messages: [Cloudflare.ImagesMessages2],
            result: Cloudflare.ImagesSourcingkitSource,
            success: Cloudflare.ImagesSourcingkitSourceCreateResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ImagesSourcingkitSourceCreateResponse.Success {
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

extension Cloudflare.ImagesSourcingkitSourceCreateResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesSourcingkitSourceSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var result: Cloudflare.ImagesSourcingkitSource
        public let success: Cloudflare.ImagesSourcingkitSourceSingleResponse.Success

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.ImagesSourcingkitSource) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ImagesMessages2],
            messages: [Cloudflare.ImagesMessages2],
            result: Cloudflare.ImagesSourcingkitSource,
            success: Cloudflare.ImagesSourcingkitSourceSingleResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ImagesSourcingkitSourceSingleResponse.Success {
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

extension Cloudflare.ImagesSourcingkitSourceSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesSourcingkitSourceUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var result: Cloudflare.ImagesSourcingkitSource
        public let success: Cloudflare.ImagesSourcingkitSourceUpdateResponse.Success

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.ImagesSourcingkitSource) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ImagesMessages2],
            messages: [Cloudflare.ImagesMessages2],
            result: Cloudflare.ImagesSourcingkitSource,
            success: Cloudflare.ImagesSourcingkitSourceUpdateResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ImagesSourcingkitSourceUpdateResponse.Success {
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

extension Cloudflare.ImagesSourcingkitSourceUpdateResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesImagesListResponseV2: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var result: Cloudflare.ImagesImagesListResponseV2.Result
        public let success: Cloudflare.ImagesImagesListResponseV2.Success

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], result: Cloudflare.ImagesImagesListResponseV2.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ImagesMessages2],
            messages: [Cloudflare.ImagesMessages2],
            result: Cloudflare.ImagesImagesListResponseV2.Result,
            success: Cloudflare.ImagesImagesListResponseV2.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ImagesImagesListResponseV2.Success {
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

extension Cloudflare.ImagesImagesListResponseV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var continuationToken: String?
        public var images: [Cloudflare.ImagesImage]?

        public init(continuationToken: String? = nil, images: [Cloudflare.ImagesImage]? = nil) {
            self.continuationToken = continuationToken
            self.images = images
        }
    }
}

extension Cloudflare.ImagesImagesListResponseV2 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InfraIPInfo: Hashable, Sendable, JSON.Coded {
        public var ipv4: Cloudflare.Ipv4?
        public var ipv6: Cloudflare.Ipv4?

        public init(ipv4: Cloudflare.Ipv4? = nil, ipv6: Cloudflare.Ipv4? = nil) {
            self.ipv4 = ipv4
            self.ipv6 = ipv6
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.IntelCollectionResponse.Result]
        public let success: Cloudflare.IntelCollectionResponse.Success
        public var resultInfo: Cloudflare.IntelResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.IntelCollectionResponse.Result], resultInfo: Cloudflare.IntelResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.IntelCollectionResponse.Result],
            success: Cloudflare.IntelCollectionResponse.Success,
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

extension Cloudflare.IntelCollectionResponse.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentCategories: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var name: String?
        public var superCategoryId: Int64?

        public init(id: Int64? = nil, name: String? = nil, superCategoryId: Int64? = nil) {
            self.id = id
            self.name = name
            self.superCategoryId = superCategoryId
        }
    }
}

extension Cloudflare.IntelCollectionResponse.Success {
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

extension Cloudflare.IntelCollectionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var additionalInformation: Cloudflare.IntelAdditionalInformation?
        public var application: Cloudflare.IntelApplication?
        public var contentCategories: [Cloudflare.IntelCollectionResponse.Result.ContentCategories]?
        public var domain: String?
        public var inheritedContentCategories: [Cloudflare.IntelCategoryWithSuperCategoryId]?
        public var inheritedFrom: String?
        public var inheritedRiskTypes: [Cloudflare.IntelCategoryWithSuperCategoryId]?
        public var popularityRank: Int64?
        public var riskScore: Double?
        public var riskTypes: [Cloudflare.IntelCategoryWithSuperCategoryId]?

        public init(
            additionalInformation: Cloudflare.IntelAdditionalInformation? = nil,
            application: Cloudflare.IntelApplication? = nil,
            contentCategories: [Cloudflare.IntelCollectionResponse.Result.ContentCategories]? = nil,
            domain: String? = nil,
            inheritedContentCategories: [Cloudflare.IntelCategoryWithSuperCategoryId]? = nil,
            inheritedFrom: String? = nil,
            inheritedRiskTypes: [Cloudflare.IntelCategoryWithSuperCategoryId]? = nil,
            popularityRank: Int64? = nil,
            riskScore: Double? = nil,
            riskTypes: [Cloudflare.IntelCategoryWithSuperCategoryId]? = nil
        ) {
            self.additionalInformation = additionalInformation
            self.application = application
            self.contentCategories = contentCategories
            self.domain = domain
            self.inheritedContentCategories = inheritedContentCategories
            self.inheritedFrom = inheritedFrom
            self.inheritedRiskTypes = inheritedRiskTypes
            self.popularityRank = popularityRank
            self.riskScore = riskScore
            self.riskTypes = riskTypes
        }
    }
}

extension Cloudflare.IntelCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.IntelDomainHistory]
        public let success: Cloudflare.IntelResponse.Success
        public var resultInfo: Cloudflare.IntelResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.IntelDomainHistory], resultInfo: Cloudflare.IntelResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.IntelDomainHistory],
            success: Cloudflare.IntelResponse.Success,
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

extension Cloudflare.IntelResponse.Success {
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

extension Cloudflare.IntelResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelComponentsSchemasResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.IntelIpList]
        public let success: Cloudflare.IntelComponentsSchemasResponse.Success
        public var resultInfo: Cloudflare.IntelResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.IntelIpList], resultInfo: Cloudflare.IntelResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.IntelIpList],
            success: Cloudflare.IntelComponentsSchemasResponse.Success,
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

extension Cloudflare.IntelComponentsSchemasResponse.Success {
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

extension Cloudflare.IntelComponentsSchemasResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingMonitorGroupReferencesResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.LoadBalancingMonitorGroupReferencesResponse.Success
        public var result: [Cloudflare.Result6]

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.Result6]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Cloudflare.LoadBalancingMonitorGroupReferencesResponse.Success, result: [Cloudflare.Result6]) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LoadBalancingMonitorGroupReferencesResponse.Success {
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

extension Cloudflare.LoadBalancingMonitorGroupReferencesResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingMonitorReferencesResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.LoadBalancingMonitorReferencesResponse.Success
        public var result: [Cloudflare.Result6]

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.Result6]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Cloudflare.LoadBalancingMonitorReferencesResponse.Success, result: [Cloudflare.Result6]) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LoadBalancingMonitorReferencesResponse.Success {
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

extension Cloudflare.LoadBalancingMonitorReferencesResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingMonitorResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.LoadBalancingMonitorResponseCollection.Success
        public var resultInfo: Cloudflare.LoadBalancingResultInfo
        public var result: [Cloudflare.LoadBalancingMonitor]

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], resultInfo: Cloudflare.LoadBalancingResultInfo, result: [Cloudflare.LoadBalancingMonitor]) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.LoadBalancingMonitorResponseCollection.Success,
            resultInfo: Cloudflare.LoadBalancingResultInfo,
            result: [Cloudflare.LoadBalancingMonitor]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.LoadBalancingMonitorResponseCollection.Success {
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

extension Cloudflare.LoadBalancingMonitorResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingMonitorResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.LoadBalancingMonitorResponseSingle.Success
        public var result: Cloudflare.LoadBalancingMonitor

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.LoadBalancingMonitor) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Cloudflare.LoadBalancingMonitorResponseSingle.Success, result: Cloudflare.LoadBalancingMonitor) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LoadBalancingMonitorResponseSingle.Success {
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

extension Cloudflare.LoadBalancingMonitorResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingIdResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.LoadBalancingIdResponse.Success
        public var result: Cloudflare.LoadBalancingIdResponse.Result

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.LoadBalancingIdResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Cloudflare.LoadBalancingIdResponse.Success, result: Cloudflare.LoadBalancingIdResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LoadBalancingIdResponse.Success {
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

extension Cloudflare.LoadBalancingIdResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.LoadBalancingIdResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingPreviewResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.LoadBalancingPreviewResponse.Success
        public var result: Cloudflare.LoadBalancingPreviewResponse.Result

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.LoadBalancingPreviewResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.LoadBalancingPreviewResponse.Success,
            result: Cloudflare.LoadBalancingPreviewResponse.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LoadBalancingPreviewResponse.Success {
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

extension Cloudflare.LoadBalancingPreviewResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.LoadBalancingPreviewResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var pools: [String: String]?
        public var previewId: String?

        public init(pools: [String: String]? = nil, previewId: String? = nil) {
            self.pools = pools
            self.previewId = previewId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingHealthDetails: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.LoadBalancingHealthDetails.Success
        public var result: Cloudflare.LoadBalancingHealthDetails.Result

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.LoadBalancingHealthDetails.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.LoadBalancingHealthDetails.Success,
            result: Cloudflare.LoadBalancingHealthDetails.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LoadBalancingHealthDetails.Success {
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

extension Cloudflare.LoadBalancingHealthDetails.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PopHealth: Hashable, Sendable, JSON.Coded {
        public var healthy: Bool?
        public var origins: [Cloudflare.LoadBalancingOriginHealth]?

        public init(healthy: Bool? = nil, origins: [Cloudflare.LoadBalancingOriginHealth]? = nil) {
            self.healthy = healthy
            self.origins = origins
        }
    }
}

extension Cloudflare.LoadBalancingHealthDetails {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.LoadBalancingHealthDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var poolId: String?
        public var popHealth: Cloudflare.LoadBalancingHealthDetails.Result.PopHealth?

        public init(poolId: String? = nil, popHealth: Cloudflare.LoadBalancingHealthDetails.Result.PopHealth? = nil) {
            self.poolId = poolId
            self.popHealth = popHealth
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingPoolsReferencesResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.LoadBalancingPoolsReferencesResponse.Success
        public var result: [Cloudflare.Result6]

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.Result6]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Cloudflare.LoadBalancingPoolsReferencesResponse.Success, result: [Cloudflare.Result6]) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LoadBalancingPoolsReferencesResponse.Success {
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

extension Cloudflare.LoadBalancingPoolsReferencesResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingNotificationFilter: Hashable, Sendable, JSON.Coded {
        public var origin: Cloudflare.LoadBalancingFilterOptions?
        public var pool: Cloudflare.LoadBalancingFilterOptions?

        public init(origin: Cloudflare.LoadBalancingFilterOptions? = nil, pool: Cloudflare.LoadBalancingFilterOptions? = nil) {
            self.origin = origin
            self.pool = pool
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingOrigin: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var disabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var enabled: Bool?
        public var flattenCname: Bool?
        public var header: Cloudflare.LoadBalancingSchemasHeader?
        public var name: String?
        public var port: Int64?
        public var virtualNetworkId: String?
        public var weight: Double?

        public init(
            address: String? = nil,
            disabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            enabled: Bool? = nil,
            flattenCname: Bool? = nil,
            header: Cloudflare.LoadBalancingSchemasHeader? = nil,
            name: String? = nil,
            port: Int64? = nil,
            virtualNetworkId: String? = nil,
            weight: Double? = nil
        ) {
            self.address = address
            self.disabledAt = disabledAt
            self.enabled = enabled
            self.flattenCname = flattenCname
            self.header = header
            self.name = name
            self.port = port
            self.virtualNetworkId = virtualNetworkId
            self.weight = weight
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingSchemasIdResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.LoadBalancingSchemasIdResponse.Success
        public var result: Cloudflare.LoadBalancingSchemasIdResponse.Result

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.LoadBalancingSchemasIdResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.LoadBalancingSchemasIdResponse.Success,
            result: Cloudflare.LoadBalancingSchemasIdResponse.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LoadBalancingSchemasIdResponse.Success {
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

extension Cloudflare.LoadBalancingSchemasIdResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.LoadBalancingSchemasIdResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingPreviewResultResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.LoadBalancingPreviewResultResponse.Success
        public var result: [String: Cloudflare.LoadBalancingPreviewResultResponse.Result]

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [String: Cloudflare.LoadBalancingPreviewResultResponse.Result]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.LoadBalancingPreviewResultResponse.Success,
            result: [String: Cloudflare.LoadBalancingPreviewResultResponse.Result]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LoadBalancingPreviewResultResponse.Success {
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

extension Cloudflare.LoadBalancingPreviewResultResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.LoadBalancingPreviewResultResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var healthy: Bool?
        public var origins: [[String: Cloudflare.LoadBalancingOriginHealthData]]?

        public init(healthy: Bool? = nil, origins: [[String: Cloudflare.LoadBalancingOriginHealthData]]? = nil) {
            self.healthy = healthy
            self.origins = origins
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoadBalancingRegionComponentsSchemasResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.LoadBalancingRegionComponentsSchemasResponseCollection.Success
        public var result: JSON

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: JSON) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Cloudflare.LoadBalancingRegionComponentsSchemasResponseCollection.Success, result: JSON) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LoadBalancingRegionComponentsSchemasResponseCollection.Success {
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

extension Cloudflare.LoadBalancingRegionComponentsSchemasResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
