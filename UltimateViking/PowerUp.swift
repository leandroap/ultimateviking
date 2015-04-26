//
//  PowerUp.swift
//  UltimateViking
//
//  Created by Leandro Pereira on 25/04/15.
//  Copyright (c) 2015 Flameworks. All rights reserved.
//

// MARK: - Class Definition
internal class PowerUp : CCNode {
    // MARK: - Public Objects
    internal var eventSelector:Selector?
    internal var targetID:AnyObject?
    
    // MARK: - Private Objects
    private var isAvailable:Bool = true
    private var spritePowerUp:CCSprite = CCSprite(imageNamed: "powerUP-ipadhd.png")
    
    // MARK: - Life Cycle
    override init() {
        super.init()
        
        self.userInteractionEnabled = true
        
        self.spritePowerUp.anchorPoint = CGPointMake(0.0, 0.0);
        self.spritePowerUp.position = CGPointMake(0.0, 0.0);
        self.addChild(self.spritePowerUp, z:ObjectsLayers.Player.rawValue)
        
        // Determina sua area para touch (contentSize) - baseado no anchorpoint 0,0
        self.contentSize = self.spritePowerUp.boundingBox().size // Tamanho em ptos do objeto
    }
    
    convenience init(event:Selector, target:AnyObject) {
        self.init()
        
        self.eventSelector = event
        self.targetID = target
    }
    
    override func onEnter() {
        // Chamado apos o init quando entra no director
        super.onEnter()
    }
    
    // MARK: - Private Methods
    
    // MARK: - Public Methods
    
    // MARK: - Touchs Delegates
    override func touchBegan(touch: UITouch!, withEvent event: UIEvent!) {
        // Caso a cena principal esteja em gameplayer e nao seja possivel jogar impede o tap
        if (!(self.targetID as! GameScene).canPlay && !self.isAvailable) {
            return
        }
        
        self.isAvailable = false
        self.removeFromParent()
        (self.targetID as! GameScene).isPoweredUp = true
        
        // Termina o PowerUp depois de 10 segundos
        DelayHelper.sharedInstance.callFunc(self.eventSelector!, onTarget: self.targetID!, withDelay: 10.0)
    }
    
    // MARK: - Death Cycle
    deinit {
        // Chamado no momento de desalocacao
    }
}

