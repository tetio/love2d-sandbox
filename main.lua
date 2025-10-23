
function love.load()
  math.randomseed(os.time())

  anim8 = require 'lib/anim8'
  sti = require 'lib/sti'
  cam = require 'lib/camera'

  dungeon = require 'dungeon'
  camera = cam()
  love.graphics.setDefaultFilter('nearest', 'nearest')
  STEPS = 64
  gameMap = sti('assets/maps/testmap.lua')
  MovingDirection = ""
  MovementRemaining = 0
  player = {}
  player.x = 12
  player.y = 36
  player.speed = 300
  player.sprite = love.graphics.newImage('assets/parrot.png')
  player.spriteSheet = love.graphics.newImage('assets/player-mini-sheet.png')
  player.grid = anim8.newGrid(12, 18, player.spriteSheet:getWidth(), player.spriteSheet:getHeight())
  player.animations = {}
  player.animations.down = anim8.newAnimation(player.grid('1-2', 1), 0.1)
  player.animations.left = anim8.newAnimation(player.grid('1-2', 2), 0.1)
  player.animations.right = anim8.newAnimation(player.grid('1-2', 3), 0.1)
  player.animations.up = anim8.newAnimation(player.grid('1-2', 4), 0.1)
  dungeon.init()
  print(dungeon.get(10, 10))
  player.anim = player.animations.left
end

function love.update(dt)
  local increment = player.speed * dt
  if MovementRemaining > 0 then
    increment = player.speed * dt
    if MovingDirection == "right" then
      player.x = player.x + increment
    end
    if MovingDirection == "left" then
      player.x = player.x - increment
    end
    if MovingDirection == "up" then
      player.y = player.y - increment
    end
    if MovingDirection == "down" then
      player.y = player.y + increment
    end
    MovementRemaining = MovementRemaining - increment
    if MovementRemaining == 0 then
      MovingDirection = ""
    end
  else
    if love.keyboard.isDown("right") then
      player.anim = player.animations.right
      MovingDirection = "right"
      MovementRemaining = STEPS
    end
    if love.keyboard.isDown("left") then
      player.anim = player.animations.left
      MovingDirection = "left"
      MovementRemaining = STEPS
    end
    if love.keyboard.isDown("down") then
      player.anim = player.animations.down
      MovingDirection = "down"
      MovementRemaining = STEPS
    end
    if love.keyboard.isDown("up") then
      player.anim = player.animations.up
      MovingDirection = "up"
      MovementRemaining = STEPS
    end
  end
  --if not isMoving then
  if MovementRemaining <= 0 then
    player.anim:gotoFrame(2)
  end
  player.anim:update(dt)

  -- camera
  camera:lookAt(player.x, player.y)
  local screenWidth = love.graphics.getWidth()
  local screenHeight = love.graphics.getHeight()
  -- Top left cornet
  if camera.x < screenWidth / 2 then
    camera.x = screenWidth / 2
  end
  if camera.y < screenHeight / 2 then
    camera.y = screenHeight / 2
  end
  -- bottom right corner
  local mapWidth = gameMap.width * gameMap.tilewidth
  local mapHeight = gameMap.height * gameMap.tileheight
  if camera.x > mapWidth - screenWidth / 2 then
    camera.x = mapWidth - screenWidth / 2
  end
  if camera.y > mapHeight - screenHeight / 2 then
    camera.y = mapHeight - screenHeight / 2
  end
end

function love.draw()
  camera:attach()
  gameMap:drawLayer(gameMap.layers['ground'])
  gameMap:drawLayer(gameMap.layers['trees'])
  player.anim:draw(player.spriteSheet, player.x, player.y, nil, 6, nil, 6, 9)
  camera:detach()
end
