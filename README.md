# cloudflare-api

An unofficial interface for the Cloudflare API. Not affiliated with or endorsed by Cloudflare.

Cloudflare's API v4 as one typed interface: Stream and Images, each call one value, printed as a request and read back.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/cloudflare-api", branch: "main")`
- `.product(name: "Cloudflare", package: "cloudflare-api")`
- `.product(name: "Cloudflare HTTP Client", package: "cloudflare-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Cloudflare HTML", package: "cloudflare-api")`, which needs `traits: ["HTML"]` on the `.package` line
- `.product(name: "Cloudflare Test Support", package: "cloudflare-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Cloudflare` (library)
- `Cloudflare HTTP Client` (library)
- `Cloudflare HTML` (library)
- `Cloudflare Test Support` (library)

## Traits

- `HTTPClient`
- `HTML`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Cloudflare

- `Cloudflare` (enum)
- `Cloudflare.API` (struct)
- `Cloudflare.API.Interface` (protocol)
- `Cloudflare.Account` (struct)
- `Cloudflare.Envelope` (typealias)
- `Cloudflare.Error` (struct)
- `Cloudflare.Error.Envelope` (struct)
- `Cloudflare.Failure` (enum)
- `Cloudflare.Failure.Refusal` (struct)
- `Cloudflare.Failure.Refusal.Body` (typealias)
- `Cloudflare.Failure.Refusal.Buffer` (typealias)
- `Cloudflare.Failure.Refusal.Failure` (typealias)
- `Cloudflare.Failure.Refusal.Input` (typealias)
- `Cloudflare.Failure.Refusal.Output` (typealias)
- `Cloudflare.Images` (enum)
- `Cloudflare.Images.API` (struct)
- `Cloudflare.Images.API.Interface` (protocol)
- `Cloudflare.Images.Image` (struct)
- `Cloudflare.Images.Image.Filename` (struct)
- `Cloudflare.Images.Image.ID` (struct)
- `Cloudflare.Images.List` (struct)
- `Cloudflare.Images.Page` (struct)
- `Cloudflare.Images.Upload` (struct)
- `Cloudflare.Stream` (enum)
- `Cloudflare.Stream.API` (struct)
- `Cloudflare.Stream.API.Interface` (protocol)
- `Cloudflare.Stream.Copy` (struct)
- `Cloudflare.Stream.Edit` (struct)
- `Cloudflare.Stream.Order` (enum)
- `Cloudflare.Stream.Player` (struct)
- `Cloudflare.Stream.Query` (struct)
- `Cloudflare.Stream.Video` (struct)
- `Cloudflare.Stream.Video.Details` (struct)
- `Cloudflare.Stream.Video.ID` (struct)

### Cloudflare_HTML

- `Cloudflare.Stream.Player.Hook` (enum)
- `Cloudflare.Stream.Player.SDK` (struct)
- `Cloudflare.Stream.Player.Script` (enum)
- `Cloudflare.Stream.Player.View` (struct)

### Cloudflare_Test_Support

- `Cloudflare.API.Laws` (enum)

## Operations

### `Cloudflare.Images.API`

- `list(account:_:)`: `GET /client/v4/accounts/{account}/images/v1`
- `upload(account:_:)`: `POST /client/v4/accounts/{account}/images/v1`

### `Cloudflare.Stream.API`

- `copy(account:_:)`: `POST /client/v4/accounts/{account}/stream/copy`
- `details(account:id:)`: `GET /client/v4/accounts/{account}/stream/{id}`
- `edit(account:id:_:)`: `POST /client/v4/accounts/{account}/stream/{id}`
- `list(account:_:)`: `GET /client/v4/accounts/{account}/stream`

## Laws

- `Cloudflare.API.Laws.answers(_:_:at:as:)`
- `Cloudflare.API.Laws.reads(_:)`

## Left out

- The addresses of a K2 stream (`produce`, `subscriptions`) are on a host of the stream's own. Make a client whose origin is the stream's `endpoint` for them; a client of `Cloudflare.client(token:over:)` sends them to Cloudflare's API, which does not know them.
- The parts of an upload of Worker assets, and of the source of a Worker that is read back, have names the caller or the Worker chose, so both are given as the bytes of the whole form with its media type.

## Notice

`Tests/Fixtures/openapi.json` is Cloudflare's own description of its API, copied unchanged from [cloudflare/api-schemas](https://github.com/cloudflare/api-schemas/tree/5b7e5e40d09236fa349b19b67c6947831286bfc9). It keeps its own licence, the BSD 3-Clause Licence in `Tests/Fixtures/LICENSE-BSD-3-Clause`; the licences of this package cover only what we add.

`swift run --traits Generator "Cloudflare Generator" generate` writes the code again, and `coverage` in the place of `generate` lists what is missing.
