# OpenPanel (unofficial) – Server-side GTM Tag Template

An **unofficial** server-side Google Tag Manager tag template for [OpenPanel](https://openpanel.dev/), the
open-source analytics platform. It sends data via the [OpenPanel Track API](https://openpanel.dev/docs/api/track):

- **Track events** – events from a client (e.g. GA4) with IP address and user agent of the visitor, pageviews
  and GA4 ecommerce conversion included
- **Profiles** – identify, profile counters (increment / decrement)
- **Groups** – create / update groups, assign profiles

Use it as tracker on its own ([Server-side only](#server-side-only)) or as companion to the OpenPanel web SDK
or the [OpenPanel (unofficial) web template](https://github.com/mbaersch/openpanel-tag): enrich profiles or
send events from the server, e.g. confirmed orders, while regular tracking runs in the browser.

Works with OpenPanel Cloud and self-hosted instances. This template is not affiliated with or supported by
OpenPanel.

![Template Status](https://img.shields.io/badge/Community%20Template%20Gallery%20Status-submitted-orange) ![Repo Size](https://img.shields.io/github/repo-size/mbaersch/openpanel-tag-server) ![License](https://img.shields.io/github/license/mbaersch/openpanel-tag-server)

## Setup

1. Import `template.tpl` in your server container under *Templates → Tag Templates → New → ⋮ → Import*.
2. In OpenPanel, create a new client of type *write* under *Settings → Clients* and copy client ID and
   secret. OpenPanel shows a secret only once, right after a client is created. The clients that already
   exist after setting up a project are of no use here, because their secrets were never shown. A separate
   client for the server container can also be replaced later without touching the web tracking.
3. Create a tag, enter client ID and secret, choose an action and add a trigger.

## Same visitor and session as in the browser

OpenPanel works without cookies: it derives device and session from IP address and user agent of the visitor.
With *Forward IP address and user agent of visitor* (default on) the tag sends them as `openpanel-client-ip`
and `user-agent` headers, taken from `ip_override` / `user_agent` of the event or from the request. Server
events then land in the same device and session as the browser events of the visitor, without any shared ID.
OpenPanel also uses them for geo location and device detection.

Without forwarding, OpenPanel sees the IP address of your server container, and all events count as one
separate visitor.

Alternatively, *Visitor identification* can use an own device ID, see
[Server-side only](#server-side-only).

## Server-side only

OpenPanel does not use cookies or browser IDs: even with the web SDK, its server derives device and session
from IP address and user agent. With forwarding switched on, events from a GA4 client therefore give OpenPanel
the same information as the browser, and the tag can replace the web SDK completely.

Mapping of incoming event data:

| Event data | OpenPanel |
|---|---|
| `event_name` | event name (`page_view` → `screen_view`, see also [GA4 ecommerce](#ga4-ecommerce)) |
| `page_location` | `__path` (full URL incl. UTM parameters, like the web SDK) |
| `page_title` | `__title` |
| `page_referrer` | `__referrer` (pageviews only) |
| `ip_override`, else remote address of request | `openpanel-client-ip` header |
| `user_agent`, else `user-agent` header of request | `user-agent` header |
| `user_id` (if *Profile ID* is empty) | `profileId` |

Differences to the web SDK:

- No automatic browser features: outgoing links, clicks on `data-track` attributes, session replay and
  `getDeviceId()`. Send what you need as events through the GA4 client.
- No bot heuristics: requests with a valid client secret are never flagged as suspected bots by OpenPanel
  (datacenter IPs, header anomalies). Server requests need the secret, so bots that run the GA4 script reach
  OpenPanel unfiltered.
- The real IP address of the visitor has to reach the server container. Behind a proxy or CDN that does not
  forward it, all visitors share one device and session.
- Use triggers to select events: GA4 also sends events like `user_engagement`.

To recognize visitors across days and changing IP addresses, set *Visitor identification* to *Own device ID*
and enter e.g. `{{Event Data client_id}}`. It is sent as `__deviceId` and replaces the IP and user agent
hash for device and session. With the GA4 `client_id` this relies on the GA4 cookie, so it needs consent, and
server events no longer match browser events of the web SDK: do not use it together with the web SDK. IP
address and user agent are still forwarded for geo location and device detection.

## Connection

| Field | Description |
|---|---|
| Client ID, client secret | Client of type write or root, see [Setup](#setup). The secret marks requests as server-side, so OpenPanel does not treat them as bots. Revenue requires it. |
| API URL | Default `https://api.openpanel.dev` – see below |
| Forward IP address and user agent of visitor | See above |

### Self-hosted OpenPanel

Enter the API URL of your instance (the tag appends `/track`) and add it to permission *Sends HTTP requests*
of the template (*Templates → OpenPanel (unofficial) → Permissions*), e.g. as
`https://openpanel.example.com/api/*`. Otherwise GTM blocks the request.

## Actions

Every action except *Create / update group* uses a **Profile ID**. Empty field: `user_id` of the event, if
any. Use the same ID as for identify in the web SDK, so that server data belongs to the same profile.

| Action | OpenPanel type | Fields |
|---|---|---|
| Track event | `track` | see below |
| Identify | `identify` | first name, last name, email, avatar URL, properties |
| Increment / decrement profile property | `increment` / `decrement` | property, value (default 1) |
| Create / update group | `group` | group ID, type, name, properties |
| Assign profile to groups | `assign_group` | group IDs (comma separated) |

### Track event

- **Event name**: `event_name` of the event; `page_view` is sent as `screen_view`, like the web SDK does, and
  with ecommerce conversion `purchase` and `refund` as `revenue`.
- `page_location`, `page_title` and (for pageviews) `page_referrer` are sent as `__path`, `__title` and
  `__referrer`.
- **Visitor identification**: IP address and user agent (default, matches web SDK events) or an own device
  ID from any variable, sent as `__deviceId`.
- **Event parameters as properties**: none (default), all, or selected parameters. *All* skips parameters
  that are mapped to OpenPanel fields or describe the request (`page_*`, `ip_override`, `user_agent`,
  `client_id`, `user_id`, `ga_session_*`, `value`, `currency`, `x-ga-*` and similar). More parameters can be
  excluded.
- **Group IDs**: groups to attach to the event. OpenPanel does not add them automatically, even after an
  assignment.

To rename events or change parameters, use transformations in the server container.

### GA4 ecommerce

OpenPanel has no ecommerce schema. It counts revenue only for events named `revenue`, with the amount in
integer cents in `__revenue`. Nested properties such as the GA4 `items` array are stored flattened
(`items.0.item_id`, `items.0.price`, …) and are hardly usable in reports.

With *Convert GA4 ecommerce events* (default on), the tag therefore converts the
[GA4 ecommerce events](https://developers.google.com/analytics/devguides/collection/ga4/reference/events):

| GA4 event | Sent to OpenPanel |
|---|---|
| `purchase` | event `revenue`, `__revenue` = `value` in cents, plus `transaction_id`, `tax`, `shipping`, `coupon`, `affiliation` |
| `refund` | event `revenue` with negative `__revenue`, plus transaction data |
| other ecommerce events (`view_item`, `add_to_cart`, `begin_checkout`, …) | same name |

For all of them, `value` and `currency` are added, and `items` is replaced by a flat summary:

| Property | Content |
|---|---|
| `item_ids`, `item_names` | comma separated |
| `item_count` | sum of `quantity` (1 per item without quantity) |
| `item_id`, `item_name`, `item_brand`, `item_category`, `item_variant`, `price`, `quantity` | only for events with exactly one item |

In funnels, the last step is therefore `revenue`, not `purchase`. Use a second tag with conversion switched off
if you also need `purchase` as an event.

Revenue is multiplied by 100 unless *Value is already in cents* is checked. Currency is not converted. Any
other event named `revenue` (e.g. renamed by a transformation) also sends its `value` as `__revenue`. Revenue
requires the client secret.

Values from variables and table fields keep their type.

## Debugging

The tag fails if required data is missing (e.g. identify without profile ID) or if OpenPanel responds with a
status other than 2xx. The reason is written to the console in preview mode, prefixed with `[OpenPanel tag]`.

## Permissions

| Permission | Scope |
|---|---|
| Reads event data | any |
| Sends HTTP requests | `https://api.openpanel.dev/*` |
| Reads request | `user-agent` header, remote address |
| Logs to console | debug mode only |

## Development

The tests in the `___TESTS___` section of `template.tpl` run in the GTM template editor (*Tests → Run
tests*). For quick local checks of the template logic there is a Node runner with a minimal emulation of
the sandbox APIs:

```bash
node res/run-tests.js            # VERBOSE=1 also prints the logToConsole output
```

It does not replace the test run in GTM: the real sandbox, permissions and API behavior are only checked
there.

## License

[Apache License 2.0](LICENSE)
