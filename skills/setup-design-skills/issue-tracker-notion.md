# Issue tracker: Notion

Briefs, specs, and design tickets for this project live in Notion. Use the Notion MCP connector for all operations. Never guess page contents; fetch them.

## Where things live

_Filled in by `setup-design-skills`. Every convention below assumes these three lines are set._

- **Teamspace**: _[name]_
- **Requests database**: _[name + URL]_ — one page per ticket
- **Specs**: _[where spec pages live: a page tree, or a relation property on tickets]_

## Conventions

- **Create a ticket**: create a page in the requests database. Title = the request; body = the brief or spec. Set the Status property to the appropriate string from `triage-labels.md`.
- **Read a ticket**: fetch the page, including its comments.
- **List tickets**: query the requests database, filtered by Status.
- **Comment on a ticket**: add a comment to the page. Comments hold conversation; the page body holds the brief/spec itself.
- **Apply / remove labels**: triage state lives in a single **Status** (or select) property whose option names match `triage-labels.md`. Moving state means updating that property — never encode state in the title or body. Use a multi-select **Tags** property for anything beyond triage state.
- **Close**: Notion pages have no closed state; the Status property is the source of truth. Set Status to `declined` (or the database's done option) and leave a closing comment. Don't archive the page — closed tickets stay queryable.

## When a skill says "publish to the issue tracker"

Create a page in the requests database.

## When a skill says "fetch the relevant ticket"

Fetch the referenced Notion page with its comments. The user will normally pass the page URL or its title.

## Wayfinding operations

Used by `/wayfinder`. The **map** is a single page with **child** pages as tickets.

- **Map**: a page in the requests database titled `<effort> — map`, holding the Notes / Decisions-so-far / Fog body, tagged `wayfinder:map` (Tags property).
- **Child ticket**: a page whose body starts with `Part of:` and a link to the map, tagged `wayfinder:<type>` (`research`/`prototype`/`grilling`/`task`). Once claimed, the ticket's person property is set to the driving designer.
- **Blocking**: a **Blocked by** relation property pointing at the blocker pages. Where the database has no such relation, fall back to a `Blocked by:` line with page links at the top of the body. A ticket is unblocked when every blocker is resolved.
- **Frontier query**: query the database for the map's open children, drop any with an unresolved blocker or an assigned person; first in map order wins.
- **Claim**: set the person property to the driving designer, the session's first write.
- **Resolve**: post the answer as a comment, set Status to the resolved/done option, then append a context pointer (answer summary + page link) to the map's Decisions-so-far.
