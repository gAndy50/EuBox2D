include std/ffi.e
include std/io.e
--include std/math.e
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
-- DYNAMIC OBJECT STORAGE
-- =================================================

sequence extraBoxes = {}
sequence extraBalls = {}

integer boxCount = 0
integer ballCount = 0

-- =================================================
-- CREATE BOX2D WORLD
-- =================================================

sequence worldDef = b2DefaultWorldDef()
worldDef[1] = {0.0,-10.0}

atom worldDef_ptr = allocate_struct(
    b2WorldDef,
    worldDef
)

atom worldID = b2CreateWorld(worldDef_ptr)

free(worldDef_ptr)

if worldID = 0 then
    puts(1,"Failed to create world!\n")
    abort(0)
end if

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
-- ORIGINAL DYNAMIC BOX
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
-- ORIGINAL DYNAMIC BALL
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

atom ballRadius = 0.7

sequence circle = {
    {0.0,0.0},
    ballRadius
}

atom pCircle = allocate_struct(
    b2Circle,
    circle
)

sequence ballShapeDef = b2DefaultShapeDef()

ballShapeDef[3] = 1.0

sequence ballMaterial = ballShapeDef[2]

ballMaterial[1] = 0.4
ballMaterial[2] = 0.7

ballShapeDef[2] = ballMaterial

atom pBallShapeDef = allocate_struct(
    b2ShapeDef,
    ballShapeDef
)

atom ballShapeID = b2CreateCircleShape(
    ballBodyID,
    pBallShapeDef,
    pCircle
)

free(pBallShapeDef)
free(pCircle)

-- =================================================
-- ADD NEW BOX
-- =================================================

