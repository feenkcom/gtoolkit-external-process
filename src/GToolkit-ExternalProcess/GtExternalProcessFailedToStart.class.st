Class {
	#name : #GtExternalProcessFailedToStart,
	#superclass : #Error,
	#instVars : [
		'child',
		'builder'
	],
	#category : #'GToolkit-ExternalProcess'
}

{ #category : #accessing }
GtExternalProcessFailedToStart >> builder [
	^ builder
]

{ #category : #accessing }
GtExternalProcessFailedToStart >> builder: anObject [
	builder := anObject
]

{ #category : #accessing }
GtExternalProcessFailedToStart >> child [
	^ child
]

{ #category : #accessing }
GtExternalProcessFailedToStart >> child: anObject [
	child := anObject
]

{ #category : #accessing }
GtExternalProcessFailedToStart >> description [

	^ String streamContents: [ :stream |
			stream << 'Failed to start external process'.
			builder ifNotNil:
				[ stream 
					<< ': ';
					<< builder commandLine ] ]
]

{ #category : #'as yet unclassified' }
GtExternalProcessFailedToStart >> messageText [
	"Return an exception's message text."

	^ messageText ifNil: [ self description ]
]
