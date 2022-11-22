Class {
	#name : #AWSSTSProfileCredentialsServiceLoader,
	#superclass : #Object,
	#instVars : [
		'roleInfo'
	],
	#classVars : [
		'Instance'
	],
	#category : #'AWS-SecurityTokenService-IdentityProvider'
}

{ #category : #accessing }
AWSSTSProfileCredentialsServiceLoader class >> instance [
	^Instance ifNil: [ Instance := self new ]
]

{ #category : #api }
AWSSTSProfileCredentialsServiceLoader >> getCredentials [

	| service request response |
	roleInfo ifNil: [ ^ nil ].

	service := AWSSTService newForCredentials.

	request := AWSSTSAssumeRoleRequest new
		           roleSessionName: roleInfo roleSessionName;
		           roleArn: roleInfo roleArn;
		           webIdentityToken: roleInfo webIdentityToken;
		           yourself.
	
	response := service assumeRole: request.
	
	^ AWSCredentials fromXmlString: response.
	
	
	
	
]

{ #category : #accessing }
AWSSTSProfileCredentialsServiceLoader >> roleInfo: aRoleInfo [
	roleInfo := aRoleInfo
	
]
