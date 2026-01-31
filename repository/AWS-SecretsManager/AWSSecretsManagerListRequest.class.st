Class {
	#name : 'AWSSecretsManagerListRequest',
	#superclass : 'AWSSecretsManagerRequest',
	#instVars : [
		'filters',
		'key',
		'includePlannedDeletion',
		'maxResults',
		'nextToken',
		'sortBy',
		'sortOrder'
	],
	#category : 'AWS-SecretsManager',
	#package : 'AWS-SecretsManager'
}

{ #category : 'accessing' }
AWSSecretsManagerListRequest >> operationName [ 
	^'ListSecrets'
]

{ #category : 'accessing' }
AWSSecretsManagerListRequest >> resultClass [ 

	^AWSGenericResult 
]
