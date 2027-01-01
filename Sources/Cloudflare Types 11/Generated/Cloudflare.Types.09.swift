public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
import Coder_Macros
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarDomainSearchResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RegistrarSandboxMessages2]
        public var messages: [Cloudflare.RegistrarSandboxMessages2]
        public var result: Cloudflare.RegistrarDomainSearchResponse.Result
        public let success: Cloudflare.RegistrarDomainSearchResponse.Success

        public init(errors: [Cloudflare.RegistrarSandboxMessages2], messages: [Cloudflare.RegistrarSandboxMessages2], result: Cloudflare.RegistrarDomainSearchResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RegistrarSandboxMessages2],
            messages: [Cloudflare.RegistrarSandboxMessages2],
            result: Cloudflare.RegistrarDomainSearchResponse.Result,
            success: Cloudflare.RegistrarDomainSearchResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RegistrarDomainSearchResponse.Success {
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

extension Cloudflare.RegistrarDomainSearchResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var domains: [Cloudflare.RegistrarDomainSearchResult]

        public init(domains: [Cloudflare.RegistrarDomainSearchResult]) {
            self.domains = domains
        }
    }
}

extension Cloudflare.RegistrarDomainSearchResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarDomainTransferCheckResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RegistrarSandboxMessages2]
        public var messages: [Cloudflare.RegistrarSandboxMessages2]
        public var result: Cloudflare.RegistrarDomainTransferCheckResponse.Result
        public let success: Cloudflare.RegistrarDomainTransferCheckResponse.Success

        public init(errors: [Cloudflare.RegistrarSandboxMessages2], messages: [Cloudflare.RegistrarSandboxMessages2], result: Cloudflare.RegistrarDomainTransferCheckResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RegistrarSandboxMessages2],
            messages: [Cloudflare.RegistrarSandboxMessages2],
            result: Cloudflare.RegistrarDomainTransferCheckResponse.Result,
            success: Cloudflare.RegistrarDomainTransferCheckResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RegistrarDomainTransferCheckResponse.Success {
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

extension Cloudflare.RegistrarDomainTransferCheckResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var domains: [String: Cloudflare.RegistrarDomainTransferCheckResult]

        public init(domains: [String: Cloudflare.RegistrarDomainTransferCheckResult]) {
            self.domains = domains
        }
    }
}

extension Cloudflare.RegistrarDomainTransferCheckResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarExtensionResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RegistrarSandboxMessages2]
        public var messages: [Cloudflare.RegistrarSandboxMessages2]
        public var result: [Cloudflare.RegistrarExtensionItem]
        public let success: Cloudflare.RegistrarExtensionResponseCollection.Success
        public var resultInfo: Cloudflare.ResultInfo8?

        public init(
            errors: [Cloudflare.RegistrarSandboxMessages2],
            messages: [Cloudflare.RegistrarSandboxMessages2],
            result: [Cloudflare.RegistrarExtensionItem],
            resultInfo: Cloudflare.ResultInfo8? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RegistrarSandboxMessages2],
            messages: [Cloudflare.RegistrarSandboxMessages2],
            result: [Cloudflare.RegistrarExtensionItem],
            success: Cloudflare.RegistrarExtensionResponseCollection.Success,
            resultInfo: Cloudflare.ResultInfo8?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.RegistrarExtensionResponseCollection.Success {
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

extension Cloudflare.RegistrarExtensionResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarExtensionResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RegistrarSandboxMessages2]
        public var messages: [Cloudflare.RegistrarSandboxMessages2]
        public var result: Cloudflare.RegistrarExtensionItem
        public let success: Cloudflare.RegistrarExtensionResponseSingle.Success

        public init(errors: [Cloudflare.RegistrarSandboxMessages2], messages: [Cloudflare.RegistrarSandboxMessages2], result: Cloudflare.RegistrarExtensionItem) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RegistrarSandboxMessages2],
            messages: [Cloudflare.RegistrarSandboxMessages2],
            result: Cloudflare.RegistrarExtensionItem,
            success: Cloudflare.RegistrarExtensionResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RegistrarExtensionResponseSingle.Success {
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

extension Cloudflare.RegistrarExtensionResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarRegistrationContactsUpdateStatusResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RegistrarSandboxMessages2]
        public var messages: [Cloudflare.RegistrarSandboxMessages2]
        public var result: Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle.Result
        public let success: Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle.Success

        public init(
            errors: [Cloudflare.RegistrarSandboxMessages2],
            messages: [Cloudflare.RegistrarSandboxMessages2],
            result: Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RegistrarSandboxMessages2],
            messages: [Cloudflare.RegistrarSandboxMessages2],
            result: Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle.Result,
            success: Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle.Result.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "in_progress": .inProgress
            case "action_required": .actionRequired
            case "blocked": .blocked
            case "succeeded": .succeeded
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .inProgress: "in_progress"
        case .actionRequired: "action_required"
        case .blocked: "blocked"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle.Result {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case actionRequired
        case blocked
        case succeeded
        case failed
        case other(String)
    }
}

