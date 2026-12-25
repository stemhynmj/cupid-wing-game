p = {x=0,y=0,speed = 100}
e = {}
ourb = {}
theirb = {}
obulcool = 0.3
tslbullet= 0




function love.load()
  p.x, p.y = 400, 300
end



function screencolide(x, y)
  return math.min(math.max(0,x),y)
end
local  function shoot()
  table.insert(ourb,
    {
      x = p.x,
      y = p.y,
      speed = -100
    })
end

local function valid(bullet)
  
    return 0<= bullet.x and bullet.x  <= 800 and
      0 <= bullet.y and bullet.y  <= 600 
  
end
local function updateBullets(dt)
  local remove ={}
  
  for i,bullet in ipairs(ourb) do
    bullet.y = bullet.y + bullet.speed * dt
    if (valid(bullet) == false)  then 
      table.insert(remove,i)
    end
  end

  for i,rem in ipairs(remove) do
    table.remove(ourb,i)
  end
  
end
local function spawnEnemies()
  
end

local function updateEnemies()
  
end
local function checkcollisions()
  
end


function love.update(dt)
  -- local speed = 250
  tslbullet = tslbullet + dt
  if (tslbullet > obulcool) then tslbullet = tslbullet- obulcool shoot() end
  updateBullets(dt, tslbullet)
  if love.keyboard.isDown("left") then p.x = screencolide(p.x - p.speed * dt,800) end
  if love.keyboard.isDown("right") then p.x = screencolide(p.x + p.speed * dt, 800) end
  if love.keyboard.isDown("up") then p.y = screencolide(p.y - p.speed * dt, 600) end
  if love.keyboard.isDown("down") then p.y = screencolide(p.y + p.speed * dt, 600) end

end

local function drawBullets()
  for i,bullet in ipairs(ourb) do
    love.graphics.rectangle("fill", bullet.x, bullet.y, 5, 5)
  end
end

function love.draw()
  drawBullets()
  love.graphics.setColor(0.91, 0.29, 0.6)
  love.graphics.circle("fill", p.x, p.y, 24)
  love.graphics.setColor(1, 1, 1)
  love.graphics.print("Use the arrow keys to move", 10, 10)
end



function love.keypressed(key)
  if key == "escape" then
    love.event.quit()
  end
end
