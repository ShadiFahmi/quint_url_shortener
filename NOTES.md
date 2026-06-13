
## Decisions ##
* The application supports custom/auto-generated slugs.
* If a custom slug is provided, it is used as-is. Otherwise, the application generates a random 6-character alphanumeric slug before validation.
* Slug uniqueness is enforced at both the application and database levels.
* I track every recorded redirect as a visit, including repeated visits from the same browser or visitor, this decision was based on the clarification that analytics should track all visits rather than only unique visits.(Maybe I would change this in another day)

## Visitor Representation
* I chose to store a simple visitor identifier (`visitor_key`) based on the request IP address and user_agent. I have used the hashing in the past to hash username|passwords only for new generated users into system. Previously this value was stored and lived into its own table and be deleted after 60 to 90 days.

## Bot and Preview Traffic
* The exercise explicitly mentioned bots, HEAD requests, and link previewers as ambiguities to resolve. I chose to filter obvious bots and common link preview clients (Slack, Facebook, Twitter/X, WhatsApp, etc.) to avoid artificially inflating click counts. The filtering lightweight and would likely evolve in a production environment.

## Redirect Availability vs Analytics Completeness

* I asked for clarification regarding redirect behavior when saving fails. Based on the response, redirect availability was prioritized over saving completeness.

So the rule is: "If visit recording fails, the redirect still succeeds."



## Tradeoffs ##

## Simplicity Over Premature Optimization

* The exercise emphasizes staying within a limited time budget. I intentionally chose straightforward Rails patterns and avoided introducing additional infrastructure such as Redis, Sidekiq, backgroundjobs, bootstrap... etc.

## Sync call Visit Recording
* Visit recording currently occurs during the redirect request, this keeps the implementation simple and easy. At larger scale, I would likely move analytics collection to async processing.

## Dashboard Querying
* The dashboard calculates click counts directly from recorded visits. At larger scale, I might change it change it to separate tables, caches, or add to reporting tables.

## Redirect Performance

* Redirects are a core workflow in the application. The `slug` column is indexed to support fast lookups as the number of links grows.


## Testing Convenience
* I added simple Rake tasks for generating and removing demo data. These tasks are not part of the core requirements but make it easier to validate the behavior, dashboard rendering, and future scalability considerations.


## Analytics Processing

If redirect volume became significant, I would consider:

* Background jobs for visit recording
* Event-driven data collection
* Reporting tables
* Additional observability and monitoring

## Dashboard Improvements

If the number of links increased substantially, I would add:

* Pagination
* Search
* Filtering
* Sorting options

---

## UI Decisions

* The exercise appears primarily focused on backend design, I intentionally kept the UI lightweight and functional rather than spending significant time on UI polish.

---

## Future Improvements

With additional time, I would consider:

* Request specs and broader test coverage
* More sophisticated bot detection
* Improved URL validation
* Pagination and search
* Responsive/mobile-friendly styling
* Structured observability (Splunk)
* Rate limiting and abuse protection

---

## Process Notes
* I intentionally stayed close to Rails conventions and defaults wherever possible.
* My focus was on building a solution that is easy to understand, easy to discuss during a code walkthrough, and straightforward to evolve as requirements grow.