extension Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle.Success {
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

extension Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var completed: Bool
        public var context: Cloudflare.RegistrarRegistrationContactsUpdateContext
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var links: Cloudflare.RegistrarWorkflowLinks
        public var state: Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle.Result.State
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var error: Cloudflare.RegistrarWorkflowError?

        public init(
            completed: Bool,
            context: Cloudflare.RegistrarRegistrationContactsUpdateContext,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            links: Cloudflare.RegistrarWorkflowLinks,
            state: Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle.Result.State,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            error: Cloudflare.RegistrarWorkflowError? = nil
        ) {
            self.completed = completed
            self.context = context
            self.createdAt = createdAt
            self.links = links
            self.state = state
            self.updatedAt = updatedAt
            self.error = error
        }
    }
}

extension Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarRegistrationContactsByRolePatch: Hashable, Sendable, JSON.Coded {
        public var administrator: Cloudflare.RegistrarRegistrationContactPatch?
        public var billing: Cloudflare.RegistrarRegistrationContactPatch?
        public var registrant: Cloudflare.RegistrarRegistrationContactPatch?
        public var technical: Cloudflare.RegistrarRegistrationContactPatch?

        @inline(never)
        public init(
            administrator: Cloudflare.RegistrarRegistrationContactPatch? = nil,
            billing: Cloudflare.RegistrarRegistrationContactPatch? = nil,
            registrant: Cloudflare.RegistrarRegistrationContactPatch? = nil,
            technical: Cloudflare.RegistrarRegistrationContactPatch? = nil
        ) {
            self.administrator = administrator
            self.billing = billing
            self.registrant = registrant
            self.technical = technical
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarWorkflowStatusResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RegistrarSandboxMessages2]
        public var messages: [Cloudflare.RegistrarSandboxMessages2]
        public var result: Cloudflare.RegistrarWorkflowStatus
        public let success: Cloudflare.RegistrarWorkflowStatusResponseSingle.Success

