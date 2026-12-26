p = {x=0,y=0,speed = 200, w= 24, h=24, r = 24 }
e = {}
ourb = {}
theirb = {}
obulcool = 0.2
tslbullet= 0
bulletsize  = 6
lives = 3
wave  = 1
shipcool =1.5
tslship =0
enemybulletspeed = 120
totaltime = 0
function love.load()
  math.randomseed(os.time())
  p.x, p.y = 400 - p.w/2, 300 - p.h/2
end



function screencolide(x, y)
  return math.min(math.max(0,x),y)
end
local  function shoot()
  table.insert(ourb,
    {
      w = bulletsize,
      h = bulletsize,
      x = p.x + p.w/2 - bulletsize/2,
      y = p.y + p.w/2,
      speed = -200
      
    })
  
  for i,ship in ipairs(e) do 
    
    if (math.random(1,10) == 1) then 
    local dx = (p.x - ship.x)
      local dy = (p.y - ship.y)
      local dist = math.sqrt(dx*dx+ dy*dy)
      table.insert(theirb,
    {
      w = bulletsize*2,
      h = bulletsize*2,
      x = ship.x - bulletsize,
      y = ship.y + p.r,
      speedx = dx/ dist *enemybulletspeed, 
      speedy =  dy/dist *enemybulletspeed,
    })
    end
  end
end
local function collide( a,  b)
  return a.x < b.x + b.w and
         a.x + a.w > b.x and
         a.y < b.y + b.h and
         a.y + a.h > b.y
end
local function valid(thing)
  
    return 0<= thing.x and thing.x  <= 800 and
      0 <= thing.y and thing.y  <= 600 
  
end
local function updateBullets(dt)
  local remove ={}
  enemybulletspeed = totaltime/10 *25 +100
  
  for i,bullet in ipairs(ourb) do
    bullet.y = bullet.y + bullet.speed * dt
    if (valid(bullet) == false)  then 
      table.insert(remove,i)
    end
  end
  for i=#remove,1,-1 do table.remove(ourb,remove[i]) end

   remove ={}
  
  for i,enemy in ipairs(e) do
    enemy.y = enemy.y + enemy.speed * dt
    if (valid(enemy) == false or enemy.health < 0)  then 
      table.insert(remove,i)
    end
  end
  for i=#remove,1,-1 do table.remove(e,remove[i]) end

   remove ={}

  for i,enemyb in ipairs(theirb) do

    enemyb.y = enemyb.y + enemyb.speedy * dt
    enemyb.x = enemyb.x + enemyb.speedx * dt
    if (valid(enemyb) == false)  then 
      table.insert(remove,i)
    end
  end
  for i=#remove,1,-1 do table.remove(theirb,remove[i]) end

    
end
local function spawnEnemies()
  if (wave == 1) then
    for i =1,1 do 
      table.insert(e,
      {
        x=math.random(0,800),y=0,speed = 50, w = 32,h = 32,
          health = 100
      })
    end
  end
end

local function updateEnemies()
  
end
local function checkcollisions()
  local rem = {}
  for i,enemy in ipairs(e) do 
    if (collide(p, enemy)) then 
        lives = lives - 1
        table.insert(rem, i)
    end
  end
  for i=#rem,1,-1 do table.remove(e,rem[i]) end
  
  rem ={}
  for i,bullet in ipairs(ourb) do 
    for j,enemy in ipairs(e) do 
      if (collide(bullet, enemy)) then 
          table.insert(rem,i)
          enemy.health = enemy.health - 34
      end
    end
  end
  for i=#rem,1,-1 do table.remove(ourb,rem[i]) end

  rem = {}
  for i,enemyb in ipairs(theirb) do 
    if (collide(p, enemyb)) then 
        lives = lives - 1
        table.insert(rem, i)
    end
  end
  for i=#rem,1,-1 do table.remove(theirb,rem[i]) end
  

  
end


function love.update(dt)
  -- local speed = 250
  totaltime = totaltime+ dt
  checkcollisions()
  tslbullet = tslbullet + dt
  tslship = tslship + dt
  if (tslbullet > obulcool) then tslbullet = tslbullet- obulcool shoot()  end
  if tslship > shipcool then tslship = tslship - shipcool spawnEnemies() end 
  updateBullets(dt, tslbullet)
  if love.keyboard.isDown("left") then p.x = screencolide(p.x - p.speed * dt,800-p.w) end
  if love.keyboard.isDown("right") then p.x = screencolide(p.x + p.speed * dt, 800-p.w) end
  if love.keyboard.isDown("up") then p.y = screencolide(p.y - p.speed * dt, 600-p.h) end
  if love.keyboard.isDown("down") then p.y = screencolide(p.y + p.speed * dt, 600-p.h) end

end

local function drawBullets()
  love.graphics.setColor(0.2, 0.29, 0.6)

  for i,bullet in ipairs(ourb) do
    love.graphics.rectangle("fill", bullet.x, bullet.y, bullet.w, bullet.h)
  end
  love.graphics.setColor(0.0, 0.0, 0.6)

  for i,bullet in ipairs(theirb) do
    love.graphics.rectangle("fill", bullet.x, bullet.y, bullet.w, bullet.h)
  end
  love.graphics.setColor(1, 0.8, 0.6)

  for i,enemy in ipairs(e) do
    love.graphics.rectangle("fill", enemy.x, enemy.y, enemy.w, enemy.h)
  end
end

function love.draw()
  drawBullets()
  love.graphics.setColor(0.91, 0.29, 0.6)
  love.graphics.rectangle("fill", p.x, p.y , p.w, p.h)
  love.graphics.setColor(1, 1, 1)
  love.graphics.print("lives ".. lives, 10, 10)
end



function love.keypressed(key)
  if key == "escape" then
    love.event.quit()
  end
end
