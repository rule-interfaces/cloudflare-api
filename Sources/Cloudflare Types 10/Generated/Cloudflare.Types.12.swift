public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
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
    public struct BillSubsAccountSubscriptionResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.BillSubsSubscription]
        public let success: Cloudflare.BillSubsAccountSubscriptionResponseCollection.Success
        public var resultInfo: Cloudflare.BillSubsResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.BillSubsSubscription], resultInfo: Cloudflare.BillSubsResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.BillSubsSubscription],
            success: Cloudflare.BillSubsAccountSubscriptionResponseCollection.Success,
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

extension Cloudflare.BillSubsAccountSubscriptionResponseCollection.Success {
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

extension Cloudflare.BillSubsAccountSubscriptionResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct Annotations2: Hashable, Sendable, JSON.Coded {
        public var asns: [Int64]
        @Named("asnsDetails")
        public var asnsDetails: [Cloudflare.AsnsDetails]
        @Named("dataSource")
        public var dataSource: String
        public var entities: [Cloudflare.Entities]
        @Named("eventType")
        public var eventType: String
        @Named("geoIds")
        public var geoIds: [String]
        public var id: String
        public var locations: [String]
        @Named("locationsDetails")
        public var locationsDetails: [Cloudflare.Functions]
        public var origins: [String]
        @Named("originsDetails")
        public var originsDetails: [Cloudflare.OriginsDetails]
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var tags: [String]
        public var description: String?
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("linkedUrl")
        public var linkedUrl: String?
        public var outage: Cloudflare.Outage?
        public var scope: String?

        public init(
            asns: [Int64],
            asnsDetails: [Cloudflare.AsnsDetails],
            dataSource: String,
            entities: [Cloudflare.Entities],
            eventType: String,
            geoIds: [String],
            id: String,
            locations: [String],
            locationsDetails: [Cloudflare.Functions],
            origins: [String],
            originsDetails: [Cloudflare.OriginsDetails],
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            tags: [String],
            description: String? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            linkedUrl: String? = nil,
            outage: Cloudflare.Outage? = nil,
            scope: String? = nil
        ) {
            self.asns = asns
            self.asnsDetails = asnsDetails
            self.dataSource = dataSource
            self.entities = entities
            self.eventType = eventType
            self.geoIds = geoIds
            self.id = id
            self.locations = locations
            self.locationsDetails = locationsDetails
            self.origins = origins
            self.originsDetails = originsDetails
            self.startDate = startDate
            self.tags = tags
            self.description = description
            self.endDate = endDate
            self.linkedUrl = linkedUrl
            self.outage = outage
            self.scope = scope
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareK2K2SubscriptionListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CloudflareK2K2SubscriptionListResponse.Errors]
        public var messages: [Cloudflare.CloudflareK2K2SubscriptionListResponse.Messages]
        public var result: [Cloudflare.CloudflareK2K2Subscription]
        public var success: Bool

        public init(
            errors: [Cloudflare.CloudflareK2K2SubscriptionListResponse.Errors],
            messages: [Cloudflare.CloudflareK2K2SubscriptionListResponse.Messages],
            result: [Cloudflare.CloudflareK2K2Subscription],
            success: Bool
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.CloudflareK2K2SubscriptionListResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare.CloudflareK2K2SubscriptionListResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareK2K2SubscriptionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CloudflareK2K2SubscriptionResponse.Errors]
        public var messages: [Cloudflare.CloudflareK2K2SubscriptionResponse.Messages]
        public var result: Cloudflare.CloudflareK2K2Subscription
        public var success: Bool

