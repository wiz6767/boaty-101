local settings = require("settings")
function love.load()
    speed = 0      
    maxspeed = settings.maxspeed
    x = 300
    y = 200
    ship = love.graphics.newImage("sh.png")
    boxW = ship:getWidth()
    boxH = ship:getHeight()                              
    facing = 1
    laserimage = love.graphics.newImage("bck.png")
    bckImage = love.graphics.newImage("ggez.png")
    movex = 0
    movey = 0
    accel = settings.acceleration
    decell = settings.decelaration                          --be a learner(learn how to code) not a viber(vibecoder)
    gamestate = "menu"
    menuselection = 1
    havemoved = false
    faster = settings.faster

end
function love.update(dt)
    if gamestate == "menu" then return end
    move = 0
    local dx = 0
    local dy = 0
    local go = 1
    maxspeed = maxspeed + faster * dt
    if havemoved == false then go = 0 end
    if love.keyboard.isDown("right") or love.keyboard.isDown("d") then 
        dx = dx + 1
        facing = 1
        go = go+1
        move = move + 1
    end
    if love.keyboard.isDown("left") or love.keyboard.isDown("a") then 
        dx = dx - 1
        facing = -1 
        go = go+1
        move = move + 1
    end
    if love.keyboard.isDown("down") or love.keyboard.isDown("s") then 
    dy = dy + 1
    go = go + 1
    move = move + 1
     end
    if love.keyboard.isDown("up") or love.keyboard.isDown("w") then 
    dy = dy - 1 
    go = go + 1
    move = move + 1
    end
    if move == 1 then
        havemoved = true
    end
    --if love.keyboard.isDown("e") then maxspeed = maxspeed + 50 * dt end
    --if love.keyboard.isDown("e") then maxspeed = maxspeed - 500 * dt end
    --if love.keyboard.isDown("x") then accel = accel + 200 * dt end 
    --if love.keyboard.isDown("z") then accel = accel - 200 * dt end        --shut off command:46-51
    --if accel < 0 then accel = 0 end
    --if maxspeed < 0 then maxspeed = 0 end

    local len = math.sqrt(dx*dx + dy*dy)
    if len > 0 then
        dx = dx / len
        dy = dy / len
    end 
    if len > 0 then
    movex = dx
    movey = dy
    end                                 --if you don't understand don't worry i also don't. -from the creator
  
    if go > 0 then speed = speed + accel * dt
    if speed > maxspeed then speed = maxspeed end
    end
    if go == 0 then speed = speed - decell * dt
    if speed < 0 then speed = 0 end
    end

    x = x + movex * speed * dt
    y = y + movey * speed * dt

    x = math.max(0, math.min(x, love.graphics.getWidth()  - boxW))
    y = math.max(0, math.min(y, love.graphics.getHeight() - boxH))
end
function love.draw()
    local bgX = -x * 0.2
    local bgY = -y * 0.2
    --love.graphics.draw(laserimage, 0, 0) --shut of command: just in case the other one doesn't work
    love.graphics.draw(bckImage, bgX, bgY, 0, 4, 4)
    love.graphics.draw(laserimage, 0, 0)
    --love.graphics.print("Speed: " .. math.floor(speed), 10, 10)
    --love.graphics.print("max speed: " .. math.floor(maxspeed),600,10)        --shut off command 93-96
    --love.graphics.print("acceleration: " .. math.floor(accel),400,10)
    --love.graphics.print("gamestate: "..(gamestate),600,10)
    --love.graphics.print("moved: " .. math.floor(havemoved),200,10)
    
    --(x,y):instruction
    local drawX = x
    if facing == -1 then
        drawX = x + boxW 
    end
    love.graphics.draw(ship, drawX, y, 0, facing, 1)
    if gamestate == "menu" then
    love.graphics.setColor(0,0,0,0.8)
    love.graphics.rectangle("fill", 0, 0, love.graphics.getWidth(), love.graphics.getHeight())
    love.graphics.setColor(1, 1, 1)
    --love.graphics.printf(text, x, y, limit, align):instruction
    love.graphics.printf("=== BOAT GAME ===", 0, 150, love.graphics.getWidth(), "center")
    love.graphics.printf("press space to start", 0 , 450,love.graphics.getWidth(), "center") 
    end
end
function love.keypressed(key)
    if gamestate == "menu" then
        if key == "space" then
            gamestate = "playing"
        end
    elseif key == "escape" then 
        gamestate = "menu"
    end
end