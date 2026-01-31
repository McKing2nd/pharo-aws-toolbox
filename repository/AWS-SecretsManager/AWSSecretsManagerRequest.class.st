Class {
	#name : 'AWSSecretsManagerRequest',
	#superclass : 'AWSJsonObject',
	#category : 'AWS-SecretsManager',
	#package : 'AWS-SecretsManager'
}

{ #category : 'converting' }
AWSSecretsManagerRequest >> asHttpRequest: endpointUrl [
	"Create a POST request to the AWS CloudWatch Logs service with the receiver as the payload."

	| entity request |

	entity := (ZnStringEntity type: AWSUtils awsJsonMimeType)
		string: self asJsonString;
		yourself.
			
	request := (ZnRequest post: endpointUrl)
		setAccept: ZnMimeType applicationJson;
		entity: entity;
		yourself.
		
	request headers at: AWSHeaders x_amz_target put: 'secretsmanager.', self operationName.

	^ request
]

{ #category : 'accessing' }
AWSSecretsManagerRequest >> operationName [ 

	^self subclassResponsibility 
]

{ #category : 'accessing' }
AWSSecretsManagerRequest >> resultClass [ 

	^self subclassResponsibility 
]