        public init(
            errors: [Cloudflare.CloudflareK2K2SubscriptionResponse.Errors],
            messages: [Cloudflare.CloudflareK2K2SubscriptionResponse.Messages],
            result: Cloudflare.CloudflareK2K2Subscription,
            success: Bool
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.CloudflareK2K2SubscriptionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare.CloudflareK2K2SubscriptionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsCustomNameserversTcnsResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsCustomNameserversTcnsResponseCollection.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.DnsCustomNameserversCustomNS2]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.DnsCustomNameserversCustomNS2]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.DnsCustomNameserversTcnsResponseCollection.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.DnsCustomNameserversCustomNS2]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.DnsCustomNameserversTcnsResponseCollection.Success {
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

extension Cloudflare.DnsCustomNameserversTcnsResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsCustomNameserversTcnsResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsCustomNameserversTcnsResponseSingle.Success
        public var result: Cloudflare.DnsCustomNameserversCustomNS2?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DnsCustomNameserversCustomNS2? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.DnsCustomNameserversTcnsResponseSingle.Success,
            result: Cloudflare.DnsCustomNameserversCustomNS2?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.DnsCustomNameserversTcnsResponseSingle.Success {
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

extension Cloudflare.DnsCustomNameserversTcnsResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsCustomNameserversEmptyResponse3: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsCustomNameserversEmptyResponse3.Success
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
            success: Cloudflare.DnsCustomNameserversEmptyResponse3.Success,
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

extension Cloudflare.DnsCustomNameserversEmptyResponse3.Success {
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

extension Cloudflare.DnsCustomNameserversEmptyResponse3 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsBillingHistoryCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.BillSubsBillingHistory]
        public let success: Cloudflare.BillSubsBillingHistoryCollection.Success
        public var resultInfo: Cloudflare.BillSubsResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.BillSubsBillingHistory], resultInfo: Cloudflare.BillSubsResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.BillSubsBillingHistory],
            success: Cloudflare.BillSubsBillingHistoryCollection.Success,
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

extension Cloudflare.BillSubsBillingHistoryCollection.Success {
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

extension Cloudflare.BillSubsBillingHistoryCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CpsCommunicationPreferencesResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CpsApiResponseMessage]
        public var messages: [Cloudflare.CpsApiResponseMessage]
        public var result: Cloudflare.CpsCommunicationPreferences
        public var success: Bool

        public init(errors: [Cloudflare.CpsApiResponseMessage], messages: [Cloudflare.CpsApiResponseMessage], result: Cloudflare.CpsCommunicationPreferences, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsUserSubscriptionResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.BillSubsSubscription]
        public let success: Cloudflare.BillSubsUserSubscriptionResponseCollection.Success
        public var resultInfo: Cloudflare.BillSubsResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.BillSubsSubscription], resultInfo: Cloudflare.BillSubsResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.BillSubsSubscription],
            success: Cloudflare.BillSubsUserSubscriptionResponseCollection.Success,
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

