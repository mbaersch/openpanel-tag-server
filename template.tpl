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
    "displayName": "mbaersch"
  },
  "description": "Unofficial OpenPanel server tag: tracks events with visitor IP / user agent (same session as web SDK) or enriches profiles: identify, increment / decrement, groups.",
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
        "help": "Client of type write or root (Settings > Clients).",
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
        "help": "Required for server-side requests.",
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
        "help": "Empty: https://api.openpanel.dev. Self-hosted: API URL of your instance. Another URL also has to be added to permission 'Sends HTTP requests' of this template.",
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
        "name": "revenueEnabled",
        "checkboxText": "Send revenue (__revenue)",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "From value of event. Requires client secret. Currency is not converted."
      },
      {
        "type": "CHECKBOX",
        "name": "revenueInCents",
        "checkboxText": "Value is already in cents",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Otherwise value is multiplied by 100 (OpenPanel expects integer cents).",
        "enablingConditions": [
          {
            "paramName": "revenueEnabled",
            "paramValue": true,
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

function eventName() {
  const name = str(eventData.event_name).trim();
  return name === 'page_view' ? 'screen_view' : name;
}

function eventProperties() {
  const props = {};
  const mode = data.paramsMode;
  if (mode === 'all') {
    const excluded = splitList(data.paramsExcluded);
    Object.keys(eventData).forEach(function (key) {
      if (isInternalKey(key) || excluded.indexOf(key) >= 0) return;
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
  if (data.revenueEnabled) {
    const amount = makeNumber(eventData.value);
    // OpenPanel expects integer cents.
    if (getType(amount) === 'number' && amount === amount && amount !== 0) {
      props.__revenue = Math.round(data.revenueInCents ? amount : amount * 100);
    }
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
          "key": "headersAllowed",
          "value": {
            "type": 8,
            "boolean": true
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
    eventData.event_name = 'purchase';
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

    assertThat(requests[0].body).isEqualTo({type: 'track', payload: {name: 'purchase', properties: {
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
- name: Revenue in cents from value
  code: |-
    eventData.event_name = 'purchase';
    eventData.value = 19.99;
    mockData.revenueEnabled = true;
    runCode(mockData);
    eventData.value = '2500';
    mockData.revenueInCents = true;
    runCode(mockData);

    assertThat(requests[0].body.payload.properties.__revenue).isEqualTo(1999);
    assertThat(requests[1].body.payload.properties.__revenue).isEqualTo(2500);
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
    revenueEnabled: false,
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

Source: https://github.com/mbaersch/openpanel-tag-server
