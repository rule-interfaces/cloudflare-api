public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_7
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersVersionsUploadResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.WorkersVersionsUploadResponse.Success
        public var result: Cloudflare.WorkersVersionItemUploaded

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersVersionItemUploaded) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.WorkersVersionsUploadResponse.Success, result: Cloudflare.WorkersVersionItemUploaded) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.WorkersVersionsUploadResponse.Success {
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

extension Cloudflare.WorkersVersionsUploadResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersVersionsSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.WorkersVersionsSingleResponse.Success
        public var result: Cloudflare.WorkersVersionItemFull

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersVersionItemFull) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.WorkersVersionsSingleResponse.Success, result: Cloudflare.WorkersVersionItemFull) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.WorkersVersionsSingleResponse.Success {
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

extension Cloudflare.WorkersVersionsSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