extension Cloudflare.BillSubsUserSubscriptionResponseCollection.Success {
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

extension Cloudflare.BillSubsUserSubscriptionResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessResponseCollection20: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessResponseCollection20.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AccessCa2]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AccessCa2]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AccessResponseCollection20.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AccessCa2]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AccessResponseCollection20.Success {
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

extension Cloudflare.AccessResponseCollection20 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSingleResponse20: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessSingleResponse20.Success
        public var result: Cloudflare.AccessCa2?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessCa2? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessSingleResponse20.Success, result: Cloudflare.AccessCa2?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessSingleResponse20.Success {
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

extension Cloudflare.AccessSingleResponse20 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessResponseCollectionHostnames2: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessResponseCollectionHostnames2.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AccessSettings2]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AccessSettings2]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AccessResponseCollectionHostnames2.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AccessSettings2]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AccessResponseCollectionHostnames2.Success {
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

extension Cloudflare.AccessResponseCollectionHostnames2 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessResponseCollection21: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessResponseCollection21.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AccessCertificates3]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AccessCertificates3]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AccessResponseCollection21.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AccessCertificates3]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AccessResponseCollection21.Success {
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

extension Cloudflare.AccessResponseCollection21 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSingleResponse21: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessSingleResponse21.Success
        public var result: Cloudflare.AccessCertificates3?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessCertificates3? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessSingleResponse21.Success, result: Cloudflare.AccessCertificates3?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessSingleResponse21.Success {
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

extension Cloudflare.AccessSingleResponse21 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessResponseCollection17: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessResponseCollection17.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AccessResponseCollection17.Result]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AccessResponseCollection17.Result]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AccessResponseCollection17.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AccessResponseCollection17.Result]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AccessResponseCollection17.Success {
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

extension Cloudflare.AccessResponseCollection17.Result {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("duo") { return .accessDuo2(try Cloudflare.AccessDuo2.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("onetimepin") { return .accessOnetimepin2(try Cloudflare.AccessOnetimepin2.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("cloudflare") { return .accessCloudflare2(try Cloudflare.AccessCloudflare2.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessAzureAd2(try Cloudflare.AccessAzureAD2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessCentrify2(try Cloudflare.AccessCentrify2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessFacebook2(try Cloudflare.AccessFacebook2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessGithub2(try Cloudflare.AccessGithub2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessGoogle2(try Cloudflare.AccessGoogle2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessGoogleApps2(try Cloudflare.AccessGoogleApps2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessLinkedin2(try Cloudflare.AccessLinkedin2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessOidc2(try Cloudflare.AccessOidc2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessOkta2(try Cloudflare.AccessOkta2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessOnelogin2(try Cloudflare.AccessOnelogin2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessPingone2(try Cloudflare.AccessPingone2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessSaml2(try Cloudflare.AccessSaml2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) { return .accessYandex2(try Cloudflare.AccessYandex2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessAzureAd2(let value): try Cloudflare.AccessAzureAD2.coder.json(value)
                case .accessCentrify2(let value): try Cloudflare.AccessCentrify2.coder.json(value)
                case .accessFacebook2(let value): try Cloudflare.AccessFacebook2.coder.json(value)
                case .accessGithub2(let value): try Cloudflare.AccessGithub2.coder.json(value)
                case .accessGoogle2(let value): try Cloudflare.AccessGoogle2.coder.json(value)
                case .accessGoogleApps2(let value): try Cloudflare.AccessGoogleApps2.coder.json(value)
                case .accessLinkedin2(let value): try Cloudflare.AccessLinkedin2.coder.json(value)
                case .accessOidc2(let value): try Cloudflare.AccessOidc2.coder.json(value)
                case .accessDuo2(let value): try Cloudflare.AccessDuo2.coder.json(value)
                case .accessOkta2(let value): try Cloudflare.AccessOkta2.coder.json(value)
                case .accessOnelogin2(let value): try Cloudflare.AccessOnelogin2.coder.json(value)
                case .accessPingone2(let value): try Cloudflare.AccessPingone2.coder.json(value)
                case .accessSaml2(let value): try Cloudflare.AccessSaml2.coder.json(value)
                case .accessYandex2(let value): try Cloudflare.AccessYandex2.coder.json(value)
                case .accessOnetimepin2(let value): try Cloudflare.AccessOnetimepin2.coder.json(value)
                case .accessCloudflare2(let value): try Cloudflare.AccessCloudflare2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessResponseCollection17 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.AccessResponseCollection17 {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case accessAzureAd2(Cloudflare.AccessAzureAD2)
        indirect case accessCentrify2(Cloudflare.AccessCentrify2)
        indirect case accessFacebook2(Cloudflare.AccessFacebook2)
        indirect case accessGithub2(Cloudflare.AccessGithub2)
        indirect case accessGoogle2(Cloudflare.AccessGoogle2)
        indirect case accessGoogleApps2(Cloudflare.AccessGoogleApps2)
        indirect case accessLinkedin2(Cloudflare.AccessLinkedin2)
        indirect case accessOidc2(Cloudflare.AccessOidc2)
        indirect case accessDuo2(Cloudflare.AccessDuo2)
        indirect case accessOkta2(Cloudflare.AccessOkta2)
        indirect case accessOnelogin2(Cloudflare.AccessOnelogin2)
        indirect case accessPingone2(Cloudflare.AccessPingone2)
        indirect case accessSaml2(Cloudflare.AccessSaml2)
        indirect case accessYandex2(Cloudflare.AccessYandex2)
        indirect case accessOnetimepin2(Cloudflare.AccessOnetimepin2)
        indirect case accessCloudflare2(Cloudflare.AccessCloudflare2)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSingleResponse16: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessSingleResponse16.Success
        public var result: Cloudflare.AccessOrganizations2?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessOrganizations2? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessSingleResponse16.Success, result: Cloudflare.AccessOrganizations2?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessSingleResponse16.Success {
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

extension Cloudflare.AccessSingleResponse16 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessResponseCollection19: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessResponseCollection19.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AccessServiceTokens2]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AccessServiceTokens2]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AccessResponseCollection19.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AccessServiceTokens2]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AccessResponseCollection19.Success {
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

extension Cloudflare.AccessResponseCollection19 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
