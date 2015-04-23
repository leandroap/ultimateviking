//
//  DeadLine.swift
//  UltimateViking
//
//  Created by Leandro Pereira on 21/04/15.
//  Copyright (c) 2015 Flameworks. All rights reserved.
//

import Foundation
//================================ CCSprite Subclass
// MARK: - Class Definition
class DeadLine : CCSprite {
    // MARK: - Public Objects
    var gameSceneRef:GameScene?
    
    // MARK: - Private Objects
    var actualStrikeFrame:Int = 0;
    var deadLine:CCSprite = CCSprite(imageNamed: "energiaVerde-ipadhd.png");
    
    // MARK: - Life Cycle
    override init() {
        super.init()
        
        // Configuracoes default
        self.deadLine.scale = 2.0
        
        self.physicsBody = CCPhysicsBody(rect: CGRectMake(0, 0, self.deadLine.contentSize.width, self.deadLine.contentSize.height), cornerRadius: 0.0)
        self.physicsBody.type = CCPhysicsBodyType.Kinematic
        self.physicsBody.friction = 1.0
        self.physicsBody.elasticity = 0.1
        self.physicsBody.mass = 100.0
        self.physicsBody.density = 100.0
        self.physicsBody.collisionType = "DeadLine"
        self.physicsBody.collisionCategories = ["DeadLine"]
        self.physicsBody.collisionMask = ["PirataPerneta","PirataPeixe"]

        self.addChild(deadLine)
    }
    
    override init(CGImage image: CGImage!, key: String!) {
        super.init(CGImage: image, key: key)
    }
    
    override init(spriteFrame: CCSpriteFrame!) {
        super.init(spriteFrame: spriteFrame)
    }
    
    override init(texture: CCTexture!) {
        super.init(texture: texture)
    }
    
    override init(texture: CCTexture!, rect: CGRect) {
        super.init(texture: texture, rect: rect)
    }
    
    override init(texture: CCTexture!, rect: CGRect, rotated: Bool) {
        super.init(texture: texture, rect: rect, rotated: rotated)
    }
    
    override init(imageNamed imageName: String!) {
        super.init(imageNamed: imageName)
    }
    
    override func onEnter() {
        // Chamado apos o init quando entra no director
        super.onEnter()
    }
    
    // MARK: - Private Methods
    
    // MARK: - Public Methods
    func newStrike(){
        var frame:NSString
        
        self.actualStrikeFrame++
        
        switch(self.actualStrikeFrame) {
            case 0: frame="energiaVerde-ipadhd.png"; break;
            case 1: frame="energiaAmarela-ipadhd.png"; break;
            case 2: frame="energiaVermelha-ipadhd.png"; break;
            case 3:
                frame="energiaVermelha-ipadhd.png";
                self.gameSceneRef!.doGameOver();
                break;
            default:frame="energiaVerde-ipadhd.png"; break;
        }
        
        self.deadLine.spriteFrame = CCSprite(imageNamed: frame as String).spriteFrame;
        self.deadLine.scale = 2.0
    }
    
    // MARK: - Delegates/Datasources
    
    // MARK: - Death Cycle
    deinit {
        // Chamado no momento de desalocacao
    }
}