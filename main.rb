require "ruby2d"

set width: 1200
set height: 600

Image.new(
    "big_win.png",
    width: 1200,
    height: 600,
)

Text.new(
    "Don't touch the squares, they are evil!",
    color: "green",
    size: 25,
    x: 25,
    y: 75,
)

kill_box = Square.new(
    color: "red",
    x: rand(50..1150),
    y: 0,
    size: 25,
)

@points = 0

score = Text.new(
    "Score: " + String(@points),
    color: "orange",
    x: 550,
    y: 50,
    size: 50
)


player = Image.new(
    "gd demon.jpeg",
    x: 500,
    y: 500,
    width: 150,
    height: 100,
)

on :key_held do |event|
    case event.key
    when "a"
        player.x -= 10
    when "d"
        player.x += 10
    when "s"
        player.y += 10
    when "w"
        player.y -= 10
    end
end

def death_collision(player, kill_box)
   player.x < kill_box.x + kill_box.width &&
   player.x + player.width > kill_box.x &&
   player.y < kill_box.y + kill_box.height &&
   player.y + player.height > kill_box.y
end

@speed = 5

update do
    player.y = player.y.clamp(0, 600 - player.height)
    player.x = player.x.clamp(0, 1200 - player.width)

    kill_box.y += @speed
    
    if kill_box.y >= 650
        new_x = rand(50..1150)

        @points += 1
        score.text = "Score: " + String(@points)

        @speed += 0.5

        kill_box.y = 0
        kill_box.x = new_x
    end

    if death_collision(player, kill_box)
        new_x = rand(50..1150)
        
        @points = 0
        score.text = "Score: " + String(@points)

        @speed = 5

        player.x = 500
        player.y = 500

        kill_box.y = 0
        kill_box.x = new_x
    end
end

show