//
//  GameScene.swift
//  CocosSwift
//
//  Created by Thales Toniolo on 10/09/14.
//  Copyright (c) 2014 Flameworks. All rights reserved.
//
import Foundation

// MARK: - Class Definition
class GameScene: CCScene {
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
        
        self.createLabels()


	}

	override func onEnter() {
		// Chamado apos o init quando entra no director
		super.onEnter()
	}

	// Tick baseado no FPS
	override func update(delta: CCTime) {
		//...
	}

	// MARK: - Private Methods
    func createLabels(){
        
        let score1:CCLabelTTF = CCLabelTTF(string: "Best Score: ", fontName: "Verdana", fontSize: 20.0)
        score1.color = CCColor.blackColor()
        score1.position = CGPointMake(self.screenSize.width/2, self.screenSize.height - 10)
        score1.anchorPoint = CGPointMake(1.0, 1.0)
        self.addChild(score1)
        
        let score2:CCLabelTTF = CCLabelTTF(string: "0", fontName: "Verdana", fontSize: 20.0)
        score2.color = CCColor.blackColor()
        score2.position = CGPointMake(score1.position.x + 50, score1.position.y)
        score2.anchorPoint = CGPointMake(1.0, 1.0)
        self.addChild(score2)
        
        // Back button
        let backButton:CCButton = CCButton(title: "[ Quit ]", fontName: "Verdana-Bold", fontSize: 28.0)
        backButton.position = CGPointMake(self.screenSize.width - 10, self.screenSize.height)
        backButton.anchorPoint = CGPointMake(1.0, 1.0)
        backButton.zoomWhenHighlighted = false
        backButton.block = {_ in StateMachine.sharedInstance.changeScene(StateMachineScenes.HomeScene, isFade:true)}
        self.addChild(backButton)
        
        // Pause button
        let pauseButton:CCButton = CCButton(title: "[ Pause ]", fontName: "Verdana-Bold", fontSize: 28.0)
        pauseButton.position = CGPointMake(backButton.position.x - 125 , backButton.position.y)
        pauseButton.anchorPoint = CGPointMake(1.0, 1.0)
        pauseButton.zoomWhenHighlighted = false
        pauseButton.block = {_ in StateMachine.sharedInstance.changeScene(StateMachineScenes.HomeScene, isFade:true)}
        self.addChild(pauseButton)
    }

	// MARK: - Public Methods
	
	// MARK: - Delegates/Datasources
	
	// MARK: - Death Cycle
	override func onExit() {
		// Chamado quando sai do director
		super.onExit()
	}
}
