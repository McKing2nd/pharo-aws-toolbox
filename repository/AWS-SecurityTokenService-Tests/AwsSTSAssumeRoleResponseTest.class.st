Class {
	#name : #AWSSTSAssumeRoleResponseTest,
	#superclass : #TestCase,
	#category : #'AWS-SecurityTokenService-Tests'
}

{ #category : #tests }
AWSSTSAssumeRoleResponseTest >> testFromXmlString [
	|response |
	
	response := AWSSTSAssumeRoleResponse fromXmlString: self xmlResponseString.
	self assert: response result credentials sessionToken equals: 'AQoDYXdzEE0a8ANXXXXXXXXNO1ewxE5TijQyp+IEXAMPLE'
]
