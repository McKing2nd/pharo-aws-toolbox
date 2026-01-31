Class {
	#name : 'AWSGenericResult',
	#superclass : 'AWSJsonObject',
	#instVars : [
		'headers',
		'contents'
	],
	#category : 'AWS-Core',
	#package : 'AWS-Core'
}

{ #category : 'instance creation' }
AWSGenericResult class >> fromHttpResponse: httpResponse [

	self assert: httpResponse isSuccess.

	^ (self fromJsonString: httpResponse contents)
			setHeaders: httpResponse headers;
			yourself
]

{ #category : 'instance creation' }
AWSGenericResult class >> fromJsonStream: aStream [

	^ self new
			setContents: (NeoJSONReader on: aStream) next;
			yourself
]

{ #category : 'instance creation' }
AWSGenericResult class >> fromJsonString: aString [

	^ aString isNil
			ifTrue: [ self new ]
			ifFalse: [ self fromJsonStream: aString readStream ]
]

{ #category : 'initialization' }
AWSGenericResult >> setContents: aDictionary [

	contents := aDictionary
]

{ #category : 'initialization' }
AWSGenericResult >> setHeaders: responseHeaders [

	headers := responseHeaders

]
