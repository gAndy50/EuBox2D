include std/ffi.e
include std/io.e
include std/math.e
include std/machine.e

include box2d.e

constant TIME_STEP = 1.0 / 60.0
constant SUB_STEP_COUNT = 4
constant STEP_COUNT = 90

sequence worldDef = b2DefaultWorldDef()
worldDef[1] = {0.0, -10.0}

atom worldDef_ptr = allocate_struct(b2WorldDef)
poke_struct(worldDef_ptr,b2WorldDef,worldDef)
atom worldID = b2CreateWorld(worldDef_ptr)
free(worldDef_ptr)

if worldID = 0 then
	puts(1,"Failed to create world!\n")
	abort(0)
end if

sequence groundBodyDef = b2DefaultBodyDef()
groundBodyDef[2] = {0.0, -10.0}

atom groundBodyDef_ptr = allocate_struct(b2BodyDef)
poke_struct(groundBodyDef_ptr,b2BodyDef,groundBodyDef)
atom groundID = b2CreateBody(worldID,groundBodyDef_ptr)
free(groundBodyDef_ptr)

sequence groundBox = b2MakeBox(50.0,10.0)
atom pgroundBox = allocate_struct(b2Polygon,groundBox)

sequence groundShapeDef = b2DefaultShapeDef()

atom pGroundShapeDef = allocate_struct(b2ShapeDef,groundShapeDef)

atom groundShape = b2CreatePolygonShape(groundID,pGroundShapeDef,pgroundBox)

free(pGroundShapeDef)
free(pgroundBox)

sequence bodyDef = b2DefaultBodyDef()
bodyDef[1] = 2 --b2_dynamicbody
bodyDef[2] = {0.0,4.0}

atom pBodyDef = allocate_struct(b2BodyDef,bodyDef)
atom bodyID = b2CreateBody(worldID,pBodyDef)

free(pBodyDef)

sequence dynamicBox = b2MakeBox(1.0,1.0)

atom pDynamicBox = allocate_struct(b2Polygon,dynamicBox)

sequence shapeDef = b2DefaultShapeDef()

shapeDef[3] = 1.0 --density

sequence material = shapeDef[2]
material[1] = 0.3 -- friction
shapeDef[2] = material

atom pShapeDef = allocate_struct(b2ShapeDef,shapeDef)

atom shapeID = b2CreatePolygonShape(bodyID,pShapeDef,pDynamicBox)

free(pShapeDef)
free(pDynamicBox)

puts(1,"Box2D Hello World\n")

? bodyDef[1]
? bodyDef[2]

sequence gravity = b2World_GetGravity(worldID)

printf(1, "Gravity: %f %f\n",
    {gravity[1], gravity[2]})

for i = 1 to 60 do

	b2World_Step(worldID,1.0/60.0,4)
	
	sequence pos = b2Body_GetPosition(bodyID)
	sequence rotation = b2Body_GetRotation(bodyID)
	
	atom angle = b2Rot_GetAngle(rotation)
	
	printf(1,"%4.2f %4.2f %4.2f\n",
		   {pos[1],pos[2],angle})
end for

b2DestroyWorld(worldID)
­83.9