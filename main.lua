function love.load()
	love.graphics.setBackgroundColor(0.15, 0.4, 0.15) -- grass green
end

function love.update(dt)
	-- game logic goes here
end

function love.draw()
	local w, h = love.graphics.getDimensions()

	-- court
	love.graphics.setColor(0.3, 0.55, 0.3)
	love.graphics.rectangle("fill", w * 0.15, h * 0.1, w * 0.7, h * 0.8)

	-- net line
	love.graphics.setColor(1, 1, 1)
	love.graphics.setLineWidth(2)
	love.graphics.line(w * 0.15, h * 0.5, w * 0.85, h * 0.5)

	-- player (white rectangle at the bottom)
	love.graphics.setColor(1, 1, 1)
	love.graphics.rectangle("fill", w * 0.5 - 15, h * 0.85 - 15, 30, 30)

	-- title
	love.graphics.setColor(1, 1, 1)
	love.graphics.printf("Tennis Roguelike", 0, 16, w, "center")

	-- prompt
	love.graphics.setColor(0.8, 0.8, 0.8)
	love.graphics.printf("Press ESC to quit", 0, h - 32, w, "center")
end

function love.keypressed(key)
	if key == "escape" then
		love.event.quit()
	end
end
