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

        //Backgroud
        let bg1:CCSprite = CCSprite(imageNamed: "bgCenario-ipadhd.png")
        bg1.position = CGPointMake(0, 0)
        bg1.anchorPoint = CGPointMake(0, 0)
        self.addChild(bg1)
        
        //Game Title
        var logoX:CGFloat = 250
        var logoY:CGFloat = self.screenSize.height - 95
        var letras = ["T","H","E","_","U","L","T","I","M","A","T","E"]
        let achorpoint = CGPointMake(0.5, 0.5)
        
        SceneObjectsHelper.sharedInstance.writeImgLetter(logoX, y: logoY, anchorpoint: anchorPoint, letras: letras, origin: self)
        
        logoX += 125
        logoY = logoY - 100
        letras = ["V","I","K","I","N","G","S"]
        
        SceneObjectsHelper.sharedInstance.writeImgLetter(logoX, y: logoY, anchorpoint: anchorPoint, letras: letras, origin: self)
        
		/*let title1:CCLabelTTF = CCLabelTTF(string: "The Ultimate", fontName: "Times New Roman", fontSize: 100.0)
		title1.color = CCColor.redColor()
		title1.position = CGPointMake(self.screenSize.width/2, self.screenSize.height - 70)
		title1.anchorPoint = CGPointMake(0.5, 0.5)
		self.addChild(title1)
        
        let title2:CCLabelTTF = CCLabelTTF(string: "Viking", fontName: "Times New Roman", fontSize: 100.0)
        title2.color = CCColor.redColor()
        title2.position = CGPointMake(self.screenSize.width/2, title1.position.y - 100)
        title2.anchorPoint = CGPointMake(0.5, 0.5)
        self.addChild(title2)*/

		// Start Button
        let startButton:CCButton = CCButton(title:"", spriteFrame:CCSprite.spriteWithImageNamed("textGetReady.png").spriteFrame)
        startButton.block = {_ in StateMachine.sharedInstance.changeScene(StateMachineScenes.GameScene, isFade:true)}
        startButton.position = CGPointMake(self.screenSize.width/2.0, self.screenSize.height/2.0)//title2.position.y - 160)
        startButton.anchorPoint = CGPointMake(0.5, 0.5)
        startButton.scale = 0.7
        self.addChild(startButton)
        
        let bg2:CCSprite = CCSprite(imageNamed: "player-ipadhd.png")
        bg2.position = CGPointMake(150, self.screenSize.height/2.0 - 50)
        bg2.anchorPoint = CGPointMake(0.5, 0.5)
        bg2.scale = 2.5
        self.addChild(bg2)
        
        let score1:CCLabelTTF = CCLabelTTF(string: "Best Score: ", fontName: "Times New Roman", fontSize: 50.0)
        score1.color = CCColor.cyanColor()
        score1.position = CGPointMake(self.screenSize.width/2 - 35, 50)
        score1.anchorPoint = CGPointMake(0.5, 0.5)
        self.addChild(score1)
        
        let score2:CCLabelTTF = CCLabelTTF(string: "0", fontName: "Times New Roman", fontSize: 50.0)
        score2.color = CCColor.cyanColor()
        score2.position = CGPointMake(score1.position.x + score1.dimensions.width + 130, score1.position.y)
        score2.anchorPoint = CGPointMake(0.5, 0.5)
        self.addChild(score2)
        
        CCSpriteFrameCache.sharedSpriteFrameCache().addSpriteFramesWithFile("PirataPerneta-ipadhd.plist",
            textureFilename:"PirataPerneta-ipadhd.png")
        let ccFrameName1:CCSpriteFrame = CCSpriteFrame.frameWithImageNamed("Pirata 10006.png") as! CCSpriteFrame
        let pirateOneLegSprite:CCSprite = CCSprite.spriteWithSpriteFrame(ccFrameName1) as! CCSprite
        pirateOneLegSprite.position = CGPointMake(self.screenSize.width - 140, self.screenSize.height - 275)
        pirateOneLegSprite.anchorPoint = CGPointMake(0.5, 0.5)
        pirateOneLegSprite.scale = 2.5
        self.addChild(pirateOneLegSprite)

        CCSpriteFrameCache.sharedSpriteFrameCache().addSpriteFramesWithFile("PirataPeixe-ipadhd.plist",
            textureFilename:"PirataPeixe-ipadhd.png")
        let ccFrameName2:CCSpriteFrame = CCSpriteFrame.frameWithImageNamed("Pirata 20001.png") as! CCSpriteFrame
        let pirateFishSprite:CCSprite = CCSprite.spriteWithSpriteFrame(ccFrameName2) as! CCSprite
        pirateFishSprite.position = CGPointMake(self.screenSize.width - 220, 150)
        pirateFishSprite.anchorPoint = CGPointMake(0.5, 0.5)
        pirateFishSprite.scale = 2.5
        self.addChild(pirateFishSprite)
        
        let infoButton:CCButton = CCButton(title:"", spriteFrame:CCSprite.spriteWithImageNamed("information.png").spriteFrame)
        infoButton.block = {_ in StateMachine.sharedInstance.changeScene(StateMachineScenes.ConfigurationScene, isFade:true)}
        infoButton.position = CGPointMake(self.screenSize.width - 60, 60)
        infoButton.anchorPoint = CGPointMake(0.5, 0.5)
        infoButton.scale = 0.5
        self.addChild(infoButton)
        
	}

	override func onEnter() {
		// Chamado apos o init quando entra no director
		super.onEnter()
	}

	// MARK: - Private Methods
	//func startTap(sender:AnyObject) {
	//	StateMachine.sharedInstance.changeScene(StateMachineScenes.GameScene, isFade:true)
	//}

	// MARK: - Public Methods
    /*
    + (CCColor*) blackColor {return BLACK_COLOR;}
    + (CCColor*) darkGrayColor {return DARK_GRAY_COLOR;}
    + (CCColor*) lightGrayColor {return LIGHT_GRAY_COLOR;}
    + (CCColor*) whiteColor {return WHITE_COLOR;}
    + (CCColor*) grayColor {return GRAY_COLOR;}
    + (CCColor*) redColor {return RED_COLOR;}
    + (CCColor*) greenColor {return GREEN_COLOR;}
    + (CCColor*) blueColor {return BLUE_COLOR;}
    + (CCColor*) cyanColor {return CYAN_COLOR;}
    + (CCColor*) yellowColor {return YELLOW_COLOR;}
    + (CCColor*) magentaColor {return MAGENTA_COLOR;}
    + (CCColor*) orangeColor {return ORANGE_COLOR;}
    + (CCColor*) purpleColor {return PURPLE_COLOR;}
    + (CCColor*) brownColor {return BROWN_COLOR;}
    + (CCColor*) clearColor {return CLEAR_COLOR;}
    */

	// MARK: - Delegates/Datasources

	// MARK: - Death Cycle
	override func onExit() {
		// Chamado quando sai do director
		super.onExit()
	}
}
