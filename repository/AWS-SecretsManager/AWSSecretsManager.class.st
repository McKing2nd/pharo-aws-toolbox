Class {
	#name : 'AWSSecretsManager',
	#superclass : 'AWSService',
	#category : 'AWS-SecretsManager',
	#package : 'AWS-SecretsManager'
}

{ #category : 'execution' }
AWSSecretsManager >> execute: awsSecretManagerRequest [

	| httpRequest response |

	httpRequest := awsSecretManagerRequest asHttpRequest: self endpoint.
	self signRequest: httpRequest.
	
	response := self executeHttpRequest: httpRequest.
	response isSuccess 
		ifFalse: [ self handleErrorResponse: response ].
		
	^ awsSecretManagerRequest resultClass fromHttpResponse: response
]

{ #category : 'running' }
AWSSecretsManager >> executeHttpRequest: httpRequest [

	^ self httpClient 
			request: httpRequest; 
			execute; 
			response
]

{ #category : 'initialization' }
AWSSecretsManager >> initWithCredentials: aCredentials region: aRegion [

	super initWithCredentials: aCredentials region: aRegion.
	endpoint := 'https://secretsmanager.', region asLowercase, '.amazonaws.com'.
]

{ #category : 'as yet unclassified' }
AWSSecretsManager >> listSecrets [

	^self listSecrets: AWSSecretsManagerListRequest new
	
]

{ #category : 'as yet unclassified' }
AWSSecretsManager >> listSecrets: aListSecretsRequest [

	| response |
	
	response := self execute: aListSecretsRequest.

	^response

	
]