procedure addBox()

    sequence newBodyDef = b2DefaultBodyDef()

    newBodyDef[1] = 2

    newBodyDef[2] = {
        -5.0 + remainder(boxCount * 2.5,10),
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

    sequence newMaterial = newShapeDef[2]

    newMaterial[1] = 0.6

    newShapeDef[2] = newMaterial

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

    extraBoxes = append(
        extraBoxes,
        newBodyID
    )

    boxCount += 1

end procedure

-- =================================================
-- ADD NEW BALL
-- =================================================

procedure addBall()

    sequence newBodyDef = b2DefaultBodyDef()

    newBodyDef[1] = 2

    newBodyDef[2] = {
        -5.0 + remainder(ballCount * 2.5,10),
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

    extraBalls = append(
        extraBalls,
        newBodyID
    )

    ballCount += 1

end procedure

-- =================================================
-- RESET SIMULATION
-- =================================================

procedure resetSimulation()

    -- Destroy additional boxes

    for i = 1 to length(extraBoxes) do

        b2DestroyBody(
            extraBoxes[i]
        )

    end for

    -- Destroy additional balls

    for i = 1 to length(extraBalls) do

        b2DestroyBody(
            extraBalls[i]
        )

    end for

    -- Clear object lists

    extraBoxes = {}
    extraBalls = {}

    boxCount = 0
    ballCount = 0

    -- Reset original box

    b2Body_SetTransform(
        bodyID,
        {0.0,15.0},
        {1.0,0.0}
    )

    b2Body_SetLinearVelocity(
        bodyID,
        {0.0,0.0}
    )

    b2Body_SetAngularVelocity(
        bodyID,
        0.0
    )

    b2Body_SetAwake(bodyID,1)

    -- Reset original ball

    b2Body_SetTransform(
        ballBodyID,
        {3.0,15.0},
        {1.0,0.0}
    )

    b2Body_SetLinearVelocity(
        ballBodyID,
        {0.0,0.0}
    )

    b2Body_SetAngularVelocity(
        ballBodyID,
        0.0
    )

    b2Body_SetAwake(ballBodyID,1)

    paused = 0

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

-- =================================================
-- MAIN LOOP
-- =================================================

while not WindowShouldClose() do

    -- =============================================
    -- KEYBOARD CONTROLS
    -- =============================================

    if IsKeyPressed(KEY_P) then
        paused = not paused
    end if

    if IsKeyPressed(KEY_R) then
        resetSimulation()
    end if

    if IsKeyPressed(KEY_Z) then
        addBox()
    end if

    if IsKeyPressed(KEY_X) then
        addBall()
    end if

    if IsKeyPressed(KEY_LEFT) then

        b2Body_SetLinearVelocity(
            ballBodyID,
            {-5.0,2.0}
        )

    end if

    if IsKeyPressed(KEY_RIGHT) then

        b2Body_SetLinearVelocity(
            ballBodyID,
            {5.0,2.0}
        )

    end if

    -- =============================================
    -- PHYSICS SIMULATION
    -- =============================================

    if paused = 0 then

        b2World_Step(
            worldID,
            TIME_STEP,
            SUB_STEP_COUNT
        )

    end if

    -- =============================================
    -- ORIGINAL BOX POSITION AND ROTATION
    -- =============================================

    sequence pos = b2Body_GetPosition(bodyID)

    sequence rotation = b2Body_GetRotation(bodyID)

    atom angle = b2Rot_GetAngle(rotation)

    atom screenX =
        SCREEN_WIDTH / 2.0 + pos[1] * SCALE

    atom screenY =
        GROUND_Y - pos[2] * SCALE

    atom boxWidth = 2.0 * SCALE
    atom boxHeight = 2.0 * SCALE

    -- =============================================
    -- ORIGINAL BALL POSITION
    -- =============================================

    sequence ballPos = b2Body_GetPosition(ballBodyID)

    atom ballScreenX =
        SCREEN_WIDTH / 2.0 + ballPos[1] * SCALE

    atom ballScreenY =
        GROUND_Y - ballPos[2] * SCALE

    atom ballScreenRadius = ballRadius * SCALE

    -- =============================================
    -- DRAWING
    -- =============================================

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

        -- =========================================
        -- ORIGINAL ROTATING BOX
        -- =========================================

        DrawRectanglePro(
            {
                screenX,
                screenY,
                boxWidth,
                boxHeight
            },
            {
                boxWidth / 2.0,
                boxHeight / 2.0
            },
            -angle * 180.0 / PI,
            BLUE
        )

        -- =========================================
        -- ORIGINAL BALL
        -- =========================================

        DrawCircle(
            ballScreenX,
            ballScreenY,
            ballScreenRadius,
            RED
        )

        -- =========================================
        -- ADDITIONAL ROTATING BOXES
        -- =========================================

        for i = 1 to length(extraBoxes) do

            sequence extraPos = b2Body_GetPosition(
                extraBoxes[i]
            )

            sequence extraRotation = b2Body_GetRotation(
                extraBoxes[i]
            )

            atom extraAngle = b2Rot_GetAngle(
                extraRotation
            )

            atom extraX =
                SCREEN_WIDTH / 2.0 + extraPos[1] * SCALE

            atom extraY =
                GROUND_Y - extraPos[2] * SCALE

            DrawRectanglePro(
                {
                    extraX,
                    extraY,
                    SCALE * 2,
                    SCALE * 2
                },
                {
                    SCALE,
                    SCALE
                },
                -extraAngle * 180.0 / PI,
                GREEN
            )

        end for

        -- =========================================
        -- ADDITIONAL BALLS
        -- =========================================

        for i = 1 to length(extraBalls) do

            sequence extraPos = b2Body_GetPosition(
                extraBalls[i]
            )

            atom extraX =
                SCREEN_WIDTH / 2.0 + extraPos[1] * SCALE

            atom extraY =
                GROUND_Y - extraPos[2] * SCALE

            DrawCircle(
                extraX,
                extraY,
                0.7 * SCALE,
                ORANGE
            )

        end for

        -- =========================================
        -- INFORMATION DISPLAY
        -- =========================================

        DrawText(
            "Box2D 3.2.0 + EuRaylib6",
            20,20,25,DARKBLUE
        )

        DrawText(
            "P = Pause / Resume",
            20,55,20,BLACK
        )

        DrawText(
            "R = Reset Simulation",
            20,80,20,BLACK
        )

        DrawText(
            "LEFT / RIGHT = Launch Original Ball",
            20,105,20,BLACK
        )

        DrawText(
            sprintf(
                "Box: X %.2f  Y %.2f",
                {pos[1],pos[2]}
            ),
            20,140,20,BLUE
        )

        DrawText(
            sprintf(
                "Box rotation: %.2f radians",
                {angle}
            ),
            20,165,20,BLACK
        )

        DrawText(
            sprintf(
                "Ball: X %.2f  Y %.2f",
                {ballPos[1],ballPos[2]}
            ),
            20,190,20,RED
        )

        DrawText(
            "Z = Add Box",
            20,230,20,GREEN
        )

        DrawText(
            "X = Add Ball",
            20,255,20,ORANGE
        )

        DrawText(
            sprintf(
                "Extra Boxes: %d",
                {length(extraBoxes)}
            ),
            20,295,20,GREEN
        )

        DrawText(
            sprintf(
                "Extra Balls: %d",
                {length(extraBalls)}
            ),
            20,320,20,ORANGE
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

        DrawFPS(
            10,
            SCREEN_HEIGHT - 30
        )

    EndDrawing()

end while

-- =================================================
-- CLEANUP
-- =================================================

CloseWindow()

b2DestroyWorld(worldID)

puts(
    1,
    "Physics simulation finished.\n"
)
­3.2