public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import JSON
public import JSON_Macros

extension Cloudflare {
    public enum FlagshipChangelogEntry: Hashable, Sendable, JSON.Coded {
        indirect case create(Cloudflare.FlagshipChangelogEntry.Create)
        indirect case delete(Cloudflare.FlagshipChangelogEntry.Delete)
        indirect case update(Cloudflare.FlagshipChangelogEntry.Update)
        case other(JSON)
    }
}

extension Cloudflare.FlagshipChangelogEntry.Create.Event {
    public var description: String { rawValue }
}

extension Cloudflare.FlagshipChangelogEntry.Create {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case create
    }
}

extension Cloudflare.FlagshipChangelogEntry.Delete.Event {
    public var description: String { rawValue }
}

extension Cloudflare.FlagshipChangelogEntry.Delete {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case delete
    }
}

extension Cloudflare.FlagshipChangelogEntry.Update.Event {
    public var description: String { rawValue }
}

extension Cloudflare.FlagshipChangelogEntry.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Diff: Hashable, Sendable, JSON.Coded {
        public var from: Cloudflare.FlagshipJsonValue?
        public var to: Cloudflare.FlagshipJsonValue?

        public init(from: Cloudflare.FlagshipJsonValue? = nil, to: Cloudflare.FlagshipJsonValue? = nil) {
            self.from = from
            self.to = to
        }
    }
}

extension Cloudflare.FlagshipChangelogEntry.Update {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case update
    }
}

extension Cloudflare.FlagshipChangelogEntry {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["event"] == .string("update") { return .update(try Cloudflare.FlagshipChangelogEntry.Update.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("create") { return .create(try Cloudflare.FlagshipChangelogEntry.Create.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("delete") { return .delete(try Cloudflare.FlagshipChangelogEntry.Delete.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .create(let value): try Cloudflare.FlagshipChangelogEntry.Create.coder.json(value)
                case .delete(let value): try Cloudflare.FlagshipChangelogEntry.Delete.coder.json(value)
                case .update(let value): try Cloudflare.FlagshipChangelogEntry.Update.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.FlagshipChangelogEntry {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var after: Cloudflare.FlagshipFlag
        public let event: Cloudflare.FlagshipChangelogEntry.Create.Event
        public var flagKey: String

        public init(after: Cloudflare.FlagshipFlag, flagKey: String) {
            self.after = after
            self.flagKey = flagKey
            self.event = .create
        }

        private init(after: Cloudflare.FlagshipFlag, event: Cloudflare.FlagshipChangelogEntry.Create.Event, flagKey: String) {
            self.after = after
            self.event = event
            self.flagKey = flagKey
        }
    }
}

extension Cloudflare.FlagshipChangelogEntry {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var after: Cloudflare.FlagshipFlag
        public let event: Cloudflare.FlagshipChangelogEntry.Delete.Event
        public var flagKey: String

        public init(after: Cloudflare.FlagshipFlag, flagKey: String) {
            self.after = after
            self.flagKey = flagKey
            self.event = .delete
        }

        private init(after: Cloudflare.FlagshipFlag, event: Cloudflare.FlagshipChangelogEntry.Delete.Event, flagKey: String) {
            self.after = after
            self.event = event
            self.flagKey = flagKey
        }
    }
}

extension Cloudflare.FlagshipChangelogEntry {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var after: Cloudflare.FlagshipFlag
        public var diff: [String: Cloudflare.FlagshipChangelogEntry.Update.Diff]
        public let event: Cloudflare.FlagshipChangelogEntry.Update.Event
        public var flagKey: String

        public init(after: Cloudflare.FlagshipFlag, diff: [String: Cloudflare.FlagshipChangelogEntry.Update.Diff], flagKey: String) {
            self.after = after
            self.diff = diff
            self.flagKey = flagKey
            self.event = .update
        }

        private init(after: Cloudflare.FlagshipFlag, diff: [String: Cloudflare.FlagshipChangelogEntry.Update.Diff], event: Cloudflare.FlagshipChangelogEntry.Update.Event, flagKey: String) {
            self.after = after
            self.diff = diff
            self.event = event
            self.flagKey = flagKey
        }
    }
}
