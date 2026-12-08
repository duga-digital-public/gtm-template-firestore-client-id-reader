___INFO___

{
  "type": "MACRO",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "Firestore Client ID ad reader",
  "description": "Pass in client_id - get ad id or false",
  "containerContexts": [
    "SERVER"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "TEXT",
    "name": "gcpProjectId",
    "displayName": "GCP Project ID",
    "simpleValueType": true
  },
  {
    "type": "TEXT",
    "name": "collectionId",
    "displayName": "Firestore collection ID",
    "simpleValueType": true
  }
]


___SANDBOXED_JS_FOR_SERVER___

const log = require('logToConsole');
const Firestore = require('Firestore');
const getType = require('getType');

const Promise = require('Promise');
const JSON = require('JSON');
const getRequestQueryParameter = require('getRequestQueryParameter');

const cid = getRequestQueryParameter('cid');
const collectionId = data.collectionId;
const projectId = data.gcpProjectId;

// --------------------
// Entry point
// --------------------
return getAdId(cid);

// --------------------
// CID Finder
// --------------------
function getAdId(cid) {
  return getFromFirestore(collectionId, cid)
    .then(function (result) {
      return result || false;
    });
}

// --------------------
// Firestore access
// --------------------
function getFromFirestore(collectionId, keyValue) {
  if (!keyValue) {
    return Promise.resolve(false);
  }

  var firestore = Firestore;
  if (getType(Firestore) === 'function') {
    firestore = Firestore();
  }

  return firestore
    .query(
      collectionId,
      [
        ['client_id', '==', cid]
      ],
      {
        projectId: projectId,
        limit: 1
      }
    )
    .then(function (result) {
      if (!result || !result.length) {
        log('No document found for: ' + keyValue);
        return false;
      }

      log('Found match for: ' + keyValue);
    
      var docData = result[0].data;
      var docDataClean = {};
      
      for (var key in docData) {
        if (key !== 'timestamp_delete') {
          docDataClean[key] = docData[key];
        }
      }

      return docDataClean;
    
    })
    .catch(function (err) {
      log('Firestore query error: ' + JSON.stringify(err));
      return false;
    });
}


___SERVER_PERMISSIONS___

[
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
  },
  {
    "instance": {
      "key": {
        "publicId": "access_firestore",
        "versionId": "1"
      },
      "param": [
        {
          "key": "allowedOptions",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "projectId"
                  },
                  {
                    "type": 1,
                    "string": "path"
                  },
                  {
                    "type": 1,
                    "string": "operation"
                  },
                  {
                    "type": 1,
                    "string": "databaseId"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "*"
                  },
                  {
                    "type": 1,
                    "string": "*"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "(default)"
                  }
                ]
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
          "key": "queryParametersAllowed",
          "value": {
            "type": 8,
            "boolean": true
          }
        },
        {
          "key": "queryParameterAccess",
          "value": {
            "type": 1,
            "string": "specific"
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
          "key": "queryParameterWhitelist",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "queryParameter"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "cid"
                  }
                ]
              }
            ]
          }
        },
        {
          "key": "headerAccess",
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
  }
]


___TESTS___

scenarios: []


___NOTES___

Created on 05/03/2026, 09:22:19


