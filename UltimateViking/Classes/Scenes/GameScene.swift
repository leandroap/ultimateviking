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
    private var physicsWorld:CCPhysicsNode = CCPhysicsNode()
    private var deadLine:DeadLine = DeadLine()
    private var player:CCSprite = CCSprite(imageNamed: "player-ipadhd.png")
    private var pirataPerneta:CCSprite = PirataPerneta()
    private var pirataPeixe:CCSprite = PirataPeixe()
    private var canPlay:Bool = true
    private var isTouching:Bool = false
	
	// MARK: - Life Cycle
	override init() {
		super.init()
        
        // Libera o uso de toque na tela
        self.userInteractionEnabled = true
        
        self.setUpWorldAndScene()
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
    func setUpWorldAndScene(){
        
        // Define o mundo
        self.physicsWorld.collisionDelegate = self
        self.physicsWorld.gravity = CGPointZero
        self.addChild(self.physicsWorld, z:0)
        
        let bg1:CCSprite = CCSprite(imageNamed: "bgCenario-ipadhd.png")
        bg1.position = CGPointMake(0, 0)
        bg1.anchorPoint = CGPointMake(0, 0)
        //bg1.scale = 0.5
        self.physicsWorld.addChild(bg1, z:ObjectsLayers.Background.rawValue)
        
        self.createLabels()
        
        //LAP - Put the dead line
        self.deadLine.anchorPoint = CGPointMake(0.5, 0.5)
        self.deadLine.position = CGPointMake(10, 10)
        //self.deadLine.scale = 1.0
        self.physicsWorld.addChild(self.deadLine, z:ObjectsLayers.Player.rawValue)
        
        self.player.anchorPoint = CGPointMake(0.5, 0.5)
        self.player.position = CGPointMake(80, self.screenSize.height/2)
        //self.player.scale = 2.5
        self.physicsWorld.addChild(self.player, z:ObjectsLayers.Player.rawValue)
        
        self.pirataPerneta.anchorPoint = CGPointMake(0.5, 0.5)
        self.pirataPerneta.position = CGPointMake(self.screenSize.width/2 , self.screenSize.height/2)
        self.physicsWorld.addChild(self.pirataPerneta, z:ObjectsLayers.Player.rawValue)
        
        self.pirataPeixe.anchorPoint = CGPointMake(0.5, 0.5)
        self.pirataPeixe.position = CGPointMake(self.screenSize.width/2 + 100, self.screenSize.height/2 + 100)
        self.physicsWorld.addChild(self.pirataPeixe, z:ObjectsLayers.Player.rawValue)
    }
    
    func createLabels(){
        
        let score1:CCLabelTTF = CCLabelTTF(string: "Score: ", fontName: "Verdana", fontSize: 25.0)
        score1.color = CCColor.brownColor()
        score1.position = CGPointMake(self.screenSize.width/2, self.screenSize.height - 10)
        score1.anchorPoint = CGPointMake(1.0, 1.0)
        self.addChild(score1)
        
        let score2:CCLabelTTF = CCLabelTTF(string: "0", fontName: "Verdana", fontSize: 25.0)
        score2.color = CCColor.brownColor()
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
    
    func playerDoShot(shotTarget:CGPoint) {
        let shot:PlayerShot = PlayerShot(imageNamed:"tiro-ipadhd.png")
        shot.anchorPoint = CGPointMake(0.5, 0.5)
        shot.position = self.player.position
        
//        shot.runAction(
//            CCActionSequence.actionOne(
//                CCActionMoveBy.actionWithDuration(0.8, position: shotTarget)
//                    as! CCActionFiniteTime, two: CCActionCallBlock.actionWithBlock({ () -> Void in
//            shot.removeFromParentAndCleanup(true)
//        }) as! CCActionFiniteTime) as! CCAction)
        
        
        //let action = CCActionMoveTo(duration: 0.5, position: shotTarget)
        let actionRotate = CCActionRotateTo(duration: 0.2)
        shot.runAction(actionRotate)
        
        shot.runAction(CCActionSequence.actionOne(
            CCActionMoveTo.actionWithDuration(1.0, position:shotTarget) as! CCActionFiniteTime,
            two: CCActionCallBlock.actionWithBlock({
                    _ in shot.removeFromParentAndCleanup(true)
                }) as! CCActionFiniteTime) as! CCAction)
        
        self.physicsWorld.addChild(shot, z:ObjectsLayers.Shot.rawValue)
        
        // Solta o som do disparo
        SoundPlayHelper.sharedInstance.playSoundWithControl(GameMusicAndSoundFx.SoundFXBTap)
    }

	// MARK: - Public Methods
	
	// MARK: - Delegates/Datasources
    override func touchBegan(touch: UITouch!, withEvent event: UIEvent!) {
        if (self.canPlay) {
            self.isTouching = true
            let locationInView:CGPoint = CCDirector.sharedDirector().convertTouchToGL(touch)
            self.playerDoShot(locationInView)
        }
    }
    
    override func touchMoved(touch: UITouch!, withEvent event: UIEvent!) {
        if (self.canPlay && self.isTouching) {
            let locationInView:CGPoint = CCDirector.sharedDirector().convertTouchToGL(touch)
            //self.heroShip.position = locationInView
        }
    }
    
    override func touchEnded(touch: UITouch!, withEvent event: UIEvent!) {
        self.isTouching = false
    }
    
    override func touchCancelled(touch: UITouch!, withEvent event: UIEvent!) {
        self.isTouching = false
    }

	
	// MARK: - Death Cycle
	override func onExit() {
		// Chamado quando sai do director
		super.onExit()
	}
}
