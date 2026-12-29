# Changelog

Notable additions for the CPD Hub Flutter core utilities branch.

## Core Utilities & Tests (2026-03 – 2026-05)

### Added
- `lib/core/utils/date_formatters.dart`: UTC day normalization, ISO day key parsing/formatting, short dates, relative timestamps, compact durations, and contest countdown formatting.
- `lib/core/utils/validators.dart`: email, username, HTTP/HTTPS URL, contest ID, required field, and password strength validators.
- `lib/core/utils/rating_utils.dart`: competitive programming rating tiers, signed delta formatting, tier progress, rating summaries, and sparkline normalization.
- `lib/core/utils/streak_calculator.dart`: current/longest streak calculation, consistency rate, heatmap bucketing (`0..4`), and trailing weekly totals.
- `lib/core/utils/string_utils.dart`: initials extraction, safe truncation, slugify, pluralization, compact count formatting, and search query normalization.
- `lib/core/utils/pagination.dart`: immutable `PageSlice<T>`, page clamping, slicing, `hasMorePages`, and duplicate-safe ID merging.
- `lib/core/utils/retry_policy.dart`: transient HTTP status classification and capped exponential backoff delays.
- `lib/core/utils/utils.dart`: barrel export for all core utility helpers.
- Unit test suites under `test/core/` covering all new utility modules and `UrlConstants`.

### Changed
- Formatted `_useLocalhost` constant declaration in `lib/core/config/app_config.dart`.
