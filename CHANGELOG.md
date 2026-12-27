### 3.3.1 (Next)

* [#128](https://github.com/dblock/strava-ruby-client/pull/128): Pins GitHub Actions to commit SHAs, and sets up Dependabot to update ruby-gem-release and its release workflow in one pull request - [@dblock](https://github.com/dblock).
* [#128](https://github.com/dblock/strava-ruby-client/pull/128): Updates danger-pr-comment to 0.4.0 - [@dblock](https://github.com/dblock).
* [#128](https://github.com/dblock/strava-ruby-client/pull/128): Upgrades ruby-gem-release to 0.12.0 - [@dblock](https://github.com/dblock).
* Your contribution here.

### 3.3.0 (2026/12/09)

* [#127](https://github.com/dblock/strava-ruby-client/pull/127): Retries idempotent and token requests that fail with 502, 503, 504, 597 or a connection error, see `max_retries` and `retry_interval` - [@dblock](https://github.com/dblock).

### 3.2.0 (2026/11/24)

* [#113](https://github.com/dblock/strava-ruby-client/issues/113): Adds Appraisals (`json-2`, `json-3`) - [@dblock](https://github.com/dblock).
* [#113](https://github.com/dblock/strava-ruby-client/issues/113): Supports `json` gem >= 3.0 by requiring Faraday >= 2.14.4 - [@dblock](https://github.com/dblock).
* [#116](https://github.com/dblock/strava-ruby-client/pull/116): Adds `Strava::Webhooks::Models::Event#id_str` and `#owner_id_str`, ignores undeclared webhook event properties - [@rvd-kentaa](https://github.com/rvd-kentaa).
* [#116](https://github.com/dblock/strava-ruby-client/pull/116): Supports `hashie` >= 6.0 with explicit `map`, `count`, `min` and `max` readers, adds Appraisals (`hashie-5`, `hashie-6`) - [@dblock](https://github.com/dblock).
* [#117](https://github.com/dblock/strava-ruby-client/pull/117): Speeds up CI by skipping duplicate push builds of PR branches, canceling superseded PR builds, using `JRUBY_OPTS=--dev` and not sleeping in replayed upload specs - [@dblock](https://github.com/dblock).
* [#118](https://github.com/dblock/strava-ruby-client/pull/118): Adds `rake benchmark`, speeds up responses 2-30x by not deep copying them and parsing ISO 8601 timestamps with `Time.iso8601` - [@dblock](https://github.com/dblock).
* [#119](https://github.com/dblock/strava-ruby-client/pull/119): Releases with [ruby-gem-release](https://github.com/dblock/ruby-gem-release) and RubyGems Trusted Publishing - [@dblock](https://github.com/dblock).
* [#120](https://github.com/dblock/strava-ruby-client/pull/120): Simplifies README usage and moves the API reference to [docs/USAGE.md](docs/USAGE.md) - [@dblock](https://github.com/dblock).
* [#122](https://github.com/dblock/strava-ruby-client/pull/122): Displays the reason a request failed and logs raw event JSON in `strava-webhooks`, adds `PORT` to `strava-webhooks handle` - [@dblock](https://github.com/dblock).
* [#123](https://github.com/dblock/strava-ruby-client/pull/123): Filters client secrets, tokens and authorization codes from logs and request data in errors, unless `filter_credentials` is `false` - [@dblock](https://github.com/dblock).
* [#124](https://github.com/dblock/strava-ruby-client/pull/124): Adds `Strava::Web::LogFormatter` and a `log_formatter` Web client setting to use it, which adds a blank line after headers in logs - [@dblock](https://github.com/dblock).
* [#126](https://github.com/dblock/strava-ruby-client/pull/126): Upgrades to [danger-pr-comment](https://github.com/danger/danger-pr-comment) 0.3.0, which doesn't post empty comments and comments on stacked PRs - [@dblock](https://github.com/dblock).

### 3.1.0 (2026/08/29)

* [#110](https://github.com/dblock/strava-ruby-client/pull/110): Removes `club_activities`, `club_members`, and `club_admins`, which Strava retired on September 1, 2026 - [@dblock](https://github.com/dblock), [@Copilot](https://github.com/apps/copilot-swe-agent).
* [#100](https://github.com/dblock/strava-ruby-client/pull/100): Adds comprehensive rdoc documentation - [@dblock](https://github.com/dblock).
* [#103](https://github.com/dblock/strava-ruby-client/pull/103): Migrate Danger to use the `danger-pr-comment` reusable workflow - [@dblock](https://github.com/dblock), [@Copilot](https://github.com/apps/copilot-swe-agent).
* [#104](https://github.com/dblock/strava-ruby-client/pull/104): Fixes `Danger Comment` workflow failing with a `contents: none` permissions error - [@dblock](https://github.com/dblock).
* [#102](https://github.com/dblock/strava-ruby-client/pull/102): Adds `revoke`, deprecating `deauthorize`, per Strava's June 2026/2027 developer program changes - [@dblock](https://github.com/dblock).
* [#105](https://github.com/dblock/strava-ruby-client/pull/105): Adds `total_elevation_gain`, `total_elevation_loss` and formatted helpers to `Strava::Models::Stream`, computed from altitude stream data - [@dblock](https://github.com/dblock).
* [#106](https://github.com/dblock/strava-ruby-client/pull/106): Adds test coverage reporting with [coveralls.io](https://coveralls.io) - [@dblock](https://github.com/dblock).
* [#108](https://github.com/dblock/strava-ruby-client/pull/108): Adds an integration test that verifies the real Strava API endpoint is reachable, run in CI on every push and pull request via `rake spec:integration` - [@dblock](https://github.com/dblock).
* [#107](https://github.com/dblock/strava-ruby-client/pull/107): Fixes `explore_segments` and `star_segment` raising `UncaughtThrowError` instead of `ArgumentError` for missing required arguments - [@dblock](https://github.com/dblock).
* [#107](https://github.com/dblock/strava-ruby-client/pull/107): Fixes `start_date_local` to always derive the timezone offset from the difference between `start_date` and `start_date_local`, since Strava's `timezone` property does not account for daylight saving time - [@dblock](https://github.com/dblock).
* [#109](https://github.com/dblock/strava-ruby-client/pull/109): Fixed coverage reporting to Coveralls not running on pull requests, and to report coverage from every Ruby/JRuby test matrix job merged into a single build, by switching from `coveralls_reborn`/`COVERALLS_REPO_TOKEN` to `coverallsapp/github-action`/`GITHUB_TOKEN` - [@dblock](https://github.com/dblock).

### 3.0.0 (2025/10/24)

* [#96](https://github.com/dblock/strava-ruby-client/pull/96): Updates and refactors models to spec - [@dblock](https://github.com/dblock).
* [#98](https://github.com/dblock/strava-ruby-client/pull/98): Changes all `latlng` properties to return an instance of `Strava::Models::LatLng` - [@dblock](https://github.com/dblock).
* [#94](https://github.com/dblock/strava-ruby-client/pull/94): Adds video fields to `Strava::Models::Photo` - [@dblock](https://github.com/dblock).
* [#99](https://github.com/dblock/strava-ruby-client/pull/99): Adds support for `page_size` on `activity_comments` and adds `limit` - [@dblock](https://github.com/dblock).
* [#97](https://github.com/dblock/strava-ruby-client/pull/97): Adds `bin/strava-refresh-token` - [@dblock](https://github.com/dblock).
* [#92](https://github.com/dblock/strava-ruby-client/pull/92): Fixes `Hashie::Trash` serialization warning for `object_id` of `Strava::Webhooks::Models::Event` - [@simonneutert](https://github.com/simonneutert).
* [#95](https://github.com/dblock/strava-ruby-client/pull/95): Fixes `club_events` returning `Strava::Models::ClubEvent` with an empty string in `created_at` - [@dblock](https://github.com/dblock).
* [#93](https://github.com/dblock/strava-ruby-client/pull/93): Updates GitHub Actions workflows - [@simonneutert](https://github.com/simonneutert).

### 2.3.0 (2025/10/16)

* [#91](https://github.com/dblock/strava-ruby-client/pull/91): Respects `Faraday::Response::RaiseError::DEFAULT_OPTIONS` when raising errors - [@dblock](https://github.com/dblock).
* [#87](https://github.com/dblock/strava-ruby-client/pull/87): Prepares v2.3.0 by improving the event specs - [@simonneutert](https://github.com/simonneutert).
* [#86](https://github.com/dblock/strava-ruby-client/pull/86): Adds description to club event model - [@tobiaszwaszak](https://github.com/tobiaszwaszak).

### 2.2.0 (2024/9/17)

* [#83](https://github.com/dblock/strava-ruby-client/pull/83): Adds back activity photos - [@dillon-co](https://github.com/dillon-co).
* [#84](https://github.com/dblock/strava-ruby-client/pull/84): Adds back activity photos (finished PR #83) - [@simonneutert](https://github.com/simonneutert).
* [#85](https://github.com/dblock/strava-ruby-client/pull/85): Lays groundwork to v3.0.0 of the gem (ruby3, newest rubocop, rubocop-rake and rubocop-rspec) - [@simonneutert](https://github.com/simonneutert).

### 2.1.0 (2024/3/20)

* [#80](https://github.com/dblock/strava-ruby-client/pull/80): Removes default values for Faraday's SSL settings `ca_file` and `ca_path` - [@dblock](https://github.com/dblock).

### 2.0.0 (2023/6/22)

* [#77](https://github.com/dblock/strava-ruby-client/pull/77): Drops unsupported `activity_photos` - [@simonneutert](https://github.com/simonneutert).
* [#62](https://github.com/dblock/strava-ruby-client/pull/68): Drops `Activity#type` attribute as it is being deprecated by Strava, dropping `Activity#type_emoji` with it - [@simonneutert](https://github.com/simonneutert).
* [#23](https://github.com/dblock/strava-ruby-client/pull/23): Raises `Strava::Errors::UploadError` on failed uploads - [@ylecuyer](https://github.com/ylecuyer), [@simonneutert](https://github.com/simonneutert).
* [#69](https://github.com/dblock/strava-ruby-client/pull/69): Raises `Strava::Api::RatelimitError`, when API ratelimit exceeded - [@simonneutert](https://github.com/simonneutert).
* [#74](https://github.com/dblock/strava-ruby-client/pull/74): Fixes serialization causing `stack level too deep` - [@simonneutert](https://github.com/simonneutert).
* [#75](https://github.com/dblock/strava-ruby-client/pull/75): Fixes DangerBot deprecation warning for `check` of TOC - [@simonneutert](https://github.com/simonneutert).

### 1.0.0 (2022/12/29)

* [#48](https://github.com/dblock/strava-ruby-client/pull/55): Removes `client.running_races` - [@simonneutert](https://github.com/simonneutert).
* [#56](https://github.com/dblock/strava-ruby-client/pull/56): Removes `client.segment_leaderboard` - [@simonneutert](https://github.com/simonneutert).
* [#58](https://github.com/dblock/strava-ruby-client/pull/58): Updates Faraday to `>= 2.0` - [@schinery](https://github.com/schinery).
* [#58](https://github.com/dblock/strava-ruby-client/pull/58): Removes support for Ruby 2.5 and 2.6 - [@schinery](https://github.com/schinery).
* [#58](https://github.com/dblock/strava-ruby-client/pull/58): Upgrades Robocop to 1.3.0 - [@schinery](https://github.com/schinery).
* [#59](https://github.com/dblock/strava-ruby-client/pull/59): Removes deprecated `athlete.email` field - [@francordie](https://github.com/francordie).
* [#63](https://github.com/dblock/strava-ruby-client/pull/63): Adds `activity.sport_type` for Strava API V3 specifications - [@simonneutert](https://github.com/simonneutert).
* [#61](https://github.com/dblock/strava-ruby-client/pull/61): Adds ratelimit as a property of model(s) - [@simonneutert](https://github.com/simonneutert), [@adamwolf](https://github.com/adamwolf).

### 0.4.3 (2022/03/21)

* [#51](https://github.com/dblock/strava-ruby-client/pull/51): Ensures support for large Integer IDs - [@simonneutert](https://github.com/simonneutert).
* [#53](https://github.com/dblock/strava-ruby-client/pull/53): Upgrades to RuboCop 1.26.0 - [@dblock](https://github.com/dblock).
* [#46](https://github.com/dblock/strava-ruby-client/pull/46): Adds missing `activity:read` scope from `strava-oauth-token` - [@xaviershay](https://github.com/xaviershay).

### 0.4.2 (2021/10/03)

* [#45](https://github.com/dblock/strava-ruby-client/pull/45): Adds `Gear#frame_type` `#retired` `#weight` - [@deuber](https://github.com/deuber).

### 0.4.1 (2021/07/11)

* [#37](https://github.com/dblock/strava-ruby-client/pull/38): Adds `Club#club_events` - [@simonneutert](https://github.com/simonneutert).
* [#34](https://github.com/dblock/strava-ruby-client/pull/34): Adds `Athlete#ftp` - [@virae](https://github.com/virae).

### 0.4.0 (2020/05/09)

* [#29](https://github.com/dblock/strava-ruby-client/pull/29): Caches `Faraday::Connection` for persistent adapters - [@dblock](https://github.com/dblock).
* [#30](https://github.com/dblock/strava-ruby-client/pull/30): Requires Faraday >= 1.0 - [@dblock](https://github.com/dblock).

### 0.3.2 (2020/03/28)

* [#26](https://github.com/dblock/strava-ruby-client/pull/26): Corrects `Strava::Webhooks.config.endpoint` - [@dblock](https://github.com/dblock).
* Automatically converts `before` and `after` arguments of `Strava::Api::Client#athlete_activities` from `Time` to `Integer` - [@dblock](https://github.com/dblock).
* [#18](https://github.com/dblock/strava-ruby-client/pull/18): Adds testing against Ruby 2.5.3 and 2.6.0 - [@lucianosousa](https://github.com/lucianosousa).
* [#18](https://github.com/dblock/strava-ruby-client/pull/18): Upgrades Rubocop to 0.61.1 - [@lucianosousa](https://github.com/lucianosousa).
* [#21](https://github.com/dblock/strava-ruby-client/pull/21): Includes headers in error response - [@jameschevalier](https://github.com/jameschevalier).

### 0.3.1 (2018/12/05)

* Adds `Strava::Api::Client#activity_photos` - [@dblock](https://github.com/dblock).
* [#2](https://github.com/dblock/strava-ruby-client/issues/2): Adds `Strava::Api::Client#deauthorize` - [@dblock](https://github.com/dblock).
* [#15](https://github.com/dblock/strava-ruby-client/issues/15): Adds `strava-oauth-token` and `strava-webhooks` to gem executables - [@dblock](https://github.com/dblock).
* Fixes `Strava::Models::Activity#total_elevation_gain` no returns blank for negative and zero elevation differences - [@dblock](https://github.com/dblock).
* Fixes `Strava::Models::Split#distance` and `total_elevation_gain` incorrect for `Strava::Models::Activity#splits_standard` - [@dblock](https://github.com/dblock).

### 0.3.0 (2018/12/03)

* Adds webhooks support - [@dblock](https://github.com/dblock).
* Adds `Strava::Api::Client#athlete_zones`, `athlete_stats` and `update_athlete` - [@dblock](https://github.com/dblock).
* Adds `Strava::Api::Client#club`, `club_admins` and `club_members` - [@dblock](https://github.com/dblock).
* Adds `Strava::Api::Client#gear` - [@dblock](https://github.com/dblock).
* Adds `Strava::Api::Client#route`, `athlete_routes`, `export_route_gpx` and `export_route_tcx`  - [@dblock](https://github.com/dblock).
* Adds `Strava::Api::Client#running_race` and `running_races`  - [@dblock](https://github.com/dblock).
* Adds `Strava::Api::Client#segment_effort` and `segment_efforts`  - [@dblock](https://github.com/dblock).
* Adds `Strava::Api::Client#explore_segments`, `segment_leaderboard`, `starred_segments`, `segment` and `star_segment`  - [@dblock](https://github.com/dblock).
* Adds `Strava::Api::Client#activity_streams`, `segment_effort_streams` and `segment_streams`  - [@dblock](https://github.com/dblock).
* Adds `Strava::Api::Client#create_upload` and `upload` - [@dblock](https://github.com/dblock).
* [#9](https://github.com/dblock/strava-ruby-client/issues/9): All methods that take `id` can take it directly or via `options` hash - [@dblock](https://github.com/dblock).

### 0.2.0 (2018/11/27)

* Adds `Strava::Api::Client#activity` with segments, photos, similar activities, trends, laps and gear - [@dblock](https://github.com/dblock).
* Adds `Activity#type_emoji` and `Activity#strava_url` - [@dblock](https://github.com/dblock).
* Adds `Athlete#name` and `Athlete#strava_url` - [@dblock](https://github.com/dblock).
* Adds `Strava::Api::Client#athlete_clubs` - [@dblock](https://github.com/dblock).
* Adds `Strava::Api::Client#club_activities` - [@dblock](https://github.com/dblock).
* Adds `Strava::Api::Client#create_activity` and `Strava::Api::Client#update_activity` - [@dblock](https://github.com/dblock).
* Adds `Strava::Api::Client#activity_comments`, `activity_kudos`, `activity_zones` and `activity_laps` - [@dblock](https://github.com/dblock).
* Adds support for converting and displaying activity distance, elevation, speed and pace - [@dblock](https://github.com/dblock).
* [#5](https://github.com/dblock/strava-ruby-client/issues/5): Adds support for pagination - [@dblock](https://github.com/dblock).
* [#6](https://github.com/dblock/strava-ruby-client/issues/6): Renames the `strava-oauth-token` tool and handles the redirect in the browser - [@dblock](https://github.com/dblock).

### 0.1.0 (2018/11/23)

* Initial public release, OAuth, current Athlete and Athlete Activities - [@dblock](https://github.com/dblock).
