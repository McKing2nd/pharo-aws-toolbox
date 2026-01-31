Class {
	#name : 'AWSPutLogEventsResult',
	#superclass : 'AWSLogsResult',
	#instVars : [
		'nextSequenceToken',
		'rejectedLogEventsInfo'
	],
	#category : 'AWS-CloudWatch-Logs-Results',
	#package : 'AWS-CloudWatch-Logs',
	#tag : 'Results'
}

{ #category : 'accessing' }
AWSPutLogEventsResult >> nextSequenceToken [
	^ nextSequenceToken
]

{ #category : 'accessing' }
AWSPutLogEventsResult >> rejectedLogEventsInfo [
	^ rejectedLogEventsInfo
]
