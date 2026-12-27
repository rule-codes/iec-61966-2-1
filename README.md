# iec-61966-2-1

Use this package when you need sRGB colours as IEC 61966-2-1 defines them.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/iec-61966-2-1", branch: "main")`
- `.product(name: "IEC 61966-2-1", package: "iec-61966-2-1")`
- `.product(name: "IEC 61966-2-1 Pixel", package: "iec-61966-2-1")`, which needs `traits: ["Pixel"]` on the `.package` line

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IEC 61966-2-1` (library)
- `IEC 61966-2-1 Pixel` (library)

## Traits

- `Pixel`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IEC_61966_2_1

- `IEC.61966.2.1` (enum)
- `IEC.61966.2.1.Blackness` (struct)
- `IEC.61966.2.1.Blackness.Error` (struct)
- `IEC.61966.2.1.Hue` (struct)
- `IEC.61966.2.1.Hue.Error` (struct)
- `IEC.61966.2.1.Lightness` (struct)
- `IEC.61966.2.1.Lightness.Error` (struct)
- `IEC.61966.2.1.LinearLight` (struct)
- `IEC.61966.2.1.LinearLight.Error` (struct)
- `IEC.61966.2.1.LinearSRGB` (struct)
- `IEC.61966.2.1.SRGB` (struct)
- `IEC.61966.2.1.SRGB.Level` (enum)
- `IEC.61966.2.1.SRGB.Matrix` (enum)
- `IEC.61966.2.1.SRGB.TransferFunction` (enum)
- `IEC.61966.2.1.Saturation` (struct)
- `IEC.61966.2.1.Saturation.Error` (struct)
- `IEC.61966.2.1.Whiteness` (struct)
- `IEC.61966.2.1.Whiteness.Error` (struct)
