# Design System Rules for Figma Handoff

## Token Definitions

- **Color tokens** live in `lib/common/utils/CustomColors.dart` as `static const Color` values that mirror the palette used in the Figma files. Reference them instead of hard-coded hex strings.

```dart
import 'package:base_project_flutter_getx/common/utils/CustomColors.dart';
...
backgroundColor: CustomColors.productAddToCartBackground,
```

- **Spacing & sizing tokens** reside in `lib/common/utils/dimens.dart` as scalar doubles (e.g. `Dimens.d16`). Prefer these constants for padding, gaps, radii, and layout math so Figma spacing scales consistently.

```dart
padding: const EdgeInsets.symmetric(horizontal: Dimens.d24, vertical: Dimens.d16);
```

- **String literals** that appear in the UI are centralized under `lib/common/utils/string_resources.dart`. Reuse these for labels, titles, and CTA copy.

- **Asset paths** belong in `lib/common/utils/string_path.dart` (`StringPath` class). Always introduce new asset references there to keep usage searchable and to avoid typos.

- No typography tokens are defined yet; each screen currently inlines `TextStyle`. If a style repeats across components, promote it into a dedicated token file before reuse.

## Component Library

- Reusable widgets live under `lib/common/widgets/`. They follow simple `StatelessWidget` patterns (e.g. the archived `button_widget.dart`). When building new shared widgets, keep dependencies on token classes only and place feature-specific logic inside the corresponding feature module.

- Feature views live in `lib/features/<feature>/view/`. Each view owns its composable sub-widgets as private classes or methods (see `lib/features/product/view/product_screen.dart`). Follow that pattern for screen-specific parts while extracting anything generic back into `common/widgets`.

## Frameworks & Libraries

- The app targets Flutter (Material 3 disabled) with GetX for navigation and dependency injection (`lib/common/dependency_initializer/`, `lib/common/routes/`).

- Vector assets render through `flutter_svg` (`SvgPicture.asset(...)`). Raster images come from the standard Flutter asset loader.

- Builds use the default Flutter toolchain (no custom bundler). Run `flutter pub run build_runner build` for code generation whenever working with the networking layer (`freezed` + `json_serializable`).

## Asset Management

- Assets are registered in `pubspec.yaml` under the `assets/` section. SVGs and PNGs that map to Figma elements are stored in `assets/figma/`; mock JSON responses live in `assets/json/`.

- Use the indirection provided by `StringPath` to keep asset lookups consistent. When importing new Figma exports, store them in `assets/figma/` and expose a `static const` path before referencing it in code.

- There is no automated optimization pipeline; manually optimize large assets before committing.

## Icon System

- All icons are SVGs located in `assets/figma/` and loaded with `SvgPicture.asset`. Name new icons descriptively (kebab/underscore to match existing files) when exporting from Figma and surface the path in `StringPath`.

- Inline sizing relies on `Dimens` constants. Aim for icon-only widgets to wrap `SvgPicture.asset` so touch targets can be expanded consistently.

## Styling Approach

- Layout and typography use explicit `SizedBox`, `Padding`, and inline `TextStyle` definitions referencing token constants where available. There is no global `ThemeData`; feel free to add `ThemeData` extensions if styles start repeating.

- Keep responsive adjustments minimal; the project currently relies on `MediaQuery`-derived measurements for large structures (see `ProductScreen` hero section). For more complex responsiveness, encapsulate calculations in helper methods or dedicated layout widgets.

- Shadows, gradients, and other decorative attributes should be tokenized if reintroduced in multiple places. Right now they are hard-coded per widget.

## Project Structure

- `lib/common/` hosts cross-cutting utilities (tokens, routing, dependency setup, shared widgets).

- `lib/features/` is organized by high-level domain (e.g. `auth`, `home`, `product`, `welcome`). Each feature folder may contain `controller`, `view`, `widget`, or `data` subfolders as needed.

- Networking code lives under `lib/network/` and is wired into the app via `DependencyInitializer` with GetX dependency injection.

- When re-creating screens from Figma, start within the relevant feature module, create a `view` file, and import tokens + shared widgets from `common/` to keep styling aligned with the design system.
