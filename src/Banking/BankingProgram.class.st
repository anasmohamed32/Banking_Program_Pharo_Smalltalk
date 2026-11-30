Class {
	#name : 'BankingProgram',
	#superclass : 'Object',
	#instVars : [
		'balance',
		'isRunning'
	],
	#category : 'Banking',
	#package : 'Banking'
}

{ #category : 'running' }
BankingProgram class >> run [
	^ self new run
]

{ #category : 'as yet unclassified' }
BankingProgram >> deposit [
	| amount |
	amount := self readNumber: 'Enter the amount you want to deposit'.
	(amount isNil or: [ amount < 0 ]) ifTrue: [
		UIManager default alert: 'Invalid amount'.
		^ 0 ].
	^ amount
]

{ #category : 'as yet unclassified' }
BankingProgram >> handleChoice: aChoice [
	aChoice = 1 ifTrue: [ ^ self showBalance ].
	aChoice = 2 ifTrue: [ ^ balance := balance + self deposit ].
	aChoice = 3 ifTrue: [ ^ balance := balance - self withdraw ].
	aChoice = 4 ifTrue: [ ^ isRunning := false ].
	UIManager default alert: 'Invalid choice'
]

{ #category : 'initialization' }
BankingProgram >> initialize [
	super initialize.
	balance := 0.0.
	isRunning := true
]

{ #category : 'as yet unclassified' }
BankingProgram >> menuText [
	^ '*******************
Welcome to Banking Program
*******************
1. Show balance
2. Deposit
3. Withdraw
4. Exit
*******************
Enter your choice (1-4)'
]

{ #category : 'as yet unclassified' }
BankingProgram >> readNumber: aPrompt [
	| input |
	input := UIManager default request: aPrompt.
	input ifNil: [ ^ nil ].
	^ input asNumber
]

{ #category : 'running' }
BankingProgram >> run [
	| choice |
	[ isRunning ] whileTrue: [
		choice := self readNumber: self menuText.
		choice isNil
			ifTrue: [ isRunning := false ]
			ifFalse: [ self handleChoice: choice ] ].
	UIManager default inform: 'Thank you for using Banking Program'
]

{ #category : 'as yet unclassified' }
BankingProgram >> showBalance [
	UIManager default inform: '$', (balance printShowingDecimalPlaces: 2)
]

{ #category : 'as yet unclassified' }
BankingProgram >> withdraw [
	| amount |
	amount := self readNumber: 'Enter the amount you want to withdraw'.
	(amount isNil or: [ amount < 0 ]) ifTrue: [
		UIManager default alert: 'Invalid amount'.
		^ 0 ].
	amount > balance ifTrue: [
		UIManager default alert: 'Insufficient Funds'.
		^ 0 ].
	^ amount
]
