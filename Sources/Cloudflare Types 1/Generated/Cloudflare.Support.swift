public import Cloudflare_Namespace
public import Form
public import JSON

extension Cloudflare {
    public static func read<C: Form.Coding>(_ coder: C, _ node: Form.Node) -> C.Output? {
        var node = node
        do throws(C.Failure) {
            return try coder.parse(&node)
        } catch {
            return nil
        }
    }
}

extension Cloudflare {
    public static func has(_ json: JSON, _ keys: [String]) -> Bool {
        let present = Swift.Set((json.object ?? []).map(\.key))
        return keys.allSatisfy(present.contains)
    }
}

extension Cloudflare {
    public struct ChoicesValue<Output>: Sendable {
        let read: @Sendable (Form.Node) throws(Form.Error) -> Output
        let write: @Sendable (Output, inout Form.Node) throws(Form.Error) -> Void

        public init(
            read: @escaping @Sendable (Form.Node) throws(Form.Error) -> Output,
            write: @escaping @Sendable (Output, inout Form.Node) throws(Form.Error) -> Void
        ) {
            self.read = read
            self.write = write
        }
    }
}

extension Cloudflare.ChoicesValue: Form.Coding {
    public typealias Input = Form.Node
    public typealias Buffer = Form.Node
    public typealias Failure = Form.Error

    public func parse(_ input: inout Form.Node) throws(Form.Error) -> Output { try read(input) }

    public func serialize(_ output: borrowing Output, into buffer: inout Form.Node) throws(Form.Error) { try write(copy output, &buffer) }
}

extension Cloudflare {
    public struct Alternatives<Output>: Sendable {
        let read: @Sendable (JSON) throws(JSON.Error) -> Output
        let write: @Sendable (Output) throws(JSON.Error) -> JSON

        public init(
            read: @escaping @Sendable (JSON) throws(JSON.Error) -> Output,
            write: @escaping @Sendable (Output) throws(JSON.Error) -> JSON
        ) {
            self.read = read
            self.write = write
        }
    }
}

extension Cloudflare.Alternatives: JSON.Coding {
    public typealias Input = JSON.Span.Stream
    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Output { try read(try JSON.coder.parse(&input)) }

    public func serialize(_ output: borrowing Output, into buffer: inout Buffer) throws(JSON.Error) {
        JSON.Encode.encode(try write(copy output).value, into: &buffer)
    }
}

extension Cloudflare {
    public struct Encoded<Value: JSON.Coded & Hashable & Sendable>: Hashable, Sendable {
        public var value: Value

        public init(_ value: Value) { self.value = value }
    }
}

extension Cloudflare.Encoded: Form.Coded {
    public struct Fields: Form.Coding, Hashable, Sendable {
        public init() {}
    }

    public static var fields: Fields { Fields() }
}

extension Cloudflare.Encoded.Fields {
    public typealias Input = Form.Node
    public typealias Output = Cloudflare.Encoded<Value>
    public typealias Buffer = Form.Node
    public typealias Failure = Form.Error

    public var shape: Form.Shape { String.fields.shape }

    public func parse(_ input: inout Form.Node) throws(Form.Error) -> Cloudflare.Encoded<Value> {
        guard case .value(let text) = input else { throw .shape(path: [], expected: "a text of JSON") }
        do throws(JSON.Error) {
            return .init(try Value(jsonString: text))
        } catch {
            throw .invalid(path: [], value: text, expected: "\(Value.self)")
        }
    }

    public func serialize(_ output: borrowing Cloudflare.Encoded<Value>, into buffer: inout Form.Node) throws(Form.Error) {
        do throws(JSON.Error) {
            buffer = .value(try output.value.json.serialize())
        } catch {
            throw .invalid(path: [], value: "\(Value.self)", expected: "a value that has JSON")
        }
    }
}

extension Cloudflare {
    public enum Change<Value: Hashable & Sendable>: Hashable, Sendable {
        case removed
        case set(Value)
    }
}

extension Cloudflare.Change: Form.Coded where Value: Form.Coded {
    public struct Fields: Form.Coding, Hashable, Sendable {
        public init() {}
    }

    public static var fields: Fields { Fields() }
}

extension Cloudflare.Change.Fields {
    public typealias Input = Form.Node
    public typealias Output = Cloudflare.Change<Value>
    public typealias Buffer = Form.Node
    public typealias Failure = Form.Error

    public var shape: Form.Shape {
        var trail = Form.Shape.Trail()
        return shape(in: &trail)
    }

    public func shape(in trail: inout Form.Shape.Trail) -> Form.Shape { .removable(Value.fields.shape(in: &trail)) }

    public func parse(_ input: inout Form.Node) throws(Form.Error) -> Cloudflare.Change<Value> {
        input == .value("") ? .removed : .set(try Value.fields.parse(&input))
    }

    public func serialize(_ output: borrowing Cloudflare.Change<Value>, into buffer: inout Form.Node) throws(Form.Error) {
        switch copy output {
        case .removed: buffer = .value("")
        case .set(let value): try Value.fields.serialize(value, into: &buffer)
        }
    }
}

extension Cloudflare {
    // TRACKING: rule-codes/toolchain-issues#148. Swift 6.4.x crashes on a generic enum with an indirect case in a consumed input.
    public struct Indirect<Value: Hashable & Sendable & JSON.Coded>: Hashable, Sendable, JSON.Coded {
        private var storage: [Value]

        public init(_ value: Value) { storage = [value] }
    }
}

extension Cloudflare.Indirect {
    public var value: Value {
        get { storage[0] }
        set { storage[0] = newValue }
    }
}

extension Cloudflare.Indirect {
    public struct Codec: JSON.Coding, Hashable, Sendable {
        public init() {}
    }

    public static var coder: Codec { Codec() }
}

extension Cloudflare.Indirect.Codec {
    public typealias Input = JSON.Span.Stream
    public typealias Output = Cloudflare.Indirect<Value>
    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Cloudflare.Indirect<Value> { .init(try Value.coder.parse(&input)) }

    public func serialize(_ output: borrowing Cloudflare.Indirect<Value>, into buffer: inout Buffer) throws(JSON.Error) {
        try Value.coder.serialize(output.value, into: &buffer)
    }
}
