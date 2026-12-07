___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "TAG",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "OpenPanel (unofficial)",
  "categories": [
    "ANALYTICS"
  ],
  "brand": {
    "id": "mbaersch",
    "displayName": "mbaersch",
    "thumbnail": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEAAAABABAMAAABYR2ztAAAAMFBMVEV0nPKUs/XT4Puxx/dFe+4tauwAAAAkZOwRcvckZOsAAP8lZOv9/v4YW+lShO/l7PyE38DwAAAAEHRSTlP//////+gAqgRXAf7/////V9N0PQAAAeZJREFUeNrtlb9rU1EUxz/vvAiS/tK0ta3a8PIQQXGI9cdYgkK3QujgICJBV/E/UIqgoIOKQ10zdXZoBynBgFN/UDqUCg7JpaCgYq1WE3mNtw7vvYamN3fUpXe6550P555zvufd60y/TeVotxrVVfeS296P9PyWqsUPiQ25iHVddbuzVmDbmbNHQDgA/jEgPr4Xbz0A3w8Fjz46l3uc9TUFkLkQrCiCU8Ml1QR6b7wGcmUFMjpXe3ATvUhhsnnEnSLATArofUVyGXkMjzwgnIf68ZD7eUIxEIB0vR8AvsUR5EmUamcKvgI/OAPwIgb6nsdFjZrL/AJwGmDKMwFSAG7NfwC6lTHCEXCf0ZmHPyMmQBfhexo9BWRNwFDUsEw7LZLRXgNxku8A7lrUPJyHX54F0C/hurLNQ7J/omwdGN14o+J5qBmJSrMKJ6pEAGMnP2ZhC+QTsGnUIgcdI/7gJLDvQkoArAAzR/sWoPZUmbSYBjoqC1EzDWqe2zXvmeWu5iOrdt8cQc9G1m0PtvYC4VTLRAmgHmg4tg07my2/nl4aA+pnNfC5AFdaygQ1f+j8zniYwcNrJ5dVyxGA3+x+Wir7Iux6Aa0OrsH/Arja/iwGkrMHSMiSHShJpmzzN1KS3ihaMqiu/wVZcoAziPByFwAAAABJRU5ErkJggg\u003d\u003d"
  },
  "description": "Unofficial OpenPanel server tag: sends events with visitor IP / user agent, converts GA4 ecommerce. Uses OpenPanel Track API (track, identify, profile counters, groups, revenue).",
  "containerContexts": [
    "SERVER"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "GROUP",
    "name": "connectionGroup",
    "displayName": "OpenPanel",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "clientId",
        "displayName": "Client ID",
        "simpleValueType": true,
        "valueHint": "e.g. 2a3b4c5d-...",
        "help": "Client of type write or root (Settings \u003e Clients).",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "alwaysInSummary": true
      },
      {
        "type": "TEXT",
        "name": "clientSecret",
        "displayName": "Client secret",
        "simpleValueType": true,
        "help": "Required for server-side requests. OpenPanel shows a secret only once, when a client is created: if you have not saved it (e.g. for the clients created during setup), create a new client of type write under Settings \u003e Clients.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "apiUrl",
        "displayName": "API URL",
        "simpleValueType": true,
        "valueHint": "https://api.openpanel.dev",
        "help": "Empty: https://api.openpanel.dev. Self-hosted: API URL of your instance. Another URL also has to be added to permission \u0027Sends HTTP requests\u0027 of this template.",
        "valueValidators": [
          {
            "type": "REGEX",
            "args": [
              "^\\s*(https://\\S+|\\{\\{.+\\}\\})?\\s*$"
            ],
            "errorMessage": "https:// URL."
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "forwardClient",
        "checkboxText": "Forward IP address and user agent of visitor",
        "simpleValueType": true,
        "defaultValue": true,
        "help": "From ip_override / user_agent of event or from request. OpenPanel derives geo, device and same device and session as for browser events from them. Without them, server events count as a separate visitor."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "actionGroup",
    "displayName": "Action",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "SELECT",
        "name": "action",
        "displayName": "Action",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "track",
            "displayValue": "Track event"
          },
          {
            "value": "identify",
            "displayValue": "Identify (create / update profile)"
          },
          {
            "value": "counter",
            "displayValue": "Increment / decrement profile property"
          },
          {
            "value": "group",
            "displayValue": "Create / update group"
          },
          {
            "value": "assign_group",
            "displayValue": "Assign profile to groups"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "track",
        "alwaysInSummary": true
      },
      {
        "type": "TEXT",
        "name": "profileId",
        "displayName": "Profile ID",
        "simpleValueType": true,
        "valueHint": "{{User ID}}",
        "help": "Empty: user_id of event, if any. Use same ID as identify in web SDK, so server events are assigned to same profile.",
        "enablingConditions": [
          {
            "paramName": "action",
            "paramValue": "group",
            "type": "NOT_EQUALS"
          }
        ]
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "trackGroup",
    "displayName": "Event",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "RADIO",
        "name": "paramsMode",
        "displayName": "Event parameters as properties",
        "radioItems": [
          {
            "value": "none",
            "displayValue": "None"
          },
          {
            "value": "all",
            "displayValue": "All (except GA4 and request internals)"
          },
          {
            "value": "list",
            "displayValue": "Selected parameters"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "none",
        "help": "page_location, page_title and page_referrer are always sent as __path, __title and __referrer."
      },
      {
        "type": "TEXT",
        "name": "paramsExcluded",
        "displayName": "Excluded parameters",
        "simpleValueType": true,
        "valueHint": "e.g. debug_mode, items",
        "help": "Comma separated.",
        "enablingConditions": [
          {
            "paramName": "paramsMode",
            "paramValue": "all",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "paramsIncluded",
        "displayName": "Parameters",
        "simpleValueType": true,
        "valueHint": "e.g. transaction_id, coupon",
        "help": "Comma separated.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "paramsMode",
            "paramValue": "list",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "ecommerceEnabled",
        "checkboxText": "Convert GA4 ecommerce events",
        "simpleValueType": true,
        "defaultValue": true,
        "help": "purchase and refund are sent as event revenue (refund negative), which OpenPanel needs for revenue reports. items of ecommerce events are summarized as flat properties."
      },
      {
        "type": "CHECKBOX",
        "name": "revenueInCents",
        "checkboxText": "Value is already in cents",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "For events named revenue. Otherwise value is multiplied by 100 (OpenPanel expects integer cents). Currency is not converted."
      },
      {
        "type": "RADIO",
        "name": "deviceIdMode",
        "displayName": "Visitor identification",
        "radioItems": [
          {
            "value": "ipua",
            "displayValue": "IP address and user agent (matches web SDK events)"
          },
          {
            "value": "field",
            "displayValue": "Own device ID"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "ipua",
        "help": "OpenPanel derives device and session from IP address and user agent. An own ID (__deviceId), e.g. GA4 client_id, recognizes visitors across days, but server events then no longer match web SDK events."
      },
      {
        "type": "TEXT",
        "name": "deviceIdValue",
        "displayName": "Device ID",
        "simpleValueType": true,
        "valueHint": "{{Event Data client_id}}",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "deviceIdMode",
            "paramValue": "field",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "trackGroups",
        "displayName": "Group IDs",
        "simpleValueType": true,
        "valueHint": "e.g. acme-inc",
        "help": "Comma separated. Groups are not added to events automatically, even after assignment."
      }
    ],
    "enablingConditions": [
      {
        "paramName": "action",
        "paramValue": "track",
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "identifyGroup",
    "displayName": "Profile",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "firstName",
        "displayName": "First name",
        "simpleValueType": true
      },
      {
        "type": "TEXT",
        "name": "lastName",
        "displayName": "Last name",
        "simpleValueType": true
      },
      {
        "type": "TEXT",
        "name": "email",
        "displayName": "Email",
        "simpleValueType": true
      },
      {
        "type": "TEXT",
        "name": "avatar",
        "displayName": "Avatar URL",
        "simpleValueType": true,
        "valueHint": "https://example.com/avatar.png"
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "profileProperties",
        "displayName": "Properties",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add property"
      }
    ],
    "enablingConditions": [
      {
        "paramName": "action",
        "paramValue": "identify",
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "counterGroup",
    "displayName": "Profile property",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "RADIO",
        "name": "counterDirection",
        "displayName": "Direction",
        "radioItems": [
          {
            "value": "increment",
            "displayValue": "Increment"
          },
          {
            "value": "decrement",
            "displayValue": "Decrement"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "increment"
      },
      {
        "type": "TEXT",
        "name": "counterProperty",
        "displayName": "Property",
        "simpleValueType": true,
        "valueHint": "e.g. orders",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "counterValue",
        "displayName": "Value",
        "simpleValueType": true,
        "valueHint": "1",
        "help": "Empty: 1.",
        "valueValidators": [
          {
            "type": "REGEX",
            "args": [
              "^\\s*(\\d+(\\.\\d+)?|\\{\\{.+\\}\\})?\\s*$"
            ],
            "errorMessage": "Positive number."
          }
        ]
      }
    ],
    "enablingConditions": [
      {
        "paramName": "action",
        "paramValue": "counter",
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "groupGroup",
    "displayName": "Group",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "groupId",
        "displayName": "Group ID",
        "simpleValueType": true,
        "valueHint": "e.g. acme-inc",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "groupType",
        "displayName": "Group type",
        "simpleValueType": true,
        "valueHint": "e.g. company",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "groupName",
        "displayName": "Group name",
        "simpleValueType": true,
        "valueHint": "e.g. Acme Inc.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ]
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "groupProperties",
        "displayName": "Properties",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add property"
      }
    ],
    "enablingConditions": [
      {
        "paramName": "action",
        "paramValue": "group",
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "assignGroup",
    "displayName": "Groups",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "assignGroupIds",
        "displayName": "Group IDs",
        "simpleValueType": true,
        "valueHint": "e.g. acme-inc, acme-sales",
        "help": "Comma separated.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ]
      }
    ],
    "enablingConditions": [
      {
        "paramName": "action",
        "paramValue": "assign_group",
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "advancedGroup",
    "displayName": "Advanced",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "TEXT",
        "name": "timeout",
        "displayName": "Timeout (ms)",
        "simpleValueType": true,
        "valueHint": "2000",
        "valueValidators": [
          {
            "type": "POSITIVE_NUMBER"
          }
        ],
        "defaultValue": "2000"
      }
    ]
  }
]


___SANDBOXED_JS_FOR_SERVER___

const getAllEventData = require('getAllEventData');
const getRemoteAddress = require('getRemoteAddress');
const getRequestHeader = require('getRequestHeader');
const getType = require('getType');
const JSON = require('JSON');
const logToConsole = require('logToConsole');
const makeNumber = require('makeNumber');
const makeString = require('makeString');
const Math = require('Math');
const Object = require('Object');
const sendHttpRequest = require('sendHttpRequest');

const DEFAULT_API_URL = 'https://api.openpanel.dev';

// Event data keys that are mapped to OpenPanel fields or only describe the request.
const RESERVED_KEYS = ['event_name', 'page_location', 'page_title', 'page_referrer', 'page_hostname', 'page_path',
  'ip_override', 'user_agent', 'client_id', 'user_id', 'language', 'screen_resolution', 'engagement_time_msec',
  'ga_session_id', 'ga_session_number', 'session_engaged', 'value', 'currency'];

const ECOMMERCE_EVENTS = ['add_payment_info', 'add_shipping_info', 'add_to_cart', 'add_to_wishlist', 'begin_checkout',
  'purchase', 'refund', 'remove_from_cart', 'select_item', 'select_promotion', 'view_cart', 'view_item',
  'view_item_list', 'view_promotion'];
const TRANSACTION_KEYS = ['transaction_id', 'tax', 'shipping', 'coupon', 'affiliation'];
const SINGLE_ITEM_KEYS = ['item_id', 'item_name', 'item_brand', 'item_category', 'item_variant', 'price', 'quantity'];

const eventData = getAllEventData();

/* ---------- helpers ---------- */

// makeString() turns undefined into "undefined"; empty fields must stay empty.
function str(value) {
  return value === undefined || value === null ? '' : makeString(value);
}

function isSet(value) {
  return str(value).trim() !== '';
}

function splitList(value) {
  if (getType(value) === 'array') return value.map(str).filter(isSet);
  return str(value).split(',')
    .map(function (s) { return s.trim(); })
    .filter(function (s) { return s !== ''; });
}

// Values from variables keep their type.
function tableToObject(rows) {
  const result = {};
  (rows || []).forEach(function (row) {
    const key = str(row.key).trim();
    if (key === '') return;
    result[key] = row.value === undefined || row.value === null ? '' : row.value;
  });
  return result;
}

function hasKeys(obj) {
  return Object.keys(obj).length > 0;
}

function isInternalKey(key) {
  return RESERVED_KEYS.indexOf(key) >= 0 || key.indexOf('x-') === 0 || key.indexOf('x_') === 0;
}

// Empty field: user_id of the event, if any.
function profileId() {
  return str(isSet(data.profileId) ? data.profileId : eventData.user_id).trim();
}

/* ---------- payloads ---------- */

function sourceEventName() {
  return str(eventData.event_name).trim();
}

function isEcommerceEvent() {
  return data.ecommerceEnabled !== false && ECOMMERCE_EVENTS.indexOf(sourceEventName()) >= 0;
}

// OpenPanel only counts revenue of events named "revenue".
function eventName() {
  const name = sourceEventName();
  if (name === 'page_view') return 'screen_view';
  if (data.ecommerceEnabled !== false && (name === 'purchase' || name === 'refund')) return 'revenue';
  return name;
}

function copyDefined(target, source, keys) {
  keys.forEach(function (key) {
    const value = source[key];
    if (value !== undefined && value !== null && value !== '') target[key] = value;
  });
}

// Flat summary instead of the items array, which OpenPanel would store as items.0.item_id etc.
function addItemSummary(props) {
  const items = eventData.items;
  if (getType(items) !== 'array' || items.length === 0) return;
  const ids = [];
  const names = [];
  let count = 0;
  items.forEach(function (item) {
    if (getType(item) !== 'object') return;
    if (isSet(item.item_id)) ids.push(str(item.item_id));
    if (isSet(item.item_name)) names.push(str(item.item_name));
    const quantity = makeNumber(item.quantity);
    count += getType(quantity) === 'number' && quantity === quantity ? quantity : 1;
  });
  if (ids.length > 0) props.item_ids = ids.join(',');
  if (names.length > 0) props.item_names = names.join(',');
  props.item_count = count;
  if (items.length === 1 && getType(items[0]) === 'object') copyDefined(props, items[0], SINGLE_ITEM_KEYS);
}

function revenueCents() {
  const amount = makeNumber(eventData.value);
  if (getType(amount) !== 'number' || amount !== amount || amount === 0) return undefined;
  // OpenPanel expects integer cents.
  const cents = Math.round(data.revenueInCents ? amount : amount * 100);
  return sourceEventName() === 'refund' ? -Math.abs(cents) : cents;
}

function eventProperties() {
  const props = {};
  const mode = data.paramsMode;
  if (mode === 'all') {
    const excluded = splitList(data.paramsExcluded);
    Object.keys(eventData).forEach(function (key) {
      if (isInternalKey(key) || excluded.indexOf(key) >= 0) return;
      if (key === 'items' && isEcommerceEvent()) return;
      const value = eventData[key];
      if (value !== undefined && value !== null) props[key] = value;
    });
  } else if (mode === 'list') {
    splitList(data.paramsIncluded).forEach(function (key) {
      const value = eventData[key];
      if (value !== undefined && value !== null) props[key] = value;
    });
  }
  // Same reserved properties as the web SDK sends.
  if (isSet(eventData.page_location)) props.__path = str(eventData.page_location);
  if (isSet(eventData.page_title)) props.__title = str(eventData.page_title);
  if (eventName() === 'screen_view' && isSet(eventData.page_referrer)) {
    props.__referrer = str(eventData.page_referrer);
  }
  if (isEcommerceEvent()) {
    copyDefined(props, eventData, ['value', 'currency']);
    addItemSummary(props);
    if (sourceEventName() === 'purchase' || sourceEventName() === 'refund') {
      copyDefined(props, eventData, TRANSACTION_KEYS);
    }
  }
  // Own stable ID instead of the IP and user agent hash.
  if (data.deviceIdMode === 'field' && isSet(data.deviceIdValue)) {
    props.__deviceId = str(data.deviceIdValue).trim();
  }
  if (eventName() === 'revenue') {
    const cents = revenueCents();
    if (cents !== undefined) props.__revenue = cents;
  }
  return props;
}

function buildRequest() {
  const action = data.action || 'track';
  const pid = profileId();

  if (action === 'track') {
    const name = eventName();
    if (name === '') return { error: 'event name is missing' };
    const payload = { name: name, properties: eventProperties() };
    if (pid !== '') payload.profileId = pid;
    const groups = splitList(data.trackGroups);
    if (groups.length > 0) payload.groups = groups;
    return { type: 'track', payload: payload };
  }

  if (action === 'identify') {
    if (pid === '') return { error: 'profile ID is missing' };
    const payload = { profileId: pid };
    if (isSet(data.firstName)) payload.firstName = str(data.firstName).trim();
    if (isSet(data.lastName)) payload.lastName = str(data.lastName).trim();
    if (isSet(data.email)) payload.email = str(data.email).trim();
    if (isSet(data.avatar)) payload.avatar = str(data.avatar).trim();
    const props = tableToObject(data.profileProperties);
    if (hasKeys(props)) payload.properties = props;
    return { type: 'identify', payload: payload };
  }

  if (action === 'counter') {
    if (pid === '') return { error: 'profile ID is missing' };
    if (!isSet(data.counterProperty)) return { error: 'property is missing' };
    const payload = { profileId: pid, property: str(data.counterProperty).trim() };
    if (isSet(data.counterValue)) {
      const value = makeNumber(data.counterValue);
      if (getType(value) !== 'number' || value !== value) return { error: 'value is not a number' };
      payload.value = value;
    }
    return { type: data.counterDirection === 'decrement' ? 'decrement' : 'increment', payload: payload };
  }

  if (action === 'group') {
    if (!isSet(data.groupId) || !isSet(data.groupType) || !isSet(data.groupName)) {
      return { error: 'group ID, type and name are required' };
    }
    const payload = { id: str(data.groupId).trim(), type: str(data.groupType).trim(), name: str(data.groupName).trim() };
    const props = tableToObject(data.groupProperties);
    if (hasKeys(props)) payload.properties = props;
    return { type: 'group', payload: payload };
  }

  if (action === 'assign_group') {
    const groupIds = splitList(data.assignGroupIds);
    if (groupIds.length === 0) return { error: 'group IDs are missing' };
    const payload = { groupIds: groupIds };
    if (pid !== '') payload.profileId = pid;
    return { type: 'assign_group', payload: payload };
  }

  return { error: 'unknown action ' + action };
}

/* ---------- request ---------- */

function requestHeaders() {
  const headers = {
    'content-type': 'application/json',
    'openpanel-client-id': str(data.clientId).trim(),
    'openpanel-client-secret': str(data.clientSecret).trim(),
    'openpanel-sdk-name': 'gtm-server'
  };
  // IP and user agent of the visitor: OpenPanel derives geo, device and the same
  // device and session ID as for browser events from them.
  if (data.forwardClient !== false) {
    const ip = str(eventData.ip_override || getRemoteAddress()).trim();
    const ua = str(eventData.user_agent || getRequestHeader('user-agent')).trim();
    if (ip !== '') headers['openpanel-client-ip'] = ip;
    if (ua !== '') headers['user-agent'] = ua;
  }
  return headers;
}

function apiUrl() {
  const base = isSet(data.apiUrl) ? str(data.apiUrl).trim() : DEFAULT_API_URL;
  return (base.charAt(base.length - 1) === '/' ? base.slice(0, -1) : base) + '/track';
}

function log(msg, value) {
  if (value === undefined) {
    logToConsole('[OpenPanel tag] ' + msg);
  } else {
    logToConsole('[OpenPanel tag] ' + msg, value);
  }
}

const request = buildRequest();

if (request.error) {
  log('ERROR: request not sent: ' + request.error);
  data.gtmOnFailure();
} else {
  const url = apiUrl();
  const body = JSON.stringify(request);
  sendHttpRequest(url, function (statusCode, headers, responseBody) {
    if (statusCode >= 200 && statusCode < 300) {
      data.gtmOnSuccess();
    } else {
      log('ERROR: OpenPanel responded with status ' + statusCode, responseBody);
      data.gtmOnFailure();
    }
  }, { headers: requestHeaders(), method: 'POST', timeout: makeNumber(data.timeout) || 2000 }, body);
}


___SERVER_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "read_event_data",
        "versionId": "1"
      },
      "param": [
        {
          "key": "eventDataAccess",
          "value": {
            "type": 1,
            "string": "any"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "send_http",
        "versionId": "1"
      },
      "param": [
        {
          "key": "allowedUrls",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://api.openpanel.dev/*"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "read_request",
        "versionId": "1"
      },
      "param": [
        {
          "key": "headerWhitelist",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "headerName"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "user-agent"
                  }
                ]
              }
            ]
          }
        },
        {
          "key": "remoteAddressAllowed",
          "value": {
            "type": 8,
            "boolean": true
          }
        },
        {
          "key": "headersAllowed",
          "value": {
            "type": 8,
            "boolean": true
          }
        },
        {
          "key": "requestAccess",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "headerAccess",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "queryParameterAccess",
          "value": {
            "type": 1,
            "string": "any"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "logging",
        "versionId": "1"
      },
      "param": [
        {
          "key": "environments",
          "value": {
            "type": 1,
            "string": "debug"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: Page view is sent as screen_view with visitor IP and user agent
  code: |-
    runCode(mockData);

    assertThat(requests.length).isEqualTo(1);
    assertThat(requests[0].url).isEqualTo('https://api.openpanel.dev/track');
    assertThat(requests[0].options.method).isEqualTo('POST');
    assertThat(requests[0].options.headers).isEqualTo({
      'content-type': 'application/json',
      'openpanel-client-id': 'client-1',
      'openpanel-client-secret': 'secret-1',
      'openpanel-sdk-name': 'gtm-server',
      'openpanel-client-ip': '203.0.113.7',
      'user-agent': 'Mozilla/5.0 Test'
    });
    assertThat(requests[0].body).isEqualTo({type: 'track', payload: {name: 'screen_view', properties: {
      __path: 'https://shop.example/p?x=1', __title: 'Product', __referrer: 'https://google.com/'}}});
    assertApi('gtmOnSuccess').wasCalled();
- name: IP and user agent fall back to request
  code: |-
    eventData.ip_override = undefined;
    eventData.user_agent = undefined;

    runCode(mockData);

    assertThat(requests[0].options.headers['openpanel-client-ip']).isEqualTo('198.51.100.1');
    assertThat(requests[0].options.headers['user-agent']).isEqualTo('Request UA');
- name: Forwarding can be switched off
  code: |-
    mockData.forwardClient = false;

    runCode(mockData);

    assertThat(requests[0].options.headers['openpanel-client-ip']).isEqualTo(undefined);
    assertThat(requests[0].options.headers['user-agent']).isEqualTo(undefined);
- name: Other event with all parameters, exclusions, profile and groups
  code: |-
    eventData.event_name = 'generate_lead';
    eventData.transaction_id = 'T-1';
    eventData.coupon = 'XMAS';
    eventData.debug_mode = true;
    eventData['x-ga-measurement_id'] = 'G-1';
    eventData.user_id = 'u-1';
    mockData.paramsMode = 'all';
    mockData.paramsExcluded = 'debug_mode, items';
    eventData.__deviceId = 'dev-1';
    mockData.trackGroups = 'acme, , beta';

    runCode(mockData);

    assertThat(requests[0].body).isEqualTo({type: 'track', payload: {name: 'generate_lead', properties: {
      transaction_id: 'T-1', coupon: 'XMAS', __deviceId: 'dev-1', __path: 'https://shop.example/p?x=1',
      __title: 'Product'}, profileId: 'u-1', groups: ['acme', 'beta']}});
- name: Selected parameters and profile ID field
  code: |-
    eventData.transaction_id = 'T-1';
    eventData.coupon = 'XMAS';
    mockData.paramsMode = 'list';
    mockData.paramsIncluded = 'transaction_id, missing';
    mockData.profileId = 'p-9';

    runCode(mockData);

    assertThat(requests[0].body).isEqualTo({type: 'track', payload: {name: 'screen_view', properties: {
      transaction_id: 'T-1', __path: 'https://shop.example/p?x=1', __title: 'Product',
      __referrer: 'https://google.com/'},
      profileId: 'p-9'}});
- name: Purchase is sent as revenue event with transaction data and item summary
  code: |-
    eventData.event_name = 'purchase';
    eventData.value = 59.97;
    eventData.currency = 'EUR';
    eventData.transaction_id = 'T-1';
    eventData.tax = 9.58;
    eventData.coupon = '';
    eventData.items = [
      {item_id: 'SKU1', item_name: 'Shirt', price: 19.99, quantity: 2},
      {item_id: 'SKU2', item_name: 'Cap', price: 19.99}
    ];

    runCode(mockData);

    assertThat(requests[0].body.payload.name).isEqualTo('revenue');
    assertThat(requests[0].body.payload.properties).isEqualTo({__path: 'https://shop.example/p?x=1',
      __title: 'Product', value: 59.97, currency: 'EUR', item_ids: 'SKU1,SKU2', item_names: 'Shirt,Cap',
      item_count: 3, transaction_id: 'T-1', tax: 9.58, __revenue: 5997});
- name: Refund is sent as negative revenue
  code: |-
    eventData.event_name = 'refund';
    eventData.value = '10';
    eventData.transaction_id = 'T-1';

    runCode(mockData);

    assertThat(requests[0].body.payload.name).isEqualTo('revenue');
    assertThat(requests[0].body.payload.properties.__revenue).isEqualTo(-1000);
    assertThat(requests[0].body.payload.properties.transaction_id).isEqualTo('T-1');
- name: Single item event gets item fields, items array is not passed on
  code: |-
    eventData.event_name = 'view_item';
    eventData.value = 19.99;
    eventData.currency = 'EUR';
    eventData.items = [{item_id: 'SKU1', item_name: 'Shirt', item_brand: 'Acme', item_category: 'Apparel',
      price: 19.99, quantity: 1, index: 0}];
    mockData.paramsMode = 'all';

    runCode(mockData);

    assertThat(requests[0].body.payload.name).isEqualTo('view_item');
    assertThat(requests[0].body.payload.properties).isEqualTo({__path: 'https://shop.example/p?x=1',
      __title: 'Product', value: 19.99, currency: 'EUR', item_ids: 'SKU1', item_names: 'Shirt', item_count: 1,
      item_id: 'SKU1', item_name: 'Shirt', item_brand: 'Acme', item_category: 'Apparel', price: 19.99,
      quantity: 1});
- name: Conversion off keeps purchase and items
  code: |-
    eventData.event_name = 'purchase';
    eventData.value = 20;
    eventData.items = [{item_id: 'SKU1'}];
    mockData.ecommerceEnabled = false;
    mockData.paramsMode = 'all';

    runCode(mockData);

    assertThat(requests[0].body.payload).isEqualTo({name: 'purchase', properties: {items: [{item_id: 'SKU1'}],
      __path: 'https://shop.example/p?x=1', __title: 'Product'}});
- name: Event named revenue sends value in cents
  code: |-
    eventData.event_name = 'revenue';
    eventData.value = 2500;
    mockData.revenueInCents = true;

    runCode(mockData);

    assertThat(requests[0].body.payload.properties.__revenue).isEqualTo(2500);
- name: Identify with standard fields and properties
  code: |-
    mockData.action = 'identify';
    mockData.profileId = 'u-1';
    mockData.firstName = 'Max';
    mockData.email = 'max@example.com';
    mockData.profileProperties = [{key: 'plan', value: 'pro'}];

    runCode(mockData);

    assertThat(requests[0].body).isEqualTo({type: 'identify', payload: {profileId: 'u-1', firstName: 'Max',
      email: 'max@example.com', properties: {plan: 'pro'}}});
- name: Increment and decrement profile property
  code: |-
    eventData.user_id = 'u-1';
    mockData.action = 'counter';
    mockData.counterProperty = 'orders';
    runCode(mockData);
    mockData.counterDirection = 'decrement';
    mockData.counterValue = '2.5';
    runCode(mockData);

    assertThat(requests[0].body).isEqualTo({type: 'increment', payload: {profileId: 'u-1', property: 'orders'}});
    assertThat(requests[1].body).isEqualTo({type: 'decrement', payload: {profileId: 'u-1', property: 'orders',
      value: 2.5}});
- name: Group and group assignment
  code: |-
    mockData.action = 'group';
    mockData.groupId = 'acme';
    mockData.groupType = 'company';
    mockData.groupName = 'Acme Inc.';
    mockData.groupProperties = [{key: 'seats', value: 12}];
    runCode(mockData);
    mockData.action = 'assign_group';
    mockData.profileId = 'u-1';
    mockData.assignGroupIds = 'acme, acme-sales';
    runCode(mockData);

    assertThat(requests[0].body).isEqualTo({type: 'group', payload: {id: 'acme', type: 'company',
      name: 'Acme Inc.', properties: {seats: 12}}});
    assertThat(requests[1].body).isEqualTo({type: 'assign_group', payload: {groupIds: ['acme', 'acme-sales'],
      profileId: 'u-1'}});
- name: Own device ID from field
  code: |-
    mockData.deviceIdMode = 'field';
    mockData.deviceIdValue = ' 123.456 ';
    runCode(mockData);
    mockData.deviceIdMode = 'ipua';
    runCode(mockData);

    assertThat(requests[0].body.payload.properties.__deviceId).isEqualTo('123.456');
    assertThat(requests[1].body.payload.properties.__deviceId).isEqualTo(undefined);
- name: Self-hosted API URL
  code: |-
    mockData.apiUrl = ' https://op.example.com/api/ ';

    runCode(mockData);

    assertThat(requests[0].url).isEqualTo('https://op.example.com/api/track');
- name: Missing required data fails without request
  code: |-
    mockData.action = 'identify';
    runCode(mockData);
    mockData.action = 'counter';
    mockData.profileId = 'u-1';
    runCode(mockData);
    mockData.action = 'track';
    eventData.event_name = '';
    runCode(mockData);

    assertThat(requests.length).isEqualTo(0);
    assertApi('gtmOnFailure').wasCalled();
- name: Error response fails tag
  code: |-
    responseStatus = 401;

    runCode(mockData);

    assertApi('gtmOnFailure').wasCalled();
    assertApi('gtmOnSuccess').wasNotCalled();
setup: |-
  const JSON = require('JSON');

  let requests = [];
  let responseStatus = 200;

  const eventData = {
    event_name: 'page_view',
    page_location: 'https://shop.example/p?x=1',
    page_title: 'Product',
    page_referrer: 'https://google.com/',
    ip_override: '203.0.113.7',
    user_agent: 'Mozilla/5.0 Test',
    client_id: '123.456',
    language: 'de-de'
  };

  const mockData = {
    clientId: 'client-1',
    clientSecret: 'secret-1',
    forwardClient: true,
    action: 'track',
    paramsMode: 'none',
    ecommerceEnabled: true,
    revenueInCents: false,
    counterDirection: 'increment'
  };

  mock('getAllEventData', function () {
    return eventData;
  });

  mock('getRemoteAddress', function () {
    return '198.51.100.1';
  });

  mock('getRequestHeader', function (name) {
    return name === 'user-agent' ? 'Request UA' : undefined;
  });

  mock('sendHttpRequest', function (url, callback, options, body) {
    requests.push({url: url, options: options, body: JSON.parse(body)});
    callback(responseStatus, {}, '{}');
  });


___NOTES___

Created on 07.12.2026, 22:08:14


