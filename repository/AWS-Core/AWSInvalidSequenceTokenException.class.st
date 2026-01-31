Class {
	#name : 'AWSInvalidSequenceTokenException',
	#superclass : 'AWSError',
	#category : 'AWS-Core-Exceptions',
	#package : 'AWS-Core',
	#tag : 'Exceptions'
}

{ #category : 'acccessing' }
AWSInvalidSequenceTokenException >> expectedSequenceToken [

	^ self data at: 'expectedSequenceToken' ifAbsent: [ nil ]
]
