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
	var canPlay:Bool = true
    var isPoweredUp:Bool = false
    
	// MARK: - Private Objects
	private let screenSize:CGSize = CCDirector.sharedDirector().viewSize()
    private var physicsWorld:CCPhysicsNode = CCPhysicsNode()
    
    private var deadLine:DeadLine = DeadLine()
    private var player:CCSprite = CCSprite(imageNamed: "player-ipadhd.png")
    private var damage:Int = 4
    
    
    private var isTouching:Bool = false
    private var delay:CCTime = 3
    private var isPaused:Bool = false
    private var hasPowerUp = false
    
    private var lblScore2:CCLabelTTF = CCLabelTTF(string: "0", fontName: "Times New Roman", fontSize: 25.0)
    private var score:Int = 0
    private var levelTarget:Int = 50
    
    private let takeLabel:CCLabelTTF = CCLabelTTF(string: "Take the PowerUp", fontName: "Times New Roman", fontSize: 36.0)
    private let tookLabel:CCLabelTTF = CCLabelTTF(string: "Try to keep moving...", fontName: "Times New Roman", fontSize: 36.0)
    
    private let resumeButton:CCButton = CCButton(title: "", spriteFrame:CCSprite.spriteWithImageNamed("return.png").spriteFrame)
	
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
        
        DelayHelper.sharedInstance.callFunc("createPirates", onTarget: self, withDelay: 3.0)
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
        self.physicsWorld.addChild(bg1, z:ObjectsLayers.Background.rawValue)
        
        self.createLabels()
        
        //LAP - Put the dead line
        self.deadLine.anchorPoint = CGPointMake(0.5, 0.5)
        self.deadLine.position = CGPointMake(10, 10)
        self.deadLine.gameSceneRef = self //LAP - Envia referencia para chamar o game over
        self.physicsWorld.addChild(self.deadLine, z:ObjectsLayers.Player.rawValue)
        
        //LAP - Configura o herei na tela
        self.player.anchorPoint = CGPointMake(0.5, 0.5)
        self.player.position = CGPointMake(80, self.screenSize.height/2)
        self.physicsWorld.addChild(self.player, z:ObjectsLayers.Player.rawValue)
    }
    
    func createLabels(){
        
        let lblScore1:CCLabelTTF = CCLabelTTF(string: "Score: ", fontName: "Times New Roman", fontSize: 28.0)
        lblScore1.color = CCColor.brownColor()
        lblScore1.position = CGPointMake(self.screenSize.width/2, self.screenSize.height - 10)
        lblScore1.anchorPoint = CGPointMake(1.0, 1.0)
        self.addChild(lblScore1)
        
        self.lblScore2.color = CCColor.brownColor()
        self.lblScore2.position = CGPointMake(lblScore1.position.x + 50, lblScore1.position.y)
        self.lblScore2.anchorPoint = CGPointMake(1.0, 1.0)
        self.addChild(self.lblScore2)
        
        // Back button
        let backButton:CCButton = CCButton(title:"", spriteFrame:CCSprite.spriteWithImageNamed("exit.png").spriteFrame)
        backButton.position = CGPointMake(self.screenSize.width - 60, self.screenSize.height - 10)
        backButton.anchorPoint = CGPointMake(1.0, 1.0)
        backButton.zoomWhenHighlighted = false
        backButton.scale = 0.5
        backButton.color = CCColor.brownColor()
        backButton.block = {_ in StateMachine.sharedInstance.changeScene(StateMachineScenes.HomeScene, isFade:true)}
        self.addChild(backButton)
        
        // Pause button
        let pauseButton:CCButton = CCButton(title:"", spriteFrame:CCSprite.spriteWithImageNamed("pause.png").spriteFrame)
        pauseButton.position = CGPointMake(backButton.position.x - 70 , backButton.position.y)
        pauseButton.anchorPoint = CGPointMake(1.0, 1.0)
        pauseButton.zoomWhenHighlighted = false
        pauseButton.scale = 0.5
        pauseButton.color = CCColor.brownColor()
        pauseButton.block = {_ in self.gamePause()}
        self.addChild(pauseButton)
    }
    
    func playerDoShot(shotTarget:CGPoint) {
        let shot:PlayerShot = PlayerShot(imageNamed:"tiro-ipadhd.png")
        shot.anchorPoint = CGPointMake(0.5, 0.5)
        //shot.position = self.player.position
        shot.position = CGPointMake(self.player.position.x + 50, self.player.position.y + 10)
        
        let rotate:CCAction = CCActionRepeatForever.actionWithAction(
            CCActionRotateBy.actionWithDuration(0.2, angle: 180) as! CCActionInterval) as! CCAction
        shot.runAction(rotate)
        
        shot.runAction(CCActionSequence.actionOne(
            CCActionMoveTo.actionWithDuration(1.0, position:shotTarget) as! CCActionFiniteTime,
            two: CCActionCallBlock.actionWithBlock({
                    _ in shot.removeFromParentAndCleanup(true)
                }) as! CCActionFiniteTime) as! CCAction)
        
        self.physicsWorld.addChild(shot, z:ObjectsLayers.Shot.rawValue)
        
        // Solta o som do disparo
        SoundPlayHelper.sharedInstance.playSoundWithControl(GameMusicAndSoundFx.SoundFXBTap)
    }
    
    func createPirates(){
        if (!self.canPlay){
            return
        }
        
        //LAP - 70% - Pirata Perneta; 30% - Pirata Peixe
        var pirata:CCSprite = ((arc4random_uniform(10) < 7) ? PirataPerneta() : PirataPeixe())
        
        //LAP - Sorteia a posicao Y inicial
        let minScreenY:CGFloat = 147
        let maxScreenY:UInt32 = UInt32(568 - 147)
        var yPosition:CGFloat = minScreenY + CGFloat(arc4random_uniform(maxScreenY))
        
        //LAP - Configura a posicao inicial
        pirata.anchorPoint = CGPointMake(0.5, 0.5)
        pirata.position = CGPointMake(self.screenSize.width, yPosition)
        self.physicsWorld.addChild(pirata, z:ObjectsLayers.Player.rawValue)
        
        let pirateSpeed:CCTime = CCTime((pirata.isKindOfClass(PirataPerneta) ? PirataPerneta().speed : PirataPeixe().speed))
        
        pirata.runAction(
            CCActionSequence.actionOne(
                CCActionMoveTo.actionWithDuration(pirateSpeed,
                    position:CGPointMake(0, yPosition)) as! CCActionFiniteTime,
            two: CCActionCallBlock.actionWithBlock({ _ in
                pirata.removeFromParentAndCleanup(true)
        }) as! CCActionFiniteTime) as! CCAction)
        
        DelayHelper.sharedInstance.callFunc("createPirates", onTarget: self, withDelay: self.delay)
    }
    
    func createParticleAtPosition(aPosition:CGPoint) {
        // Config File
        var particleFile:CCParticleSystem = CCParticleSystem(file: "fire-ipadhd.plist")
        particleFile.position = aPosition
        particleFile.autoRemoveOnFinish = true
        self.addChild(particleFile, z:ObjectsLayers.Player.rawValue)
        
        self.tryPowerUp(aPosition)
    }
    
    func tryPowerUp(aPosition:CGPoint){
        if (!(self.hasPowerUp) && (arc4random_uniform(10) == 1)){
            var powerUp:PowerUp = PowerUp(event: "finishPowerUp", target: self)
            powerUp.anchorPoint = CGPointMake(0.5, 0.5)
            powerUp.position = aPosition
            powerUp.scale = 1.5
            self.physicsWorld.addChild(powerUp, z:ObjectsLayers.Player.rawValue)
            self.hasPowerUp = true
            
            self.takeLabel.color = CCColor.brownColor()
            self.takeLabel.position = CGPointMake(self.screenSize.width/2, self.screenSize.height - 150)
            self.takeLabel.anchorPoint = CGPointMake(0.5, 0.5)
            self.addChild(self.takeLabel)
        }
    }
    
    func tookPowerUp(){
        self.isPoweredUp = true
        self.player.color = CCColor.redColor()
        
        self.takeLabel.removeFromParentAndCleanup(true)
        
        self.tookLabel.color = CCColor.brownColor()
        self.tookLabel.position = CGPointMake(self.screenSize.width/2, self.screenSize.height - 150)
        self.tookLabel.anchorPoint = CGPointMake(0.5, 0.5)
        self.addChild(self.tookLabel)
    }
    
    func finishPowerUp(){
        self.isPoweredUp = false
        self.hasPowerUp = false
        self.player.color = CCColor.whiteColor()
        
        self.tookLabel.removeFromParentAndCleanup(true)
    }
    
    func updateScoreAndDelay(hp:Int){
        self.score += hp
        self.lblScore2.string = "\(Int(self.score))"
        
        let resto = self.score - self.levelTarget
        
        if (resto >= 0){
            self.levelTarget += 50
            
            if (self.delay > 1){
                self.delay -= 1
            } else if (self.delay == 1){
                self.delay = 4
                
                //LAP - Inicia mais uma thread
                self.createPirates()
            }
            
        }
    }
    
    func doGameOver(){
        self.canPlay = false
        
        // Cancela todas as acoes na cena
        self.stopAllActions()
        
        // Registra o novo best score caso haja
        let oldScore:Int = NSUserDefaults.standardUserDefaults().integerForKey("KeyBestScore")
        if (self.score > oldScore) {
            NSUserDefaults.standardUserDefaults().setInteger(self.score, forKey: "KeyBestScore")
        }
        
        let gameOver:CCSprite = CCSprite(imageNamed: "textGameOver.png")
        gameOver.position = CGPointMake(self.screenSize.width/2, self.screenSize.height/2)
        gameOver.anchorPoint = CGPointMake(0.5, 0.5)
        gameOver.scale = 1
        self.addChild(gameOver)
        
        let replayButton:CCButton = CCButton(title: "[ Try Again ]", fontName: "Times New Roman-Bold", fontSize: 48.0)
        replayButton.position = CGPointMake(self.screenSize.width/2, gameOver.position.y - 100)
        replayButton.anchorPoint = CGPointMake(0.5, 0.5)
        replayButton.zoomWhenHighlighted = false
        replayButton.color = CCColor.brownColor()
        replayButton.block = {_ in
            StateMachine.sharedInstance.changeScene(StateMachineScenes.GameScene, isFade:true)}
        self.addChild(replayButton)
        
    }
    
    func gamePause(){
        if(self.isPaused || !self.canPlay){
            return
        }
        
        self.isPaused = true
        self.canPlay = false
        
        SoundPlayHelper.sharedInstance.setMusicPauseVolume()
        
        self.resumeButton.position = CGPointMake(self.screenSize.width/2, self.screenSize.height/1.7)
        self.resumeButton.anchorPoint = CGPointMake(0.5, 0.5)
        self.resumeButton.zoomWhenHighlighted = false
        self.resumeButton.scale = 2
        self.resumeButton.color = CCColor.brownColor()
        self.resumeButton.block = {_ in
            self.gameResume()
        }
        
        self.physicsWorld.addChild(resumeButton, z:10)
        
        CCDirector.sharedDirector().pause()

    }
    
    func gameResume(){
        self.canPlay = true
        self.isPaused = false
        
        self.resumeButton.removeFromParentAndCleanup(true)
        
        SoundPlayHelper.sharedInstance.setMusicDefaultVolume()
        
        CCDirector.sharedDirector().resume()
    }

	// MARK: - Public Methods
	
	// MARK: - Delegates/Datasources
    // ======= Validacao para colisoes entre o pirata perneta e os machados de agnar
    func ccPhysicsCollisionBegin(pair: CCPhysicsCollisionPair!, PirataPerneta aPirate:PirataPerneta!, PlayerShot aPlayerShot:PlayerShot!) -> Bool {

        if (aPirate?.life != nil){
            aPirate?.life -= self.damage
            
            if (aPirate?.life == nil || aPirate?.life <= 0) {
                self.updateScoreAndDelay(aPirate.hp)
                SoundPlayHelper.sharedInstance.playSoundWithControl(GameMusicAndSoundFx.SoundFXPuf)
                self.createParticleAtPosition(aPirate.position)
                aPirate.removeFromParentAndCleanup(true)
            }
            
            // Remove o disparo
            if (aPlayerShot?.damage != nil){
                aPlayerShot?.removeFromParentAndCleanup(true)
            }
        }
        return true
    }
  
    // ======= Validacao para colisoes entre o pirata peixe e os machados de agnar
    func ccPhysicsCollisionBegin(pair: CCPhysicsCollisionPair!, PirataPeixe aPirate:PirataPeixe!, PlayerShot aPlayerShot:PlayerShot!) -> Bool {

        if (aPirate?.life != nil){
            aPirate?.life -= self.damage
            
            if (aPirate?.life == nil || aPirate?.life <= 0) {
                self.updateScoreAndDelay(aPirate.hp)
                SoundPlayHelper.sharedInstance.playSoundWithControl(GameMusicAndSoundFx.SoundFXPuf)
                self.createParticleAtPosition(aPirate.position)
                aPirate.removeFromParentAndCleanup(true)
            }
            
            // Remove o disparo
            if (aPlayerShot?.damage != nil){
                aPlayerShot?.removeFromParentAndCleanup(true)
            }
        }
        return true
    }
    
    // ======= Validacao para colisoes entre o pirata perneta e os machados de agnar
    func ccPhysicsCollisionBegin(pair: CCPhysicsCollisionPair, DeadLine aDeadLine:DeadLine, PirataPeixe aPirata:PirataPeixe) -> Bool {
        if(self.canPlay){
            aDeadLine.newStrike()
        }
        return true
    }
    
    func ccPhysicsCollisionBegin(pair: CCPhysicsCollisionPair, DeadLine aDeadLine:DeadLine, PirataPerneta aPirata:PirataPerneta) -> Bool {
        if(self.canPlay){
            aDeadLine.newStrike()
        }
        return true
    }
    
    override func touchBegan(touch: UITouch!, withEvent event: UIEvent!) {
        if (self.canPlay) {
            self.isTouching = true
            let locationInView:CGPoint = CCDirector.sharedDirector().convertTouchToGL(touch)
            self.playerDoShot(locationInView)
        }
    }
    
    override func touchMoved(touch: UITouch!, withEvent event: UIEvent!) {
        if (self.canPlay && self.isTouching && self.isPoweredUp) {
            let locationInView:CGPoint = CCDirector.sharedDirector().convertTouchToGL(touch)
            self.playerDoShot(locationInView)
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