        public init(errors: [Cloudflare.RegistrarSandboxMessages2], messages: [Cloudflare.RegistrarSandboxMessages2], result: Cloudflare.RegistrarWorkflowStatus) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RegistrarSandboxMessages2],
            messages: [Cloudflare.RegistrarSandboxMessages2],
            result: Cloudflare.RegistrarWorkflowStatus,
            success: Cloudflare.RegistrarWorkflowStatusResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RegistrarWorkflowStatusResponseSingle.Success {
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

extension Cloudflare.RegistrarWorkflowStatusResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarRegistrationResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RegistrarSandboxMessages2]
        public var messages: [Cloudflare.RegistrarSandboxMessages2]
        public var result: [Cloudflare.RegistrarRegistration]
        public let success: Cloudflare.RegistrarRegistrationResponseCollection.Success
        public var resultInfo: Cloudflare.RegistrarCursorResultInfo

        public init(
            errors: [Cloudflare.RegistrarSandboxMessages2],
            messages: [Cloudflare.RegistrarSandboxMessages2],
            result: [Cloudflare.RegistrarRegistration],
            resultInfo: Cloudflare.RegistrarCursorResultInfo
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RegistrarSandboxMessages2],
            messages: [Cloudflare.RegistrarSandboxMessages2],
            result: [Cloudflare.RegistrarRegistration],
            success: Cloudflare.RegistrarRegistrationResponseCollection.Success,
            resultInfo: Cloudflare.RegistrarCursorResultInfo
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.RegistrarRegistrationResponseCollection.Success {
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

extension Cloudflare.RegistrarRegistrationResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarRegistrationContact: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var phone: String
        public var postalInfo: Cloudflare.RegistrarRegistrationContactPostalInfo
        public var fax: String?

        public init(email: Coder::Coder.Text<Email::Email.Address>, phone: String, postalInfo: Cloudflare.RegistrarRegistrationContactPostalInfo, fax: String? = nil) {
            self.email = email
            self.phone = phone
            self.postalInfo = postalInfo
            self.fax = fax
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarRegistrationResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.RegistrarSandboxMessages2]
        public var messages: [Cloudflare.RegistrarSandboxMessages2]
        public var result: Cloudflare.RegistrarRegistration
        public let success: Cloudflare.RegistrarRegistrationResponseSingle.Success

        public init(errors: [Cloudflare.RegistrarSandboxMessages2], messages: [Cloudflare.RegistrarSandboxMessages2], result: Cloudflare.RegistrarRegistration) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.RegistrarSandboxMessages2],
            messages: [Cloudflare.RegistrarSandboxMessages2],
            result: Cloudflare.RegistrarRegistration,
            success: Cloudflare.RegistrarRegistrationResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.RegistrarRegistrationResponseSingle.Success {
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

extension Cloudflare.RegistrarRegistrationResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamCollectionRoleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamCollectionRoleResponse.Success
        public var resultInfo: Cloudflare.IamResultInfo?
        public var result: [Cloudflare.IamRole]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.IamResultInfo? = nil, result: [Cloudflare.IamRole]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.IamCollectionRoleResponse.Success,
            resultInfo: Cloudflare.IamResultInfo?,
            result: [Cloudflare.IamRole]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.IamCollectionRoleResponse.Success {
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

extension Cloudflare.IamCollectionRoleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamSingleRoleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamSingleRoleResponse.Success
        public var result: Cloudflare.IamRole?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IamRole? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.IamSingleRoleResponse.Success, result: Cloudflare.IamRole?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.IamSingleRoleResponse.Success {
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

extension Cloudflare.IamSingleRoleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListsBulkOperationResponseSingle: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.ListsOperation
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.ListsBulkOperationResponseSingle.Success

        public init(result: Cloudflare.ListsOperation, errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage]) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(result: Cloudflare.ListsOperation, errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Cloudflare.ListsBulkOperationResponseSingle.Success) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare.ListsBulkOperationResponseSingle.Success {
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

extension Cloudflare.ListsBulkOperationResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScimGroupListResponse: Hashable, Sendable, JSON.Coded {
        @Named("Resources")
        public var resources: [Cloudflare.IamScimGroupSummary]
        public var schemas: [String]
        @Named("totalResults")
        public var totalResults: Int64
        @Named("itemsPerPage")
        public var itemsPerPage: Int64?
        @Named("startIndex")
        public var startIndex: Int64?

        public init(resources: [Cloudflare.IamScimGroupSummary], schemas: [String], totalResults: Int64, itemsPerPage: Int64? = nil, startIndex: Int64? = nil) {
            self.resources = resources
            self.schemas = schemas
            self.totalResults = totalResults
            self.itemsPerPage = itemsPerPage
            self.startIndex = startIndex
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScimResourceTypeListResponse: Hashable, Sendable, JSON.Coded {
        @Named("Resources")
        public var resources: [Cloudflare.IamScimResourceType]
        public var schemas: [String]
        @Named("totalResults")
        public var totalResults: Int64
        @Named("itemsPerPage")
        public var itemsPerPage: Int64?
        @Named("startIndex")
        public var startIndex: Int64?

        public init(resources: [Cloudflare.IamScimResourceType], schemas: [String], totalResults: Int64, itemsPerPage: Int64? = nil, startIndex: Int64? = nil) {
            self.resources = resources
            self.schemas = schemas
            self.totalResults = totalResults
            self.itemsPerPage = itemsPerPage
            self.startIndex = startIndex
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScimSchemaListResponse: Hashable, Sendable, JSON.Coded {
        @Named("Resources")
        public var resources: [Cloudflare.IamScimSchema]
        public var schemas: [String]
        @Named("totalResults")
        public var totalResults: Int64
        @Named("itemsPerPage")
        public var itemsPerPage: Int64?
        @Named("startIndex")
        public var startIndex: Int64?

        public init(resources: [Cloudflare.IamScimSchema], schemas: [String], totalResults: Int64, itemsPerPage: Int64? = nil, startIndex: Int64? = nil) {
            self.resources = resources
            self.schemas = schemas
            self.totalResults = totalResults
            self.itemsPerPage = itemsPerPage
            self.startIndex = startIndex
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScimUserListResponse: Hashable, Sendable, JSON.Coded {
        @Named("Resources")
        public var resources: [Cloudflare.IamScimUser]
        public var schemas: [String]
        @Named("totalResults")
        public var totalResults: Int64
        @Named("itemsPerPage")
        public var itemsPerPage: Int64?
        @Named("startIndex")
        public var startIndex: Int64?

        public init(resources: [Cloudflare.IamScimUser], schemas: [String], totalResults: Int64, itemsPerPage: Int64? = nil, startIndex: Int64? = nil) {
            self.resources = resources
            self.schemas = schemas
            self.totalResults = totalResults
            self.itemsPerPage = itemsPerPage
            self.startIndex = startIndex
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSharingShareRecipientResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ResourceSharingV4error]
        public var success: Bool
        public var resultInfo: Cloudflare.ResourceSharingResultInfo?
        public var result: [Cloudflare.ResourceSharingShareRecipientObject]?

        public init(
            errors: [Cloudflare.ResourceSharingV4error],
            success: Bool,
            resultInfo: Cloudflare.ResourceSharingResultInfo? = nil,
            result: [Cloudflare.ResourceSharingShareRecipientObject]? = nil
        ) {
            self.errors = errors
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSharingShareRecipientResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ResourceSharingV4error]
        public var success: Bool
        public var result: Cloudflare.ResourceSharingShareRecipientObject?

        public init(errors: [Cloudflare.ResourceSharingV4error], success: Bool, result: Cloudflare.ResourceSharingShareRecipientObject? = nil) {
            self.errors = errors
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSharingShareResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ResourceSharingV4error]
        public var success: Bool
        public var resultInfo: Cloudflare.ResourceSharingResultInfo?
        public var result: [Cloudflare.ResourceSharingShareObject]?

        public init(errors: [Cloudflare.ResourceSharingV4error], success: Bool, resultInfo: Cloudflare.ResourceSharingResultInfo? = nil, result: [Cloudflare.ResourceSharingShareObject]? = nil) {
            self.errors = errors
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSharingShareResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ResourceSharingV4error]
        public var success: Bool
        public var result: Cloudflare.ResourceSharingShareObject?

        public init(errors: [Cloudflare.ResourceSharingV4error], success: Bool, result: Cloudflare.ResourceSharingShareObject? = nil) {
            self.errors = errors
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare {
    public enum R2SlurperSourceJobSchema: Hashable, Sendable, JSON.Coded {
        indirect case r2SlurperS3SourceSchema(Cloudflare.R2SlurperS3SourceSchema)
        indirect case r2SlurperGcsSourceSchema(Cloudflare.R2SlurperGCSSourceSchema)
        indirect case r2SlurperR2SourceSchema(Cloudflare.R2SlurperR2SourceSchema)
        case other(JSON)
    }
}

extension Cloudflare.R2SlurperSourceJobSchema {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["vendor"] == .string("s3") { return .r2SlurperS3SourceSchema(try Cloudflare.R2SlurperS3SourceSchema.coder.parse(json: json)) }
                if json.isObject && json["vendor"] == .string("gcs") { return .r2SlurperGcsSourceSchema(try Cloudflare.R2SlurperGCSSourceSchema.coder.parse(json: json)) }
                if json.isObject && json["vendor"] == .string("r2") { return .r2SlurperR2SourceSchema(try Cloudflare.R2SlurperR2SourceSchema.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .r2SlurperS3SourceSchema(let value): try Cloudflare.R2SlurperS3SourceSchema.coder.json(value)
                case .r2SlurperGcsSourceSchema(let value): try Cloudflare.R2SlurperGCSSourceSchema.coder.json(value)
                case .r2SlurperR2SourceSchema(let value): try Cloudflare.R2SlurperR2SourceSchema.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamSsoConnectorCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamSsoConnectorCollectionResponse.Success
        public var resultInfo: Cloudflare.IamResultInfo?
        public var result: [Cloudflare.IamSsoConnector]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.IamResultInfo? = nil, result: [Cloudflare.IamSsoConnector]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.IamSsoConnectorCollectionResponse.Success,
            resultInfo: Cloudflare.IamResultInfo?,
            result: [Cloudflare.IamSsoConnector]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.IamSsoConnectorCollectionResponse.Success {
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

extension Cloudflare.IamSsoConnectorCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamSsoConnectorResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamSsoConnectorResponse.Success
        public var result: Cloudflare.IamSsoConnector?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IamSsoConnector? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.IamSsoConnectorResponse.Success, result: Cloudflare.IamSsoConnector?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.IamSsoConnectorResponse.Success {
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

extension Cloudflare.IamSsoConnectorResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamApiResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamApiResponseSingle.Success

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message]) {
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.IamApiResponseSingle.Success) {
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare.IamApiResponseSingle.Success {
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

extension Cloudflare.IamApiResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
