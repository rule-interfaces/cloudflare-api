public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicCf1SiteRampsCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.MagicCf1SiteRamp]
        public let success: Cloudflare.MagicCf1SiteRampsCollectionResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.MagicCf1SiteRamp]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.MagicCf1SiteRamp], success: Cloudflare.MagicCf1SiteRampsCollectionResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicCf1SiteRampsCollectionResponse.Success {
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

extension Cloudflare.MagicCf1SiteRampsCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicCf1SiteRampSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicCf1SiteRamp
        public let success: Cloudflare.MagicCf1SiteRampSingleResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicCf1SiteRamp) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicCf1SiteRamp, success: Cloudflare.MagicCf1SiteRampSingleResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicCf1SiteRampSingleResponse.Success {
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

extension Cloudflare.MagicCf1SiteRampSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicCf1SitesCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.MagicCf1Site]
        public let success: Cloudflare.MagicCf1SitesCollectionResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.MagicCf1Site]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.MagicCf1Site], success: Cloudflare.MagicCf1SitesCollectionResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicCf1SitesCollectionResponse.Success {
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

extension Cloudflare.MagicCf1SitesCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicCf1SiteSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicCf1Site
        public let success: Cloudflare.MagicCf1SiteSingleResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicCf1Site) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicCf1Site, success: Cloudflare.MagicCf1SiteSingleResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicCf1SiteSingleResponse.Success {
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

extension Cloudflare.MagicCf1SiteSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnConnectorInterruptsListResponse: Hashable, Sendable, JSON.Coded {
        public var messages: [Cloudflare.MconnCodedMessage]
        public var success: Bool
        public var errors: [Cloudflare.MconnCodedMessage]
        public var result: [Cloudflare.MconnConnectorInterruptsResult]

        public init(messages: [Cloudflare.MconnCodedMessage], success: Bool, errors: [Cloudflare.MconnCodedMessage], result: [Cloudflare.MconnConnectorInterruptsResult]) {
            self.messages = messages
            self.success = success
            self.errors = errors
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnConnectorInterruptsCreateResponse: Hashable, Sendable, JSON.Coded {
        public var messages: [Cloudflare.MconnCodedMessage]
        public var success: Bool
        public var errors: [Cloudflare.MconnCodedMessage]
        public var result: Cloudflare.MconnConnectorInterruptsResult

        public init(messages: [Cloudflare.MconnCodedMessage], success: Bool, errors: [Cloudflare.MconnCodedMessage], result: Cloudflare.MconnConnectorInterruptsResult) {
            self.messages = messages
            self.success = success
            self.errors = errors
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetryCustomerEventsListSuccess: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var result: Cloudflare.MconnTelemetryCustomerEventsListResult
        public var errors: [Cloudflare.MconnTelemetryCodedMessage]?
        public var messages: [Cloudflare.MconnTelemetryCodedMessage]?

        public init(
            success: Bool,
            result: Cloudflare.MconnTelemetryCustomerEventsListResult,
            errors: [Cloudflare.MconnTelemetryCodedMessage]? = nil,
            messages: [Cloudflare.MconnTelemetryCodedMessage]? = nil
        ) {
            self.success = success
            self.result = result
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetryCustomerEventsGetSuccess: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var result: Cloudflare.MconnTelemetryRecordedEvent
        public var errors: [Cloudflare.MconnTelemetryCodedMessage]?
        public var messages: [Cloudflare.MconnTelemetryCodedMessage]?

        public init(success: Bool, result: Cloudflare.MconnTelemetryRecordedEvent, errors: [Cloudflare.MconnTelemetryCodedMessage]? = nil, messages: [Cloudflare.MconnTelemetryCodedMessage]? = nil) {
            self.success = success
            self.result = result
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnTelemetryCustomerSnapshotsListSuccess: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var result: Cloudflare.MconnTelemetryCustomerSnapshotsListResult
        public var errors: [Cloudflare.MconnTelemetryCodedMessage]?
        public var messages: [Cloudflare.MconnTelemetryCodedMessage]?

        public init(
            success: Bool,
            result: Cloudflare.MconnTelemetryCustomerSnapshotsListResult,
            errors: [Cloudflare.MconnTelemetryCodedMessage]? = nil,
            messages: [Cloudflare.MconnTelemetryCodedMessage]? = nil
        ) {
            self.success = success
            self.result = result
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnCustomerConnectorsListResponse: Hashable, Sendable, JSON.Coded {
        public var messages: [Cloudflare.MconnCodedMessage]
        public var success: Bool
        public var errors: [Cloudflare.MconnCodedMessage]
        public var result: [Cloudflare.MconnCustomerConnector]

        public init(messages: [Cloudflare.MconnCodedMessage], success: Bool, errors: [Cloudflare.MconnCodedMessage], result: [Cloudflare.MconnCustomerConnector]) {
            self.messages = messages
            self.success = success
            self.errors = errors
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnCustomerConnectorsCreateResponse: Hashable, Sendable, JSON.Coded {
        public var messages: [Cloudflare.MconnCodedMessage]
        public var success: Bool
        public var errors: [Cloudflare.MconnCodedMessage]
        public var result: Cloudflare.MconnCustomerConnector

        public init(messages: [Cloudflare.MconnCodedMessage], success: Bool, errors: [Cloudflare.MconnCodedMessage], result: Cloudflare.MconnCustomerConnector) {
            self.messages = messages
            self.success = success
            self.errors = errors
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnCustomerConnectorsGetResponse: Hashable, Sendable, JSON.Coded {
        public var messages: [Cloudflare.MconnCodedMessage]
        public var success: Bool
        public var errors: [Cloudflare.MconnCodedMessage]
        public var result: Cloudflare.MconnCustomerConnector

        public init(messages: [Cloudflare.MconnCodedMessage], success: Bool, errors: [Cloudflare.MconnCodedMessage], result: Cloudflare.MconnCustomerConnector) {
            self.messages = messages
            self.success = success
            self.errors = errors
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnCustomerConnectorsUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var messages: [Cloudflare.MconnCodedMessage]
        public var success: Bool
        public var errors: [Cloudflare.MconnCodedMessage]
        public var result: Cloudflare.MconnCustomerConnector

        public init(messages: [Cloudflare.MconnCodedMessage], success: Bool, errors: [Cloudflare.MconnCodedMessage], result: Cloudflare.MconnCustomerConnector) {
            self.messages = messages
            self.success = success
            self.errors = errors
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnCustomerConnectorsEditResponse: Hashable, Sendable, JSON.Coded {
        public var messages: [Cloudflare.MconnCodedMessage]
        public var success: Bool
        public var errors: [Cloudflare.MconnCodedMessage]
        public var result: Cloudflare.MconnCustomerConnector

        public init(messages: [Cloudflare.MconnCodedMessage], success: Bool, errors: [Cloudflare.MconnCodedMessage], result: Cloudflare.MconnCustomerConnector) {
            self.messages = messages
            self.success = success
            self.errors = errors
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MconnCustomerConnectorsDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var messages: [Cloudflare.MconnCodedMessage]
        public var success: Bool
        public var errors: [Cloudflare.MconnCodedMessage]
        public var result: Cloudflare.MconnCustomerConnector

        public init(messages: [Cloudflare.MconnCodedMessage], success: Bool, errors: [Cloudflare.MconnCodedMessage], result: Cloudflare.MconnCustomerConnector) {
            self.messages = messages
            self.success = success
            self.errors = errors
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicIpsecTunnelsPskResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicIpsecTunnelsPskResponse.Result
        public let success: Cloudflare.MagicIpsecTunnelsPskResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicIpsecTunnelsPskResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicIpsecTunnelsPskResponse.Result,
            success: Cloudflare.MagicIpsecTunnelsPskResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicIpsecTunnelsPskResponse.Success {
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

extension Cloudflare.MagicIpsecTunnelsPskResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var successfullyAppliedPsks: [String: Cloudflare.MagicIpsecTunnelAppliedPsk]?
        public var unappliedPsks: [String: String]?

        public init(successfullyAppliedPsks: [String: Cloudflare.MagicIpsecTunnelAppliedPsk]? = nil, unappliedPsks: [String: String]? = nil) {
            self.successfullyAppliedPsks = successfullyAppliedPsks
            self.unappliedPsks = unappliedPsks
        }
    }
}

extension Cloudflare.MagicIpsecTunnelsPskResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicRedundancyGroupsCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicRedundancyGroupsCollectionResponse.Result
        public let success: Cloudflare.MagicRedundancyGroupsCollectionResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicRedundancyGroupsCollectionResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicRedundancyGroupsCollectionResponse.Result,
            success: Cloudflare.MagicRedundancyGroupsCollectionResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicRedundancyGroupsCollectionResponse.Success {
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

extension Cloudflare.MagicRedundancyGroupsCollectionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var redundancyGroups: [Cloudflare.MagicRedundancyGroupWithMembers]?

        public init(redundancyGroups: [Cloudflare.MagicRedundancyGroupWithMembers]? = nil) {
            self.redundancyGroups = redundancyGroups
        }
    }
}

extension Cloudflare.MagicRedundancyGroupsCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicRedundancyGroupWithMembersResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicRedundancyGroupWithMembers
        public let success: Cloudflare.MagicRedundancyGroupWithMembersResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicRedundancyGroupWithMembers) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicRedundancyGroupWithMembers,
            success: Cloudflare.MagicRedundancyGroupWithMembersResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicRedundancyGroupWithMembersResponse.Success {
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

extension Cloudflare.MagicRedundancyGroupWithMembersResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicRoutesCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicRoutesCollectionResponse.Result
        public let success: Cloudflare.MagicRoutesCollectionResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicRoutesCollectionResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicRoutesCollectionResponse.Result,
            success: Cloudflare.MagicRoutesCollectionResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicRoutesCollectionResponse.Success {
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

extension Cloudflare.MagicRoutesCollectionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var routes: [Cloudflare.MagicRoute]?

        public init(routes: [Cloudflare.MagicRoute]? = nil) {
            self.routes = routes
        }
    }
}

extension Cloudflare.MagicRoutesCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicCreateRouteResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicRoute
        public let success: Cloudflare.MagicCreateRouteResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicRoute) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicRoute, success: Cloudflare.MagicCreateRouteResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicCreateRouteResponse.Success {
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

extension Cloudflare.MagicCreateRouteResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicMultipleRouteModifiedResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicMultipleRouteModifiedResponse.Result
        public let success: Cloudflare.MagicMultipleRouteModifiedResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicMultipleRouteModifiedResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicMultipleRouteModifiedResponse.Result,
            success: Cloudflare.MagicMultipleRouteModifiedResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicMultipleRouteModifiedResponse.Success {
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

extension Cloudflare.MagicMultipleRouteModifiedResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var modified: Bool?
        public var modifiedRoutes: [Cloudflare.MagicRoute]?

        public init(modified: Bool? = nil, modifiedRoutes: [Cloudflare.MagicRoute]? = nil) {
            self.modified = modified
            self.modifiedRoutes = modifiedRoutes
        }
    }
}

extension Cloudflare.MagicMultipleRouteModifiedResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicMultipleRouteDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicMultipleRouteDeleteResponse.Result
        public let success: Cloudflare.MagicMultipleRouteDeleteResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicMultipleRouteDeleteResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicMultipleRouteDeleteResponse.Result,
            success: Cloudflare.MagicMultipleRouteDeleteResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicMultipleRouteDeleteResponse.Success {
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

extension Cloudflare.MagicMultipleRouteDeleteResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool?
        public var deletedRoutes: [Cloudflare.MagicRoute]?

        public init(deleted: Bool? = nil, deletedRoutes: [Cloudflare.MagicRoute]? = nil) {
            self.deleted = deleted
            self.deletedRoutes = deletedRoutes
        }
    }
}

extension Cloudflare.MagicMultipleRouteDeleteResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicRouteSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicRouteSingleResponse.Result
        public let success: Cloudflare.MagicRouteSingleResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicRouteSingleResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicRouteSingleResponse.Result, success: Cloudflare.MagicRouteSingleResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicRouteSingleResponse.Success {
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

extension Cloudflare.MagicRouteSingleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var route: Cloudflare.MagicRoute?

        public init(route: Cloudflare.MagicRoute? = nil) {
            self.route = route
        }
    }
}

extension Cloudflare.MagicRouteSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicRouteModifiedResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicRouteModifiedResponse.Result
        public let success: Cloudflare.MagicRouteModifiedResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicRouteModifiedResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicRouteModifiedResponse.Result,
            success: Cloudflare.MagicRouteModifiedResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicRouteModifiedResponse.Success {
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

extension Cloudflare.MagicRouteModifiedResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var modified: Bool?
        public var modifiedRoute: Cloudflare.MagicRoute?

        public init(modified: Bool? = nil, modifiedRoute: Cloudflare.MagicRoute? = nil) {
            self.modified = modified
            self.modifiedRoute = modifiedRoute
        }
    }
}

extension Cloudflare.MagicRouteModifiedResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicRouteDeletedResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicRouteDeletedResponse.Result
        public let success: Cloudflare.MagicRouteDeletedResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicRouteDeletedResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.MagicRouteDeletedResponse.Result,
            success: Cloudflare.MagicRouteDeletedResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicRouteDeletedResponse.Success {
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

extension Cloudflare.MagicRouteDeletedResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool?
        public var deletedRoute: Cloudflare.MagicRoute?

        public init(deleted: Bool? = nil, deletedRoute: Cloudflare.MagicRoute? = nil) {
            self.deleted = deleted
            self.deletedRoute = deletedRoute
        }
    }
}

extension Cloudflare.MagicRouteDeletedResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicLanStaticAddressing: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var dhcpRelay: Cloudflare.MagicLanDhcpRelay?
        public var dhcpServer: Cloudflare.MagicLanDhcpServer?
        public var secondaryAddress: String?
        public var virtualAddress: String?

        public init(address: String, dhcpRelay: Cloudflare.MagicLanDhcpRelay? = nil, dhcpServer: Cloudflare.MagicLanDhcpServer? = nil, secondaryAddress: String? = nil, virtualAddress: String? = nil) {
            self.address = address
            self.dhcpRelay = dhcpRelay
            self.dhcpServer = dhcpServer
            self.secondaryAddress = secondaryAddress
            self.virtualAddress = virtualAddress
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicWansCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.MagicWan]
        public let success: Cloudflare.MagicWansCollectionResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.MagicWan]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.MagicWan], success: Cloudflare.MagicWansCollectionResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicWansCollectionResponse.Success {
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

extension Cloudflare.MagicWansCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
