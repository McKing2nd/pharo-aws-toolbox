Class {
	#name : 'AWSSecretsManagerTests',
	#superclass : 'AWSIntegrationTest',
	#category : 'AWS-SecretsManager-Tests',
	#package : 'AWS-SecretsManager-Tests'
}

{ #category : 'as yet unclassified' }
AWSSecretsManagerTests >> secretsManager [

 ^AWSSecretsManager newWithCredentials: self credentials region: self regionName
]

{ #category : 'tests' }
AWSSecretsManagerTests >> testListSecrets [

	| result |
	
	result := self secretsManager listSecrets.
	self assert: result class name equals: #AWSS3ListAllMyBucketsResult. 
]
