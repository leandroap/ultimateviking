//
//  HomeScene.swift
//  CocosSwift
//
//  Created by Thales Toniolo on 10/09/14.
//  Copyright (c) 2014 Flameworks. All rights reserved.
//
import Foundation

// MARK: - Class Definition
class HomeScene : CCScene {
	// MARK: - Public Objects

	// MARK: - Private Objects
	private let screenSize:CGSize = CCDirector.sharedDirector().viewSize()

	// MARK: - Life Cycle
	override init() {
		super.init()

        let bg1:CCSprite = CCSprite(imageNamed: "bgCenario-ipadhd.png")
        bg1.position = CGPointMake(0, 0)
        bg1.anchorPoint = CGPointMake(0, 0)
        //bg1.scale = 0.5
        self.addChild(bg1)
        
		let title1:CCLabelTTF = CCLabelTTF(string: "The Ultimate", fontName: "Verdana", fontSize: 76.0)
		title1.color = CCColor.blackColor()
		title1.position = CGPointMake(self.screenSize.width/2, self.screenSize.height - 115)
		title1.anchorPoint = CGPointMake(0.5, 0.5)
		self.addChild(title1)
        
        let title2:CCLabelTTF = CCLabelTTF(string: "Viking", fontName: "Verdana", fontSize: 76.0)
        title2.color = CCColor.blackColor()
        title2.position = CGPointMake(self.screenSize.width/2, title1.position.y - 80)
        title2.anchorPoint = CGPointMake(0.5, 0.5)
        self.addChild(title2)

		// ToGame Button
		let toGameButton:CCButton = CCButton(title: "[ Start ]", fontName: "Verdana-Bold", fontSize: 38.0)
		toGameButton.position = CGPointMake(self.screenSize.width/2.0, title2.position.y - 200)
		toGameButton.anchorPoint = CGPointMake(0.5, 0.5)
//		toGameButton.setTarget(self, selector:"startTap:")
		toGameButton.block = {_ in StateMachine.sharedInstance.changeScene(StateMachineScenes.GameScene, isFade:true)}
		self.addChild(toGameButton)
	}

	override func onEnter() {
		// Chamado apos o init quando entra no director
		super.onEnter()
	}

	// MARK: - Private Methods
//	func startTap(sender:AnyObject) {
//		StateMachine.sharedInstance.changeScene(StateMachine.StateMachineScenes.GameScene, isFade:true)
//	}

	// MARK: - Public Methods

	// MARK: - Delegates/Datasources

	// MARK: - Death Cycle
	override func onExit() {
		// Chamado quando sai do director
		super.onExit()
	}
}
