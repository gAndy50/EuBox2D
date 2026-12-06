# EuBox2D
Box2D wrapper for openEuphoria

# Example
```euphoria

include std/ffi.e
include std/io.e
include std/math.e
include std/machine.e

include raylib.e
include box2d.e

constant TIME_STEP = 1.0 / 60.0
constant SUB_STEP_COUNT = 4

constant SCREEN_WIDTH = 1000
constant SCREEN_HEIGHT = 700

constant SCALE = 30.0
constant GROUND_Y = SCREEN_HEIGHT - 100

-- =================================================
-- CREATE BOX2D WORLD
-- =================================================

sequence worldDef = b2DefaultWorldDef()
worldDef[1] = {0.0,-10.0}

atom worldDef_ptr = allocate_struct(b2WorldDef)
poke_struct(worldDef_ptr,b2WorldDef,worldDef)

atom worldID = b2CreateWorld(worldDef_ptr)

free(worldDef_ptr)

if worldID = 0 then
    puts(1,"Failed to create world!\n")
    abort(0)
end if

sequence extraBoxes = {}
sequence extraBalls = {}

integer boxCount = 0
integer ballCount = 0

-- =================================================
-- GROUND BODY
-- =================================================

sequence groundBodyDef = b2DefaultBodyDef()
groundBodyDef[2] = {0.0,-10.0}

atom pGroundBodyDef = allocate_struct(
    b2BodyDef,
    groundBodyDef
)

atom groundID = b2CreateBody(
    worldID,
    pGroundBodyDef
)

free(pGroundBodyDef)

sequence groundBox = b2MakeBox(50.0,10.0)

atom pGroundBox = allocate_struct(
    b2Polygon,
    groundBox
)

sequence groundShapeDef = b2DefaultShapeDef()

atom pGroundShapeDef = allocate_struct(
    b2ShapeDef,
    groundShapeDef
)

atom groundShape = b2CreatePolygonShape(
    groundID,
    pGroundShapeDef,
    pGroundBox
)

free(pGroundShapeDef)
free(pGroundBox)

-- =================================================
-- DYNAMIC BOX
-- =================================================

sequence bodyDef = b2DefaultBodyDef()

bodyDef[1] = 2
bodyDef[2] = {0.0,15.0}

atom pBodyDef = allocate_struct(
    b2BodyDef,
    bodyDef
)

atom bodyID = b2CreateBody(
    worldID,
    pBodyDef
)

free(pBodyDef)

sequence dynamicBox = b2MakeBox(1.0,1.0)

atom pDynamicBox = allocate_struct(
    b2Polygon,
    dynamicBox
)

sequence shapeDef = b2DefaultShapeDef()

shapeDef[3] = 1.0

sequence material = shapeDef[2]
material[1] = 0.3
shapeDef[2] = material

atom pShapeDef = allocate_struct(
    b2ShapeDef,
    shapeDef
)

atom shapeID = b2CreatePolygonShape(
    bodyID,
    pShapeDef,
    pDynamicBox
)

free(pShapeDef)
free(pDynamicBox)

-- =================================================
-- DYNAMIC BALL
-- =================================================

sequence ballBodyDef = b2DefaultBodyDef()

ballBodyDef[1] = 2
ballBodyDef[2] = {3.0,15.0}

atom pBallBodyDef = allocate_struct(
    b2BodyDef,
    ballBodyDef
)

atom ballBodyID = b2CreateBody(
    worldID,
    pBallBodyDef
)

free(pBallBodyDef)

-- Circle geometry
atom ballRadius = 0.7

-- Box2D 3.2.0 b2Circle structure:
-- center = {0.0, 0.0}
-- radius = 0.7

sequence circle = {
    {0.0,0.0},
    ballRadius
}

atom pCircle = allocate_struct(
    b2Circle,
    circle
)

-- Ball material
sequence ballShapeDef = b2DefaultShapeDef()

ballShapeDef[3] = 1.0 -- density

sequence ballMaterial = ballShapeDef[2]

ballMaterial[1] = 0.4 -- friction
ballMaterial[2] = 0.7 -- restitution

ballShapeDef[2] = ballMaterial

atom pBallShapeDef = allocate_struct(
    b2ShapeDef,
    ballShapeDef
)

-- Create circle shape
atom ballShapeID = b2CreateCircleShape(
    ballBodyID,
    pBallShapeDef,
    pCircle
)

free(pBallShapeDef)
free(pCircle)

procedure addBox()

    sequence newBodyDef = b2DefaultBodyDef()

    newBodyDef[1] = 2
    newBodyDef[2] = {
        -5.0 + remainder(boxCount * 2.5, 10),
        18.0
    }

    atom pNewBodyDef = allocate_struct(
        b2BodyDef,
        newBodyDef
    )

    atom newBodyID = b2CreateBody(
        worldID,
        pNewBodyDef
    )

    free(pNewBodyDef)

    sequence newBox = b2MakeBox(1.0,1.0)

    atom pNewBox = allocate_struct(
        b2Polygon,
        newBox
    )

    sequence newShapeDef = b2DefaultShapeDef()

    newShapeDef[3] = 1.0

    atom pNewShapeDef = allocate_struct(
        b2ShapeDef,
        newShapeDef
    )

    b2CreatePolygonShape(
        newBodyID,
        pNewShapeDef,
        pNewBox
    )

    free(pNewShapeDef)
    free(pNewBox)

    extraBoxes = append(extraBoxes,newBodyID)

    boxCount += 1

end procedure

procedure addBall()

    sequence newBodyDef = b2DefaultBodyDef()

    newBodyDef[1] = 2
    newBodyDef[2] = {
        -5.0 + remainder(ballCount * 2.5, 10),
        20.0
    }

    atom pNewBodyDef = allocate_struct(
        b2BodyDef,
        newBodyDef
    )

    atom newBodyID = b2CreateBody(
        worldID,
        pNewBodyDef
    )

    free(pNewBodyDef)

    sequence newCircle = {
        {0.0,0.0},
        0.7
    }

    atom pNewCircle = allocate_struct(
        b2Circle,
        newCircle
    )

    sequence newShapeDef = b2DefaultShapeDef()

    newShapeDef[3] = 1.0

    sequence newMaterial = newShapeDef[2]

    newMaterial[1] = 0.4
    newMaterial[2] = 0.7

    newShapeDef[2] = newMaterial

    atom pNewShapeDef = allocate_struct(
        b2ShapeDef,
        newShapeDef
    )

    b2CreateCircleShape(
        newBodyID,
        pNewShapeDef,
        pNewCircle
    )

    free(pNewShapeDef)
    free(pNewCircle)

    extraBalls = append(extraBalls,newBodyID)

    ballCount += 1

end procedure

-- =================================================
-- RAYLIB INITIALIZATION
-- =================================================

InitWindow(
    SCREEN_WIDTH,
    SCREEN_HEIGHT,
    "Box2D Physics - Raylib 6"
)

SetTargetFPS(60)

integer paused = 0

procedure resetSimulation()

	for i = 1 to length(extraBoxes) do

        b2DestroyBody(
            extraBoxes[i]
        )

    end for
    
	for i = 1 to length(extraBalls) do

        b2DestroyBody(
            extraBalls[i]
        )

    end for

    -- Clear object lists
    extraBoxes = {}
    extraBalls = {}

    -- Reset counters
    boxCount = 0
    ballCount = 0

    -- Reset box position and rotation
    b2Body_SetTransform(
        bodyID,
        {0.0, 15.0},
        {1.0, 0.0}
    )

    -- Reset box velocity
    b2Body_SetLinearVelocity(
        bodyID,
        {0.0, 0.0}
    )

    b2Body_SetAngularVelocity(
        bodyID,
        0.0
    )
    
	b2Body_SetAwake(bodyID,1)

    -- Reset ball position and rotation
    b2Body_SetTransform(
        ballBodyID,
        {3.0, 15.0},
        {1.0, 0.0}
    )

    -- Reset ball velocity
    b2Body_SetLinearVelocity(
        ballBodyID,
        {0.0, 0.0}
    )

    b2Body_SetAngularVelocity(
        ballBodyID,
        0.0
    )

    -- Resume simulation
    paused = 0

end procedure

-- =================================================
-- MAIN LOOP
-- =================================================

while not WindowShouldClose() do

    -- Pause / resume
    if IsKeyPressed(KEY_P) then
        paused = not paused
    end if
    
	if IsKeyPressed(KEY_R) then
		resetSimulation()
	end if
    
	if IsKeyPressed(KEY_LEFT) then

  		b2Body_SetLinearVelocity(
        ballBodyID,
        {-5.0, 2.0}
    )

	end if
	
	if IsKeyPressed(KEY_RIGHT) then
    b2Body_SetLinearVelocity(
        ballBodyID,
        {5.0, 2.0}
    )
	end if
	
	-- Add a box
	if IsKeyPressed(KEY_Z) then
   	 addBox()
	end if

	-- Add a ball
	if IsKeyPressed(KEY_X) then
  	  addBall()
	end if


    -- Physics simulation
    if paused = 0 then

        b2World_Step(
            worldID,
            TIME_STEP,
            SUB_STEP_COUNT
        )

    end if

    -- ---------------------------------------------
    -- BOX POSITION
    -- ---------------------------------------------

    sequence pos = b2Body_GetPosition(bodyID)

    sequence rotation = b2Body_GetRotation(bodyID)

    atom angle = b2Rot_GetAngle(rotation)

    atom screenX = SCREEN_WIDTH / 2.0 + pos[1] * SCALE

    atom screenY = GROUND_Y - pos[2] * SCALE

    atom boxWidth = 2.0 * SCALE
    atom boxHeight = 2.0 * SCALE

    -- ---------------------------------------------
    -- BALL POSITION
    -- ---------------------------------------------

    sequence ballPos = b2Body_GetPosition(ballBodyID)

    atom ballScreenX =
        SCREEN_WIDTH / 2.0 + ballPos[1] * SCALE

    atom ballScreenY =
        GROUND_Y - ballPos[2] * SCALE

    atom ballScreenRadius = ballRadius * SCALE

    -- ---------------------------------------------
    -- DRAWING
    -- ---------------------------------------------

    BeginDrawing()

        ClearBackground(RAYWHITE)

        -- Ground
        DrawRectangle(
            0,
            GROUND_Y,
            SCREEN_WIDTH,
            SCREEN_HEIGHT - GROUND_Y,
            GRAY
        )

        DrawLine(
            0,
            GROUND_Y,
            SCREEN_WIDTH,
            GROUND_Y,
            DARKGRAY
        )

        -- Dynamic box
DrawRectangle(
    screenX - boxWidth / 2.0,
    screenY - boxHeight / 2.0,
    boxWidth,
    boxHeight,
    BLUE
)

        -- Dynamic ball
        DrawCircle(
            ballScreenX,
            ballScreenY,
            ballScreenRadius,
            RED
        )
        
		-- Draw additional boxes

for i = 1 to length(extraBoxes) do

    sequence extraPos = b2Body_GetPosition(
        extraBoxes[i]
    )

    atom extraX = SCREEN_WIDTH / 2.0 + extraPos[1] * SCALE

    atom extraY = GROUND_Y - extraPos[2] * SCALE

    DrawRectangle(
        extraX - SCALE,
        extraY - SCALE,
        SCALE * 2,
        SCALE * 2,
        GREEN
    )

end for


-- Draw additional balls

for i = 1 to length(extraBalls) do

    sequence extraPos = b2Body_GetPosition(
        extraBalls[i]
    )

    atom extraX = SCREEN_WIDTH / 2.0 + extraPos[1] * SCALE

    atom extraY = GROUND_Y - extraPos[2] * SCALE

    DrawCircle(
        extraX,
        extraY,
        0.7 * SCALE,
        ORANGE
    )

end for

        -- Information
        DrawText(
            "Box2D 3.2.0 + EuRaylib6",
            20,20,25,DARKBLUE
        )

        DrawText(
            "Press P to pause/resume",
            20,55,20,BLACK
        )

        DrawText(
            sprintf(
                "Box: X %.2f  Y %.2f",
                {pos[1],pos[2]}
            ),
            20,100,20,BLUE
        )

        DrawText(
            sprintf(
                "Box rotation: %.2f radians",
                {angle}
            ),
            20,130,20,BLACK
        )

        DrawText(
            sprintf(
                "Ball: X %.2f  Y %.2f",
                {ballPos[1],ballPos[2]}
            ),
            20,160,20,RED
        )

        if paused then
            DrawText(
                "PAUSED",
                SCREEN_WIDTH / 2 - 60,
                200,
                30,
                RED
            )
        end if

        DrawFPS(10,SCREEN_HEIGHT - 30)

    EndDrawing()

end while

-- =================================================
-- CLEANUP
-- =================================================

CloseWindow()

b2DestroyWorld(worldID)

puts(1,"Physics simulation finished.\n")
```

# EXAMPLE IN ACTION
[![Video preview](https://img.youtube.com/vi/VIDEO_ID/0.jpg)](https://www.youtube.com/watch?v=[VIDEO_ID](https://www.youtube.com/shorts/i4H132a7LMk))

# LICENSE
Copyright (c) <2026> <Andy P.>

This software is provided 'as-is', without any express or implied warranty. In no event will the authors be held liable for any damages arising from the use of this software.

Permission is granted to anyone to use this software for any purpose, including commercial applications, and to alter it and redistribute it freely, subject to the following restrictions:

1. The origin of this software must not be misrepresented; you must not claim that you wrote the original software. If you use this software in a product, an acknowledgment in the product documentation would be appreciated but is not required.
2. Altered source versions must be plainly marked as such, and must not be misrepresented as being the original software.
3. This notice may not be removed or altered from any source distribution.
