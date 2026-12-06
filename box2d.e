--EuBox2D
--Written by Andy P.
--Needs 64-bit Euphoria
--Euphoria 4.1.0 Beta 2
--Box2D Ver 3.2.0
--Copyright (c) 2026

include std/ffi.e
include std/machine.e
include std/os.e
include std/math.e

public atom box

ifdef WINDOWS then
	box = open_dll("box2d.dll")
	elsifdef LINUX or FREEBSD then
	box = open_dll("libbox2d.so")
	elsifdef OSX then
	box = open_dll("libbox2d.dylib")
end ifdef

if box = 0 then
	puts(1,"Failed to load box2d!\n")
	abort(0)
end if

printf(1,"box:%d\n",{box}) -- for debug purpose

public constant B2_NULL_INDEX = -1

public constant b2Version = define_c_struct({
	C_INT, --major
	C_INT, --minor
	C_INT  --revision
})

public constant B2_VERSION_MAJOR = 3
public constant B2_VERSION_MINOR = 2
public constant B2_VERSION_REVISION = 0

public constant b2Vec2 = define_c_struct({
	C_FLOAT, --x
	C_FLOAT  --y
})

public constant b2CosSin = define_c_struct({
	C_FLOAT, --cosine
	C_FLOAT  --sine
})

public constant b2Rot = define_c_struct({
	C_FLOAT, --c
	C_FLOAT  --s
})

public constant b2Transform = define_c_struct({
	b2Vec2, --p
	b2Rot   --q
})

public constant b2Pos = b2Vec2
public constant b2WorldTransform = b2Transform

public constant b2Mat22 = define_c_struct({
	b2Vec2, --cx
	b2Vec2  --cy
})

public constant b2AABB = define_c_struct({
	b2Vec2, --lowerBound
	b2Vec2  --upperBound
})

public constant b2Plane = define_c_struct({
	b2Vec2, --normal
	C_FLOAT --offset
})

public constant B2_PI = 3.14159265359

public constant b2Vec2_zero = {0.0, 0.0}
public constant b2Rot_identity = {1.0, 0.0}
public constant b2Transform_identity = { {0.0,0.0}, {1.0,0.0} }

public constant b2Pos_zero = {0.0, 0.0}
public constant b2WorldTransform_identity = { {0.0,0.0}, {1.0, 0.0} }

public constant xb2GetByteCount = define_c_func(box,"+b2GetByteCount",{},C_SIZE_T)

public function b2GetByteCount()
	return c_func(xb2GetByteCount,{})
end function

public constant xb2GetVersion = define_c_func(box,"+b2GetVersion",{},b2Version)

public function b2GetVersion()
	return c_func(xb2GetVersion,{})
end function

public constant xb2IsDoublePrecision = define_c_func(box,"+b2IsDoublePrecision",{},C_BOOL)

public function b2IsDoublePrecision()
	return c_func(xb2IsDoublePrecision,{})
end function

public constant xb2IsAVX2Available = define_c_func(box,"+b2IsAVX2Available",{},C_BOOL)

public function b2IsAVX2Available()
	return c_func(xb2IsAVX2Available,{})
end function

public constant xb2GetTicks = define_c_func(box,"+b2GetTicks",{},C_UINT64)

public function b2GetTicks()
	return c_func(xb2GetTicks,{})
end function

public constant xb2GetMilliseconds = define_c_func(box,"+b2GetMilliseconds",{C_UINT64},C_FLOAT)

public function b2GetMilliseconds(atom ticks)
	return c_func(xb2GetMilliseconds,{ticks})
end function

public constant xb2GetMillisecondsAndReset = define_c_func(box,"+b2GetMillisecondsAndReset",{C_POINTER},C_FLOAT)

public function b2GetMillisecondsAndReset(atom ticks)
	return c_func(xb2GetMillisecondsAndReset,{ticks})
end function

public constant xb2Yield = define_c_proc(box,"+b2Yield",{})

public procedure b2Yield()
	c_proc(xb2Yield,{})
end procedure

public constant B2_HASH_INIT = 5381

public constant xb2Hash = define_c_func(box,"+b2Hash",{C_UINT32,C_POINTER,C_INT},C_UINT32)

public function b2Hash(atom hash,atom data,atom count)
	return c_func(xb2Hash,{hash,data,count})
end function

public constant xb2IsValidFloat = define_c_func(box,"+b2IsValidFloat",{C_FLOAT},C_BOOL)

public function b2IsValidFloat(atom a)
	return c_func(xb2IsValidFloat,{a})
end function

public constant xb2IsValidVec2 = define_c_func(box,"+b2IsValidVec2",{b2Vec2},C_BOOL)

public function b2IsValidVec2(sequence v)
	return c_func(xb2IsValidVec2,{v})
end function

public constant xb2IsValidRot = define_c_func(box,"+b2IsValidRot",{b2Rot},C_BOOL)

public function b2IsValidRot(sequence q)
	return c_func(xb2IsValidRot,{q})
end function

public constant xb2IsValidTransform = define_c_func(box,"+b2IsValidTransform",{b2Transform},C_BOOL)

public function b2IsValidTransform(sequence t)
	return c_func(xb2IsValidTransform,{t})
end function

public constant xb2IsValidAABB = define_c_func(box,"+b2IsValidAABB",{b2AABB},C_BOOL)

public function b2IsValidAABB(sequence aabb)
	return c_func(xb2IsValidAABB,{aabb})
end function

public constant xb2IsValidPlane = define_c_func(box,"+b2IsValidPlane",{b2Plane},C_BOOL)

public function b2IsValidPlane(sequence a)
	return c_func(xb2IsValidPlane,{a})
end function

public constant xb2IsValidPos = define_c_func(box,"+b2IsValidPos",{b2Pos},C_BOOL)

public function b2IsValidPos(sequence p)
	return c_func(xb2IsValidPos,{p})
end function

public constant xb2IsValidWorldTransform = define_c_func(box,"+b2IsValidWorldTransform",{b2WorldTransform},C_BOOL)

public function b2IsValidWorldTransform(sequence t)
	return c_func(xb2IsValidWorldTransform,{t})
end function

public constant xb2SetLengthUnitsPerMeter = define_c_proc(box,"+b2SetLengthUnitsPerMeter",{C_FLOAT})

public procedure b2SetLengthUnitsPerMeter(atom lengthUnits)
	c_proc(xb2SetLengthUnitsPerMeter,{lengthUnits})
end procedure

public constant xb2GetLengthUnitsPerMeter = define_c_func(box,"+b2GetLengthUnitsPerMeter",{},C_FLOAT)

public function b2GetLengthUnitsPerMeter()
	return c_func(xb2GetLengthUnitsPerMeter,{})
end function

--built-in b2_lengthUnitsPetMeter variable
public atom b2_lengthUnitsPerMeter_addr = define_c_var(box,"b2_lengthUnitsPerMeter")
public atom b2_lengthUnitsPerMeter = peek_pointer(b2_lengthUnitsPerMeter_addr)

public constant B2_MAX_WORKERS = 32

public constant B2_MAX_TASKS = 256

public constant B2_GRAPH_COLOR_COUNT = 24

public constant B2_LINEAR_SLOP = (0.005 * b2_lengthUnitsPerMeter)

public constant B2_MAX_WORLDS = 128

public constant B2_NAME_LENGTH = 10

public constant B2_MAX_ROTATION = (0.25 * B2_PI)

public constant B2_SPECULATIVE_DISTANCE = (4.0 * B2_LINEAR_SLOP)

public constant B2_CONTACT_RECYCLE_DISTANCE = (10.0 * B2_LINEAR_SLOP)

public constant B2_CONTACT_RECYCLE_COS_ANGLE = (0.9)

public constant B2_MAX_AABB_MARGIN = (0.05 * b2_lengthUnitsPerMeter)

public constant B2_AABB_MARGIN_FRACTION = 0.125

public constant B2_TIME_TO_SLEEP = 0.5

public constant B2_MAX_RESTITUTION_ITERATIONS = 63

public constant B2_MAX_POLYGON_VERTICES = 8

public constant b2RayCastInput = define_c_struct({
	b2Vec2, --origin
	b2Vec2, --translation
	C_FLOAT  --maxFraction
})

public constant b2ShapeProxy = define_c_struct({
	{b2Vec2,B2_MAX_POLYGON_VERTICES}, --points
	C_INT,							  --count
	C_FLOAT							  --radius
})

public constant b2ShapeCastInput = define_c_struct({
	b2ShapeProxy, --proxy
	b2Vec2,       --translation
	C_FLOAT,      --maxFraction
	C_BOOL		  --canEncroach
})

public constant b2CastOutput = define_c_struct({
	b2Vec2, --normal
	b2Vec2, --point
	C_FLOAT, --fraction
	C_INT,    --iterations
	C_BOOL   --hit
})

public constant b2WorldCastOutput = b2CastOutput

public constant b2MassData = define_c_struct({
	C_FLOAT, --mass
	b2Vec2,  --center
	C_FLOAT  --rotationalInertia
})

public constant b2Circle = define_c_struct({
	b2Vec2, --center
	C_FLOAT --radius
})

public constant b2Capsule = define_c_struct({
	b2Vec2, --center
	b2Vec2, --center2
	C_FLOAT --radius
})

public constant b2Polygon = define_c_struct({
	{b2Vec2,B2_MAX_POLYGON_VERTICES}, --vertices
	{b2Vec2,B2_MAX_POLYGON_VERTICES}, --normals
	b2Vec2,							  --centeroid
	C_FLOAT,						  --radius
	C_INT							  --count
})

public constant b2Segment = define_c_struct({
	b2Vec2, --point1
	b2Vec2  --point2
})

public constant b2ChainSegment = define_c_struct({
	b2Vec2, --ghost1
	b2Segment, --segment
	b2Vec2,    --ghost2
	C_INT      --chainId
})

public constant xb2IsValidRay = define_c_func(box,"+b2IsValidRay",{C_POINTER},C_BOOL)

public function b2IsValidRay(atom input)
	return c_func(xb2IsValidRay,{input})
end function

public constant xb2MakePolygon = define_c_func(box,"+b2MakePolygon",{C_POINTER,C_FLOAT},b2Polygon)

public function b2MakePolygon(atom hull,atom radius)
	return c_func(xb2MakePolygon,{hull,radius})
end function

public constant xb2MakeOffsetPolygon = define_c_func(box,"+b2MakeOffsetPolygon",{C_POINTER,b2Vec2,b2Rot},b2Polygon)

public function b2MakeOffsetPolygon(atom hull,sequence pos,sequence rotation)
	return c_func(xb2MakeOffsetPolygon,{hull,pos,rotation})
end function

public constant xb2MakeOffsetRoundedPolygon = define_c_func(box,"+b2MakeOffsetRoundedPolygon",{C_POINTER,b2Vec2,b2Rot,C_FLOAT},b2Polygon)

public function b2MakeOffsetRoundedPolygon(atom hull,sequence pos,sequence rotation,atom radius)
	return c_func(xb2MakeOffsetRoundedPolygon,{hull,pos,rotation,radius})
end function

public constant xb2MakeSquare = define_c_func(box,"+b2MakeSquare",{C_FLOAT},b2Polygon)

public function b2MakeSquare(atom halfWidth)
	return c_func(xb2MakeSquare,{halfWidth})
end function

public constant xb2MakeBox = define_c_func(box,"+b2MakeBox",{C_FLOAT,C_FLOAT},b2Polygon)

public function b2MakeBox(atom halfWidth,atom halfHeight)
	return c_func(xb2MakeBox,{halfWidth,halfHeight})
end function

public constant xb2MakeRoundedBox = define_c_func(box,"+b2MakeRoundedBox",{C_FLOAT,C_FLOAT,C_FLOAT},b2Polygon)

public function b2MakeRoundedBox(atom halfWidth,atom halfHeight,atom radius)
	return c_func(xb2MakeRoundedBox,{halfWidth,halfHeight,radius})
end function

public constant xb2MakeOffsetBox = define_c_func(box,"+b2MakeOffsetBox",{C_FLOAT,C_FLOAT,b2Vec2,b2Rot},b2Polygon)

public function b2MakeOffsetBox(atom halfWidth,atom halfHeight,sequence center,sequence rotation)
	return c_func(xb2MakeOffsetBox,{halfWidth,halfHeight,center,rotation})
end function

public constant xb2MakeOffsetRoundedBox = define_c_func(box,"+b2MakeOffsetRoundedBox",{C_FLOAT,C_FLOAT,b2Vec2,b2Rot,C_FLOAT},b2Polygon)

public function b2MakeOffsetRoundedBox(atom halfWidth,atom halfHeight,sequence center,sequence rotation,atom radius)
	return c_func(xb2MakeOffsetRoundedBox,{halfWidth,halfHeight,center,rotation,radius})
end function

public constant xb2TransformPolygon = define_c_func(box,"+b2TransformPolygon",{b2Transform,C_POINTER},b2Polygon)

public function b2TransformPolygon(sequence transform,atom polygon)
	return c_func(xb2TransformPolygon,{transform,polygon})
end function

public constant xb2ComputeCircleMass = define_c_func(box,"+b2ComputeCircleMass",{C_POINTER,C_FLOAT},b2MassData)

public function b2ComputeCircleMass(atom shape,atom density)
	return c_func(xb2ComputeCircleMass,{shape,density})
end function

public constant xb2ComputeCapsuleMass = define_c_func(box,"+b2ComputeCapsuleMass",{C_POINTER,C_FLOAT},b2MassData)

public function b2ComputeCapsuleMass(atom shape,atom density)
	return c_func(xb2ComputeCapsuleMass,{shape,density})
end function

public constant xb2ComputePolygonMass = define_c_func(box,"+b2ComputePolygonMass",{C_POINTER,C_FLOAT},b2MassData)

public function b2ComputePolygonMass(atom shape,atom density)
	return c_func(xb2ComputePolygonMass,{shape,density})
end function

public constant xb2ComputeCircleBounds = define_c_func(box,"+b2ComputeCircleBounds",{C_POINTER,b2WorldTransform},b2AABB)

public function b2ComputeCircleBounds(atom shape,sequence transform)
	return c_func(xb2ComputeCircleBounds,{shape,transform})
end function

public constant xb2ComputeCapsuleBounds = define_c_func(box,"+b2ComputeCapsuleBounds",{C_POINTER,b2WorldTransform},b2AABB)

public function b2ComputeCapsuleBounds(atom shape,sequence transform)
	return c_func(xb2ComputeCapsuleBounds,{shape,transform})
end function

public constant xb2ComputePolygonBounds = define_c_func(box,"+b2ComputePolygonBounds",{C_POINTER,b2WorldTransform},b2AABB)

public function b2ComputePolygonBounds(atom shape,sequence transform)
	return c_func(xb2ComputePolygonBounds,{shape,transform})
end function

public constant xb2ComputeSegmentBounds = define_c_func(box,"+b2ComputeSegmentBounds",{C_POINTER,b2WorldTransform},b2AABB)

public function b2ComputeSegmentBounds(atom shape,sequence transform)
	return c_func(xb2ComputeSegmentBounds,{shape,transform})
end function

public constant xb2PointInCircle = define_c_func(box,"+b2PointInCircle",{C_POINTER,b2Vec2},C_BOOL)

public function b2PointInCircle(atom shape,sequence point)
	return c_func(xb2PointInCircle,{shape,point})
end function

public constant xb2PointInCapsule = define_c_func(box,"+b2PointInCapsule",{C_POINTER,b2Vec2},C_BOOL)

public function b2PointInCapsule(atom shape,sequence point)
	return c_func(xb2PointInCapsule,{shape,point})
end function

public constant xb2PointInPolygon = define_c_func(box,"+b2PointInPolygon",{C_POINTER,b2Vec2},C_BOOL)

public function b2PointInPolygon(atom shape,sequence point)
	return c_func(xb2PointInPolygon,{shape,point})
end function

public constant xb2CastRayCircle = define_c_func(box,"+b2CastRayCircle",{C_POINTER,C_POINTER},b2CastOutput)

public function b2CastRayCircle(atom shape,atom input)
	return c_func(xb2CastRayCircle,{shape,input})
end function

public constant xb2CastRayCapsule = define_c_func(box,"+b2CastRayCapsule",{C_POINTER,C_POINTER},b2CastOutput)

public function b2CastRayCapsule(atom shape,atom input)
	return c_func(xb2CastRayCapsule,{shape,input})
end function

public constant xb2CastRaySegment = define_c_func(box,"+b2CastRaySegment",{C_POINTER,C_POINTER,C_BOOL},b2CastOutput)

public function b2CastRaySegment(atom shape,atom input,atom oneSided)
	return c_func(xb2CastRaySegment,{shape,input,oneSided})
end function

public constant xb2CastRayPolygon = define_c_func(box,"+b2CastRayPolygon",{C_POINTER,C_POINTER},b2CastOutput)

public function b2CastRayPolygon(atom shape,atom input)
	return c_func(xb2CastRayPolygon,{shape,input})
end function

public constant xb2CastShapeCircle = define_c_func(box,"+b2CastShapeCircle",{C_POINTER,C_POINTER},b2CastOutput)

public function b2CastShapeCircle(atom shape,atom input)
	return c_func(xb2CastShapeCircle,{shape,input})
end function

public constant xb2CastShapeCapsule = define_c_func(box,"+b2CastShapeCapsule",{C_POINTER,C_POINTER},b2CastOutput)

public function b2CastShapeCapsule(atom shape,atom input)
	return c_func(xb2CastShapeCapsule,{shape,input})
end function

public constant xb2CastShapeSegment = define_c_func(box,"+b2CastShapeSegment",{C_POINTER,C_POINTER},b2CastOutput)

public function b2CastShapeSegment(atom shape,atom input)
	return c_func(xb2CastShapeSegment,{shape,input})
end function

public constant xb2CastShapePolygon = define_c_func(box,"+b2CastShapePolygon",{C_POINTER,C_POINTER},b2CastOutput)

public function b2CastShapePolygon(atom shape,atom input)
	return c_func(xb2CastShapePolygon,{shape,input})
end function

public constant b2Hull = define_c_struct({
	{b2Vec2,B2_MAX_POLYGON_VERTICES}, --points
	C_INT							  --count
})

public constant xb2ComputeHull = define_c_func(box,"+b2ComputeHull",{C_POINTER,C_INT},b2Hull)

public function b2ComputeHull(atom points,atom count)
	return c_func(xb2ComputeHull,{points,count})
end function

public constant xb2ValidateHull = define_c_func(box,"+b2ValidateHull",{C_POINTER},C_BOOL)

public function b2ValidateHull(atom hull)
	return c_func(xb2ValidateHull,{hull})
end function

public enum type b2ChainStatus
	b2_chainStatusSccess = 0,
	b2_chainStatusCornerTouch,
	b2_chainStatusOverlap
end type

public constant b2ChainData = define_c_struct({
	C_POINTER, --points (b2Vec2)
	C_INT	   --count
})

public constant b2ChainResult = define_c_struct({
	C_POINTER, --chains (b2ChainData)
	C_INT,    --chainCount
	C_INT     --status (b2ChainStatus)
})

public constant xb2ComputeChains = define_c_func(box,"+b2ComputeChains",{C_POINTER,C_INT,C_FLOAT},b2ChainResult)

public function b2ComputeChains(atom polygons,atom polygonCount,atom weldTolerance)
	return c_func(xb2ComputeChains,{polygons,polygonCount,weldTolerance})
end function

public constant xb2FreeChains = define_c_proc(box,"+b2FreeChains",{C_POINTER})

public procedure b2FreeChains(atom result)
	c_proc(xb2FreeChains,{result})
end procedure

public constant b2SegmentDistanceResult = define_c_struct({
	b2Vec2, --closest1
	b2Vec2, --closest2
	C_FLOAT, --fraction
	C_FLOAT, --fraction2
	C_FLOAT  --distanceSquared
})

public constant xb2ComputeSegmentDistance = define_c_func(box,"+b2ComputeSegmentDistance",{b2Vec2,b2Vec2,b2Vec2,b2Vec2},b2SegmentDistanceResult)

public function b2ComputeSegmentDistance(sequence p1,sequence q1,sequence p2,sequence q2)
	return c_func(xb2ComputeSegmentDistance,{p1,q1,p2,q2})
end function

public constant b2SimplexCache = define_c_struct({
	C_UINT16, --count
	{C_UINT8,3}, --indexA[3]
	{C_UINT8,3}  --indexB[3]
})

public constant b2_emptySimplexCache = 0

public constant b2DistanceInput = define_c_struct({
	b2ShapeProxy, --proxyA
	b2ShapeProxy, --proxyB
	b2Transform,  --transform
	C_BOOL		  --useRadii
})

public constant b2DistanceOutput = define_c_struct({
	b2Vec2, --pointA
	b2Vec2, --pointB
	b2Vec2, --normal
	C_FLOAT, --distance
	C_INT,   --iterations
	C_INT    --simplexCount
})

public constant b2SimplexVertex = define_c_struct({
	b2Vec2, --wA
	b2Vec2, --wB
	b2Vec2, --w
	C_FLOAT, --a
	C_INT,    --indexA
	C_INT   --indexB
})

public constant b2Simplex = define_c_struct({
	b2SimplexVertex, --v1
	b2SimplexVertex, --v2
	b2SimplexVertex, --v3
	C_INT			 --count
})

public constant xb2ComputeShapeDistance = define_c_func(box,"+b2ComputeShapeDistance",{C_POINTER,C_POINTER,C_POINTER,C_INT},b2DistanceOutput)

public function b2ComputeShapeDistance(atom input,atom cache,atom simplexes,atom simplexCapacity)
	return c_func(xb2ComputeShapeDistance,{input,cache,simplexes,simplexCapacity})
end function

public constant b2ShapeCastPairInput = define_c_struct({
	b2ShapeProxy, --proxyA
	b2ShapeProxy, --proxyB
	b2Transform,  --transform
	b2Vec2,       --translationB
	C_FLOAT,      --maxFraction
	C_BOOL	      --canEncroach
})

public constant xb2CastShape = define_c_func(box,"+b2CastShape",{C_POINTER},b2CastOutput)

public function b2CastShape(atom input)
	return c_func(xb2CastShape,{input})
end function

public constant xb2MakeProxy = define_c_func(box,"+b2MakeProxy",{C_POINTER,C_INT,C_FLOAT},b2ShapeProxy)

public function b2MakeProxy(atom points,atom count,atom radius)
	return c_func(xb2MakeProxy,{points,count,radius})
end function

public constant xb2MakeOffsetProxy = define_c_func(box,"+b2MakeOffsetProxy",{C_POINTER,C_INT,C_FLOAT,b2Vec2,b2Rot},b2ShapeProxy)

public function b2MakeOffsetProxy(atom points,atom count,atom radius,sequence pos,sequence rotation)
	return c_func(xb2MakeOffsetProxy,{points,count,radius,pos,rotation})
end function

public constant b2Sweep = define_c_struct({
	b2Vec2, --localCenter
	b2Vec2, --c1
	b2Vec2, --c2
	b2Rot,  --q1
	b2Rot   --q2
})

public constant xb2GetSweepTransform = define_c_func(box,"+b2GetSweepTransform",{C_POINTER,C_FLOAT},b2Transform)

public function b2GetSweepTransform(atom sweep,atom xtime)
	return c_func(xb2GetSweepTransform,{sweep,xtime})
end function

public constant b2TOIInput = define_c_struct({
	b2ShapeProxy, --proxyA
	b2ShapeProxy, --proxyB
	b2Sweep,	  --sweepA
	b2Sweep,	  --sweepB
	C_FLOAT		  --maxFraction
})

public enum type b2TOIState
	b2_toiStateUnknown = 0,
	b2_toiStateFailed,
	b2_toiStateOverlapped,
	b2_toiStateHit,
	b2_toiStateSeparated
end type

public constant b2TOIOutput = define_c_struct({
	C_INT, --state
	b2Vec2, --point
	b2Vec2, --normal
	C_FLOAT --fraction
})

public constant xb2ComputeTimeOfImpact = define_c_func(box,"+b2ComputeTimeOfImpact",{C_POINTER},b2TOIOutput)

public function b2ComputeTimeOfImpact(atom input)
	return c_func(xb2ComputeTimeOfImpact,{input})
end function

public constant b2ManifoldPoint = define_c_struct({
	b2Vec2, --anchorA
	b2Vec2, --anchorB
	C_FLOAT, --separation
	C_FLOAT, --normalImpulse
	C_FLOAT, --tangentImpulse
	C_FLOAT, --totalNormalImpulse
	C_FLOAT, --normalVelocity
	C_FLOAT, --baseSeparation
	C_UINT16, --id
	C_BOOL   --persisted
})

public constant b2Manifold = define_c_struct({
	b2Vec2, --normal
	C_FLOAT, --rollingImpulse
	{b2ManifoldPoint,2}, --points[2]
	C_INT				--pointCount
})

public constant b2LocalManifoldPoint = define_c_struct({
	b2Vec2, --point
	C_FLOAT, --separation
	C_UINT16 --id
})

public constant b2LocalManifold = define_c_struct({
	b2Vec2, --normal
	{b2LocalManifoldPoint,2}, --points[2]
	C_INT					  --pointCount
})

public constant xb2CollideCircles = define_c_func(box,"+b2CollideCircles",{C_POINTER,C_POINTER,b2Transform},b2LocalManifold)

public function b2CollideCircles(atom circleA,atom circleB,sequence xf)
	return c_func(xb2CollideCircles,{circleA,circleB,xf})
end function

public constant xb2CollideCapsuleAndCircle = define_c_func(box,"+b2CollideCapsuleAndCircle",{C_POINTER,C_POINTER,b2Transform},b2LocalManifold)

public function b2CollideCapsuleAndCircle(atom capsuleA,atom circleB,sequence xf)
	return c_func(xb2CollideCapsuleAndCircle,{capsuleA,circleB,xf})
end function

public constant xb2CollideSegmentAndCircle = define_c_func(box,"+b2CollideSegmentAndCircle",{C_POINTER,C_POINTER,b2Transform},b2LocalManifold)

public function b2CollideSegmentAndCircle(atom segmentA,atom circleB,sequence xf)
	return c_func(xb2CollideSegmentAndCircle,{segmentA,circleB,xf})
end function

public constant xb2CollidePolygonAndCircle = define_c_func(box,"+b2CollidePolygonAndCircle",{C_POINTER,C_POINTER,b2Transform},b2LocalManifold)

public function b2CollidePolygonAndCircle(atom polygonA,atom circleB,sequence xf)
	return c_func(xb2CollidePolygonAndCircle,{polygonA,circleB,xf})
end function

public constant xb2CollideCapsules = define_c_func(box,"+b2CollideCapsules",{C_POINTER,C_POINTER,b2Transform},b2LocalManifold)

public function b2CollideCapsules(atom capsuleA,atom capsuleB,sequence xf)
	return c_func(xb2CollideCapsules,{capsuleA,capsuleB,xf})
end function

public constant xb2CollideSegmentAndCapsule = define_c_func(box,"+b2CollideSegmentAndCapsule",{C_POINTER,C_POINTER,b2Transform},b2LocalManifold)

public function b2CollideSegmentAndCapsule(atom segmentA,atom capsuleB,sequence xf)
	return c_func(xb2CollideSegmentAndCapsule,{segmentA,capsuleB,xf})
end function

public constant xb2CollidePolygonAndCapsule = define_c_func(box,"+b2CollidePolygonAndCapsule",{C_POINTER,C_POINTER,b2Transform},b2LocalManifold)

public function b2CollidePolygonAndCapsule(atom polygonA,atom capsuleB,sequence xf)
	return c_func(xb2CollidePolygonAndCapsule,{polygonA,capsuleB,xf})
end function

public constant xb2CollidePolygons = define_c_func(box,"+b2CollidePolygons",{C_POINTER,C_POINTER,b2Transform},b2LocalManifold)

public function b2CollidePolygons(atom polygonA,atom polygonB,sequence xf)
	return c_func(xb2CollidePolygons,{polygonA,polygonB,xf})
end function

public constant xb2CollideSegmentAndPolygon = define_c_func(box,"+b2CollideSegmentAndPolygon",{C_POINTER,C_POINTER,b2Transform},b2LocalManifold)

public function b2CollideSegmentAndPolygon(atom segmentA,atom polygonB,sequence xf)
	return c_func(xb2CollideSegmentAndPolygon,{segmentA,polygonB,xf})
end function

public constant xb2CollideChainSegmentAndCircle = define_c_func(box,"+b2CollideChainSegmentAndCircle",{C_POINTER,C_POINTER,b2Transform},b2LocalManifold)

public function b2CollideChainSegmentAndCircle(atom segmentA,atom circleB,sequence xf)
	return c_func(xb2CollideChainSegmentAndCircle,{segmentA,circleB,xf})
end function

public constant xb2CollideChainSegmentAndCapsule = define_c_func(box,"+b2CollideChainSegmentAndCapsule",{C_POINTER,C_POINTER,b2Transform,C_POINTER},b2LocalManifold)

public function b2CollideChainSegmentAndCapsule(atom segmentA,atom capsuleB,sequence xf,atom cache)
	return c_func(xb2CollideChainSegmentAndCapsule,{segmentA,capsuleB,xf,cache})
end function

public constant xb2CollideChainSegmentAndPolygon = define_c_func(box,"+b2CollideChainSegmentAndPolygon",{C_POINTER,C_POINTER,b2Transform,C_POINTER},b2LocalManifold)

public function b2CollideChainSegmentAndPolygon(atom segmentA,atom polygonB,sequence xf,atom cache)
	return c_func(xb2CollideChainSegmentAndPolygon,{segmentA,polygonB,xf,cache})
end function

public constant b2TreeStats = define_c_struct({
	C_INT, --nodeVisits
	C_INT  --leafVisits
})

public constant xb2CreateDynamicTree = define_c_func(box,"+b2CreateDynamicTree",{C_INT},C_POINTER)

public function b2CreateDynamicTree(atom proxyCapacity)
	return c_func(xb2CreateDynamicTree,{proxyCapacity})
end function

public constant xb2DestroyDynamicTree = define_c_proc(box,"+b2DestroyDynamicTree",{C_POINTER})

public procedure b2DestroyDynamicTree(atom tree)
	c_proc(xb2DestroyDynamicTree,{tree})
end procedure

public constant xb2CreateTreeProxy = define_c_func(box,"+b2CreateTreeProxy",{C_POINTER,b2AABB,C_UINT64,C_UINT64},C_INT)

public function b2CreateTreeProxy(atom tree,sequence aabb,atom categoryBits,atom userData)
	return c_func(xb2CreateTreeProxy,{tree,aabb,categoryBits,userData})
end function

public constant xb2DestroyTreeProxy = define_c_proc(box,"+b2DestroyTreeProxy",{C_POINTER,C_INT})

public procedure b2DestroyTreeProxy(atom tree,atom proxyID)
	c_proc(xb2DestroyTreeProxy,{tree,proxyID})
end procedure

public constant xb2DynamicTree_MoveProxy = define_c_proc(box,"+b2DynamicTree_MoveProxy",{C_POINTER,C_INT,b2AABB})

public procedure b2DynamicTree_MoveProxy(atom tree,atom proxyID,sequence aabb)
	c_proc(xb2DynamicTree_MoveProxy,{tree,proxyID,aabb})
end procedure

public constant xb2DynamicTree_SetCategoryBits = define_c_proc(box,"+b2DynamicTree_SetCategoryBits",{C_POINTER,C_INT,C_UINT64})

public procedure b2DynamicTree_SetCategoryBits(atom tree,atom proxyID,atom categoryBits)
	c_proc(xb2DynamicTree_SetCategoryBits,{tree,proxyID,categoryBits})
end procedure

public constant xb2DynamicTree_GetCategoryBits = define_c_func(box,"+b2DynamicTree_GetCategoryBits",{C_POINTER,C_INT},C_UINT64)

public function b2DynamicTree_GetCategoryBits(atom tree,atom proxyID)
	return c_func(xb2DynamicTree_GetCategoryBits,{tree,proxyID})
end function

public constant xb2DynamicTree_OverlapAABB = define_c_func(box,"+b2DynamicTree_OverlapAABB",{C_POINTER,b2AABB,C_UINT64,C_POINTER,C_POINTER},b2TreeStats)

public function b2DynamicTree_OverlapAABB(atom tree,sequence aabb,atom maskBits,object cb,atom context)
	return c_func(xb2DynamicTree_OverlapAABB,{tree,aabb,maskBits,cb,context})
end function

public constant xb2DynamicTree_OverlapAABBAll = define_c_func(box,"+b2DynamicTree_OverlapAABBAll",{C_POINTER,b2AABB,C_POINTER,C_POINTER},b2TreeStats)

public function b2DynamicTree_OverlapAABBAll(atom tree,sequence aabb,object cb,atom context)
	return c_func(xb2DynamicTree_OverlapAABBAll,{tree,aabb,cb,context})
end function

public constant xb2DynamicTree_CastRay = define_c_func(box,"+b2DynamicTree_CastRay",{C_POINTER,C_POINTER,C_UINT64,C_POINTER,C_POINTER},b2TreeStats)

public function b2DynamicTree_CastRay(atom tree,atom input,atom maskBits,object cb,atom context)
	return c_func(xb2DynamicTree_CastRay,{tree,input,maskBits,cb,context})
end function

public constant b2BoxCastInput = define_c_struct({
	b2AABB, --box
	b2Vec2, --translation
	C_FLOAT --maxFraction
})

public constant xb2DynamicTree_CastBox = define_c_func(box,"+b2DynamicTree_CastBox",{C_POINTER,C_POINTER,C_UINT64,C_POINTER,C_POINTER},b2TreeStats)

public function b2DynamicTree_CastBox(atom tree,atom input,atom maskBits,object cb,atom context)
	return c_func(xb2DynamicTree_CastBox,{tree,input,maskBits,cb,context})
end function

public constant xb2DynamicTree_GetHeight = define_c_func(box,"+b2DynamicTree_GetHeight",{C_POINTER},C_INT)

public function b2DynamicTree_GetHeight(atom tree)
	return c_func(xb2DynamicTree_GetHeight,{tree})
end function

public constant xb2DynamicTree_GetAreaRatio = define_c_func(box,"+b2DynamicTree_GetAreaRatio",{C_POINTER},C_FLOAT)

public function b2DynamicTree_GetAreaRatio(atom tree)
	return c_func(xb2DynamicTree_GetAreaRatio,{tree})
end function

public constant xb2DynamicTree_GetRootBounds = define_c_func(box,"+b2DynamicTree_GetRootBounds",{C_POINTER},b2AABB)

public function b2DynamicTree_GetRootBounds(atom tree)
	return c_func(xb2DynamicTree_GetRootBounds,{tree})
end function

public constant xb2DynamicTree_GetProxyCount = define_c_func(box,"+b2DynamicTree_GetProxyCount",{C_POINTER},C_INT)

public function b2DynamicTree_GetProxyCount(atom tree)
	return c_func(xb2DynamicTree_GetProxyCount,{tree})
end function

public constant xb2DynamicTree_GetByteCount = define_c_func(box,"+b2DynamicTree_GetByteCount",{C_POINTER},C_SIZE_T)

public function b2DynamicTree_GetByteCount(atom tree)
	return c_func(xb2DynamicTree_GetByteCount,{tree})
end function

public constant xb2DynamicTree_GetUserData = define_c_func(box,"+b2DynamicTree_GetUserData",{C_POINTER,C_INT},C_UINT64)

public function b2DynamicTree_GetUserData(atom tree,atom proxyID)
	return c_func(xb2DynamicTree_GetUserData,{tree,proxyID})
end function

public constant xb2DynamicTree_GetProxyBounds = define_c_func(box,"+b2DynamicTree_GetProxyBounds",{C_POINTER,C_INT},b2AABB)

public function b2DynamicTree_GetProxyBounds(atom tree,atom proxyID)
	return c_func(xb2DynamicTree_GetProxyBounds,{tree,proxyID})
end function

public constant xb2DynamicTree_Validate = define_c_proc(box,"+b2DynamicTree_Validate",{C_POINTER})

public procedure b2DynamicTree_Validate(atom tree)
	c_proc(xb2DynamicTree_Validate,{tree})
end procedure

public constant b2PlaneResult = define_c_struct({
	b2Plane, --plane
	b2Vec2,  --point
	C_BOOL   --hit
})

public constant b2CollisionPlane = define_c_struct({
	b2Plane, --plane
	C_FLOAT, --pushLimit
	C_FLOAT, --push
	C_BOOL   --clipVelocity
})

public constant b2PlaneSolverResult = define_c_struct({
	b2Vec2, --delta
	C_INT   --iterationCount
})

public constant xb2SolvePlanes = define_c_func(box,"+b2SolvePlanes",{b2Vec2,C_POINTER,C_INT},b2PlaneSolverResult)

public function b2SolvePlanes(sequence targetDelta,atom planes,atom count)
	return c_func(xb2SolvePlanes,{targetDelta,planes,count})
end function

public constant xb2ClipVector = define_c_func(box,"+b2ClipVector",{b2Vec2,C_POINTER,C_INT},b2Vec2)

public function b2ClipVector(sequence vector,atom planes,atom count)
	return c_func(xb2ClipVector,{vector,planes,count})
end function

public constant B2_DEFAULT_CATEGORY_BITS = 1

public constant B2_DEFAULT_MASK_BITS = 18446744073709551615

public enum type b2TaskType
	b2_taskPairs = 0,
	b2_taskCollide,
	b2_taskTreeRebuild,
	b2_taskIslandSplit,
	b2_taskSolver,
	b2_taskFinalize,
	b2_taskContinous,
	b2_taskSensors,
	b2_taskTypeCount
end type

public constant b2Task = define_c_struct({
	C_POINTER, --fcn
	C_POINTER, --context
	C_INT,	   --type
	C_BOOL     --deferred
})

public constant b2TaskBatch = define_c_struct({
	C_POINTER, --tasks
	C_INT,	   --count
	C_POINTER, --jointTasks
	C_INT	   --joinCount
})

public constant b2RayResult = define_c_struct({
	C_POINTER, --shapeID
	b2Vec2,    --point
	b2Vec2,     --normal
	C_FLOAT,    --fraction
	C_INT,	    --nodeVisits
	C_INT,		 --leafVisits
	C_BOOL	     --hit
})

public constant b2Capacity = define_c_struct({
	C_INT, --staticShapeCount
	C_INT, --dynamicShapeCount
	C_INT, --staticBodyCount
	C_INT, --dynamicBodycount
	C_INT, --contactCount
	C_INT  --arenaByteCount
})

public constant b2WorldDef = define_c_struct({
	b2Vec2, --gravity
	C_FLOAT, --restitutionThreshold
	C_INT, --restitutionIterations
	C_BOOL, --enableRestitutionPropagation
	C_FLOAT, --hitEventThreshold
	C_FLOAT, --contactHertz
	C_FLOAT, --contactDampingRatio
	C_FLOAT, --contactSpeed
	C_FLOAT, --maximumLinearSpeed
	C_POINTER, --frictionCallback
	C_POINTER, --restitutionCallback
	C_BOOL, --enableSleep
	C_BOOL, --enableContinous
	C_INT,  --workerCount
	C_POINTER, --enqueuTask
	C_POINTER, --finishTask
	C_POINTER, --userTaskContext
	C_POINTER, --userData
	b2Capacity, --capacity
	C_INT      --internalValue
})

public constant xb2DefaultWorldDef = define_c_func(box,"+b2DefaultWorldDef",{},b2WorldDef)

public function b2DefaultWorldDef()
	return c_func(xb2DefaultWorldDef,{})
end function

public enum type b2BodyType
	b2_staticBody = 0,
	b2_kinematicBody = 1,
	b2_dynamicBody = 2,
	b2_bodyTypeCount
end type

public constant b2MotionLocks = define_c_struct({
	C_BOOL, --linearX
	C_BOOL, --linearY
	C_BOOL  --angularZ
})

public constant b2BodyDef = define_c_struct({
	C_INT, --type
	b2Vec2, --position
	b2Rot,  --rotation
	b2Vec2, --linearVelocity
	C_FLOAT, --angularVelocity
	C_FLOAT, --linearDamping
	C_FLOAT, --angularDamping
	C_FLOAT, --gravityScale
	C_FLOAT, --sleepThreshold
	C_FLOAT, --safetyFactor
	C_STRING, --name
	C_POINTER, --userData
	b2MotionLocks, --motionLocks
	C_BOOL, --enableSleep
	C_BOOL, --isAwake
	C_BOOL, --isBullet
	C_BOOL, --isEnabled
	C_BOOL, --allowFastRotation
	C_BOOL, --enableContactRecycling
	C_INT   --internalValue
})

public constant xb2DefaultBodyDef = define_c_func(box,"+b2DefaultBodyDef",{},b2BodyDef)

public function b2DefaultBodyDef()
	return c_func(xb2DefaultBodyDef,{})
end function

public constant b2Filter = define_c_struct({
	C_UINT64, --categoryBits
	C_UINT64, --maskBits
	C_INT     --groupIndex
})

public constant xb2DefaultFilter = define_c_func(box,"+b2DefaultFilter",{},b2Filter)

public function b2DefaultFilter()
	return c_func(xb2DefaultFilter,{})
end function

public constant b2QueryFilter = define_c_struct({
	C_UINT64, --categoryBits
	C_UINT64  --maskBits
})

public constant xb2DefaultQueryFilter = define_c_func(box,"+b2DefaultQueryFilter",{},b2QueryFilter)

public function b2DefaultQueryFilter()
	return c_func(xb2DefaultQueryFilter,{})
end function

public enum type b2ShapeType
	b2_circleShape = 0,
	b2_capsuleShape,
	b2_segmentShape,
	b2_polygonShape,
	b2_chainSegmentShape,
	b2_shapeTypeCount
end type

public constant b2SurfaceMaterial = define_c_struct({
	C_FLOAT, --friction
	C_FLOAT, --restitution
	C_FLOAT, --rollingResistance
	C_FLOAT, --tangentSpeed
	C_UINT64, --userMaterialId
	C_UINT32  --customColor
})

public constant xb2DefaultSurfaceMaterial = define_c_func(box,"+b2DefaultSurfaceMaterial",{},b2SurfaceMaterial)

public function b2DefaultSurfaceMaterial()
	return c_func(xb2DefaultSurfaceMaterial,{})
end function

public constant b2ShapeDef = define_c_struct({
	C_POINTER, --userDAta
	b2SurfaceMaterial, --material
	C_FLOAT, --density
	b2Filter, --filter
	C_BOOL,   --enableCustomFiltering
	C_BOOL,   --isSensor
	C_BOOL,   --enableSensorEvents
	C_BOOL,   --enableContactEvents
	C_BOOL,   --enableHitEvents
	C_BOOL,   --enablePreSolveEvents
	C_BOOL,   --invokeContactCreation
	C_BOOL,   --updateBodyMass
	C_INT     --internalValue
})

public constant xb2DefaultShapeDef = define_c_func(box,"+b2DefaultShapeDef",{},b2ShapeDef)

public function b2DefaultShapeDef()
	return c_func(xb2DefaultShapeDef,{})
end function

public constant b2ChainDef = define_c_struct({
	C_POINTER, --userData
	C_POINTER, --points
	C_INT,     --pointCount
	b2Vec2,    --ghost1
	b2Vec2,    --ghost2
	C_POINTER, --materials
	C_INT,     --materialCount
	b2Filter,  --filter
	C_BOOL,    --isLoop
	C_BOOL,    --enableSensorEvents
	C_INT     --internalValue
})

public constant xb2DefaultChainDef = define_c_func(box,"+b2DefaultChainDef",{},b2ChainDef)

public function b2DefaultChainDef()
	return c_func(xb2DefaultChainDef,{})
end function

public constant b2Profile = define_c_struct({
	C_FLOAT, --step
	C_FLOAT, --pairs
	C_FLOAT, --collide
	C_FLOAT, --solve
	C_FLOAT, --solverSetup
	C_FLOAT, --constraints
	C_FLOAT, --prepareConstraints
	C_FLOAT, --intergrateVelocities
	C_FLOAT, --warmSTart
	C_FLOAT, --solveImpulses
	C_FLOAT, --integratePositions
	C_FLOAT, --relaxImpulses
	C_FLOAT, --restitution
	C_FLOAT, --storeImpulses
	C_FLOAT, --splitIslands
	C_FLOAT, --transforms
	C_FLOAT, --sensorHits
	C_FLOAT, --jointEvents
	C_FLOAT, --hitEvents
	C_FLOAT, --refit
	C_FLOAT, --bullets
	C_FLOAT, --sleepIslands
	C_FLOAT  --sensors
})

public constant b2Counters = define_c_struct({
	C_SIZE_T, --byteCount
	C_INT, --bodyCount
	C_INT, --shapeCount
	C_INT, --contactCount
	C_INT, --jointCount
	C_INT, --islandCount
	C_INT, --stackUsed
	C_INT, --staticTreeHeight
	C_INT, --treeHeight
	C_INT, --taskCount
	C_INT, --enqueueCount
	{C_INT,24}, --colorCounts[24]
	C_INT,	   --awakeContactCount
	C_INT     --recycledContactCount
})

public enum type b2JointType
	b2_distanceJoint = 0,
	b2_filterJoint,
	b2_motorJoint,
	b2_moverJoint,
	b2_pogoJoint,
	b2_prismaticJoint,
	b2_revoluteJoint,
	b2_weldJoint,
	b2_wheelJoint
end type

public constant b2JointDef = define_c_struct({
	C_POINTER, --userData
	C_POINTER, --bodyIDA
	C_POINTER, --bodyIDB
	b2Transform, --localFrameA
	b2Transform, --localFrameB
	C_FLOAT,	 --forceThreshold
	C_FLOAT,	 --torqueThreshold
	C_FLOAT,	 --constraintHertz
	C_FLOAT,	 --constraintDampingRatio
	C_FLOAT,	 --drawScale
	C_BOOL		 --collideConnected
})

public constant b2DistanceJointDef = define_c_struct({
	b2JointDef, --base
	C_FLOAT,	--length
	C_BOOL,		--enableSpring
	C_FLOAT,	--lowerSpringForce
	C_FLOAT,	--upperSpringForce
	C_FLOAT,	--hertz
	C_FLOAT,	--dampingRatio
	C_BOOL,		--enableLimit
	C_FLOAT,	--minLength
	C_FLOAT,	--maxLength
	C_BOOL,		--enableMotor
	C_FLOAT,	--maxMotorForce
	C_FLOAT,	--motorSpeed
	C_INT		--internalValue
})

public constant xb2DefaultDistanceJointDef = define_c_func(box,"+b2DefaultDistanceJointDef",{},b2DistanceJointDef)

public function b2DefaultDistanceJointDef()
	return c_func(xb2DefaultDistanceJointDef,{})
end function

public constant b2FilterJointDef = define_c_struct({
	b2JointDef, --base
	C_INT		--internalValue
})

public constant xb2DefaultFilterJointDef = define_c_func(box,"+b2DefaultFilterJointDef",{},b2FilterJointDef)

public function b2DefaultFilterJointDef()
	return c_func(xb2DefaultFilterJointDef,{})
end function

public constant b2MotorJointDef = define_c_struct({
	b2JointDef, --base
	b2Vec2,	    --linearVelocity
	C_FLOAT,	--maxVelocityForce
	C_FLOAT,	--angularVelocity
	C_FLOAT,	--maxVelocityTorque
	C_FLOAT,	--linearHertz
	C_FLOAT,	--linearDampingRatio
	C_FLOAT,	--maxSpringForce
	C_FLOAT,	--angularHertz
	C_FLOAT,	--angularDampingRatio
	C_FLOAT,	--maxSpringTorque
	C_INT	   --internalValue
})

public constant xb2DefaultMotorJointDef = define_c_func(box,"+b2DefaultMotorJointDef",{},b2MotorJointDef)

public function b2DefaultMotorJointDef()
	return c_func(xb2DefaultMotorJointDef,{})
end function

public constant b2MoverJointDef = define_c_struct({
	b2JointDef, --base
	b2Vec2, 	--linearVelocity
	b2Vec2,		--maxVelocityForce
	C_INT		--internalValue
})

public constant xb2DefaultMoverJointDef = define_c_func(box,"+b2DefaultMoverJointDef",{},b2MoverJointDef)

public function b2DefaultMoverJointDef()
	return c_func(xb2DefaultMoverJointDef,{})
end function

public constant b2PogoJointDef = define_c_struct({
	b2JointDef, --base
	b2Vec2,		--normal
	C_FLOAT,	--hertz
	C_FLOAT,	--dampingRatio
	C_FLOAT,	--restLength
	C_FLOAT,	--maxTensionForce
	C_FLOAT,	--maxCompressionForce
	C_FLOAT,	--impulse
	C_FLOAT,	--velocity
	C_INT		--internalValue
})

public constant xb2DefaultPogoJointDef = define_c_func(box,"+b2DefaultPogoJointDef",{},b2PogoJointDef)

public function b2DefaultPogoJointDef()
	return c_func(xb2DefaultPogoJointDef,{})
end function

public constant b2PrismaticJointDef = define_c_struct({
	b2JointDef, --base
	C_BOOL,		--enableSpring
	C_FLOAT,	--hertz
	C_FLOAT,	--dampingRatio
	C_FLOAT,	--targetTranslation
	C_BOOL,		--enableLimit
	C_FLOAT,	--lowerTranslation
	C_FLOAT,	--upperTranslation
	C_BOOL,		--enableMotor
	C_FLOAT,	--maxMotorForce
	C_FLOAT,	--motorSpeed
	C_INT		--internalValue
})

public constant xb2DefaultPrismaticJointDef = define_c_func(box,"+b2DefaultPrismaticJointDef",{},b2PrismaticJointDef)

public function b2DefaultPrismaticJointDef()
	return c_func(xb2DefaultPrismaticJointDef,{})
end function

public constant b2RevoluteJointDef = define_c_struct({
	b2JointDef, --base
	C_FLOAT,	--targetAngle
	C_BOOL,		--enableSpring
	C_FLOAT,	--hertz
	C_FLOAT,	--dampingRatio
	C_BOOL,		--enableLimit
	C_FLOAT,	--lowerAngle
	C_FLOAT,	--upperAngle
	C_BOOL,		--enableMotor
	C_FLOAT,	--maxMotorTorque
	C_FLOAT,	--motorSpeed
	C_INT		--internalValue
})

public constant xb2DefaultRevoluteJointDef = define_c_func(box,"+b2DefaultRevoluteJointDef",{},b2RevoluteJointDef)

public function b2DefaultRevoluteJointDef()
	return c_func(xb2DefaultRevoluteJointDef,{})
end function

public constant b2WeldJointDef = define_c_struct({
	b2JointDef, --base
	C_FLOAT,	--linearHertz
	C_FLOAT,	--angularHertz
	C_FLOAT,	--linearDampingRatio
	C_FLOAT,	--angularDampingRatio
	C_INT		--internalValue
})

public constant xb2DefaultWeldJointDef = define_c_func(box,"+b2DefaultWeldJointDef",{},b2WeldJointDef)

public function b2DefaultWeldJointDef()
	return c_func(xb2DefaultWeldJointDef,{})
end function

public constant b2WheelJointDef = define_c_struct({
	b2JointDef, --base
	C_BOOL,		--enableSpring
	C_FLOAT,	--hertz
	C_FLOAT,	--dampingRatio
	C_BOOL,		--enableLimit
	C_FLOAT,	--lowerTranslation
	C_FLOAT,	--upperTranslation
	C_BOOL,		--enableMotor
	C_FLOAT,	--maxMotorTroque
	C_FLOAT,	--motorSpeed
	C_INT		--internalValue
})

public constant xb2DefaultWheelJointDef = define_c_func(box,"+b2DefaultWheelJointDef",{},b2WheelJointDef)

public function b2DefaultWheelJointDef()
	return c_func(xb2DefaultWheelJointDef,{})
end function

public constant b2ExplosionDef = define_c_struct({
	C_UINT64, --maskBits
	b2Vec2,	  --position
	C_FLOAT,  --radius
	C_FLOAT,  --falloff
	C_FLOAT   --impulsePerLength
})

public constant xb2DefaultExplosionDef = define_c_func(box,"+b2DefaultExplosionDef",{},b2ExplosionDef)

public function b2DefaultExplosionDef()
	return c_func(xb2DefaultExplosionDef,{})
end function

public constant b2SensorBeginTouchEvent = define_c_struct({
	C_POINTER, --sensorShapeID
	C_POINTER --visitorShapeID
})

public constant b2SensorEndTouchEvent = define_c_struct({
	C_POINTER, --sensorShapeID
	C_POINTER  --visitorShapeID
})

public constant b2SensorEvents = define_c_struct({
	C_POINTER, --beginEvents
	C_POINTER, --endEvents
	C_INT,	   --beginCount
	C_INT		--endCount
})

public constant b2ContactBeginTouchEvent = define_c_struct({
	C_POINTER, --shapeIdA
	C_POINTER, --shapeIDB
	C_POINTER  --contactID
})

public constant b2ContactEndTouchEvent = define_c_struct({
	C_POINTER, --shapeIDA
	C_POINTER, --shapeIDB
	C_POINTER  --contactID
})

public constant b2ContactHitEvent = define_c_struct({
	C_POINTER, --shapeIDA
	C_POINTER, --shapeIDB
	C_POINTER, --contactID
	b2Vec2,	   --point
	b2Vec2,	   --normal
	C_FLOAT    --approachSpeed
})

public constant b2ContactEvents = define_c_struct({
	C_POINTER, --beginEvents
	C_POINTER, --endEvents
	C_POINTER, --hitEvents
	C_INT,		--beginCount
	C_INT,	    --endCount
	C_INT		--hitCount
})

public constant b2BodyMoveEvent = define_c_struct({
	C_POINTER, --userData
	b2WorldTransform, --transform
	C_POINTER,		  --bodyID
	C_BOOL			--fellAsleep
})

public constant b2BodyEvents = define_c_struct({
	C_POINTER, --moveEvents
	C_INT		--moveCount
})

public constant b2JointEvent = define_c_struct({
	C_POINTER, --jointID
	C_POINTER  --userDAta
})

public constant b2JointEvents = define_c_struct({
	C_POINTER, --jointEvents
	C_INT	  --count
})

public constant b2ContactData = define_c_struct({
	C_POINTER, --contactID
	C_POINTER, --shapeIDA
	C_POINTER, --shapeIDB
	b2Manifold --manifold
})

public enum type b2HexColor
	b2_colorAliceBlue = 0xF0F8FF,
b2_colorAntiqueWhite = 0xFAEBD7,
b2_colorAqua = 0x00FFFF,
b2_colorAquamarine = 0x7FFFD4,
b2_colorAzure = 0xF0FFFF,
b2_colorBeige = 0xF5F5DC,
b2_colorBisque = 0xFFE4C4,
b2_colorBlack = 0x000000,
b2_colorBlanchedAlmond = 0xFFEBCD,
b2_colorBlue = 0x0000FF,
b2_colorBlueViolet = 0x8A2BE2,
b2_colorBrown = 0xA52A2A,
b2_colorBurlywood = 0xDEB887,
b2_colorCadetBlue = 0x5F9EA0,
b2_colorChartreuse = 0x7FFF00,
b2_colorChocolate = 0xD2691E,
b2_colorCoral = 0xFF7F50,
b2_colorCornflowerBlue = 0x6495ED,
b2_colorCornsilk = 0xFFF8DC,
b2_colorCrimson = 0xDC143C,
b2_colorCyan = 0x00FFFF,
b2_colorDarkBlue = 0x00008B,
b2_colorDarkCyan = 0x008B8B,
b2_colorDarkGoldenRod = 0xB8860B,
b2_colorDarkGray = 0xA9A9A9,
b2_colorDarkGreen = 0x006400,
b2_colorDarkKhaki = 0xBDB76B,
b2_colorDarkMagenta = 0x8B008B,
b2_colorDarkOliveGreen = 0x556B2F,
b2_colorDarkOrange = 0xFF8C00,
b2_colorDarkOrchid = 0x9932CC,
b2_colorDarkRed = 0x8B0000,
b2_colorDarkSalmon = 0xE9967A,
b2_colorDarkSeaGreen = 0x8FBC8F,
b2_colorDarkSlateBlue = 0x483D8B,
b2_colorDarkSlateGray = 0x2F4F4F,
b2_colorDarkTurquoise = 0x00CED1,
b2_colorDarkViolet = 0x9400D3,
b2_colorDeepPink = 0xFF1493,
b2_colorDeepSkyBlue = 0x00BFFF,
b2_colorDimGray = 0x696969,
b2_colorDodgerBlue = 0x1E90FF,
b2_colorFireBrick = 0xB22222,
b2_colorFloralWhite = 0xFFFAF0,
b2_colorForestGreen = 0x228B22,
b2_colorFuchsia = 0xFF00FF,
b2_colorGainsboro = 0xDCDCDC,
b2_colorGhostWhite = 0xF8F8FF,
b2_colorGold = 0xFFD700,
b2_colorGoldenRod = 0xDAA520,
b2_colorGray = 0x808080,
b2_colorGreen = 0x008000,
b2_colorGreenYellow = 0xADFF2F,
b2_colorHoneyDew = 0xF0FFF0,
b2_colorHotPink = 0xFF69B4,
b2_colorIndianRed = 0xCD5C5C,
b2_colorIndigo = 0x4B0082,
b2_colorIvory = 0xFFFFF0,
b2_colorKhaki = 0xF0E68C,
b2_colorLavender = 0xE6E6FA,
b2_colorLavenderBlush = 0xFFF0F5,
b2_colorLawnGreen = 0x7CFC00,
b2_colorLemonChiffon = 0xFFFACD,
b2_colorLightBlue = 0xADD8E6,
b2_colorLightCoral = 0xF08080,
b2_colorLightCyan = 0xE0FFFF,
b2_colorLightGoldenRodYellow = 0xFAFAD2,
b2_colorLightGray = 0xD3D3D3,
b2_colorLightGreen = 0x90EE90,
b2_colorLightPink = 0xFFB6C1,
b2_colorLightSalmon = 0xFFA07A,
b2_colorLightSeaGreen = 0x20B2AA,
b2_colorLightSkyBlue = 0x87CEFA,
b2_colorLightSlateGray = 0x778899,
b2_colorLightSteelBlue = 0xB0C4DE,
b2_colorLightYellow = 0xFFFFE0,
b2_colorLime = 0x00FF00,
b2_colorLimeGreen = 0x32CD32,
b2_colorLinen = 0xFAF0E6,
b2_colorMagenta = 0xFF00FF,
b2_colorMaroon = 0x800000,
b2_colorMediumAquaMarine = 0x66CDAA,
b2_colorMediumBlue = 0x0000CD,
b2_colorMediumOrchid = 0xBA55D3,
b2_colorMediumPurple = 0x9370DB,
b2_colorMediumSeaGreen = 0x3CB371,
b2_colorMediumSlateBlue = 0x7B68EE,
b2_colorMediumSpringGreen = 0x00FA9A,
b2_colorMediumTurquoise = 0x48D1CC,
b2_colorMediumVioletRed = 0xC71585,
b2_colorMidnightBlue = 0x191970,
b2_colorMintCream = 0xF5FFFA,
b2_colorMistyRose = 0xFFE4E1,
b2_colorMoccasin = 0xFFE4B5,
b2_colorNavajoWhite = 0xFFDEAD,
b2_colorNavy = 0x000080,
b2_colorOldLace = 0xFDF5E6,
b2_colorOlive = 0x808000,
b2_colorOliveDrab = 0x6B8E23,
b2_colorOrange = 0xFFA500,
b2_colorOrangeRed = 0xFF4500,
b2_colorOrchid = 0xDA70D6,
b2_colorPaleGoldenRod = 0xEEE8AA,
b2_colorPaleGreen = 0x98FB98,
b2_colorPaleTurquoise = 0xAFEEEE,
b2_colorPaleVioletRed = 0xDB7093,
b2_colorPapayaWhip = 0xFFEFD5,
b2_colorPeachPuff = 0xFFDAB9,
b2_colorPeru = 0xCD853F,
b2_colorPink = 0xFFC0CB,
b2_colorPlum = 0xDDA0DD,
b2_colorPowderBlue = 0xB0E0E6,
b2_colorPurple = 0x800080,
b2_colorRebeccaPurple = 0x663399,
b2_colorRed = 0xFF0000,
b2_colorRosyBrown = 0xBC8F8F,
b2_colorRoyalBlue = 0x4169E1,
b2_colorSaddleBrown = 0x8B4513,
b2_colorSalmon = 0xFA8072,
b2_colorSandyBrown = 0xF4A460,
b2_colorSeaGreen = 0x2E8B57,
b2_colorSeaShell = 0xFFF5EE,
b2_colorSienna = 0xA0522D,
b2_colorSilver = 0xC0C0C0,
b2_colorSkyBlue = 0x87CEEB,
b2_colorSlateBlue = 0x6A5ACD,
b2_colorSlateGray = 0x708090,
b2_colorSnow = 0xFFFAFA,
b2_colorSpringGreen = 0x00FF7F,
b2_colorSteelBlue = 0x4682B4,
b2_colorTan = 0xD2B48C,
b2_colorTeal = 0x008080,
b2_colorThistle = 0xD8BFD8,
b2_colorTomato = 0xFF6347,
b2_colorTurquoise = 0x40E0D0,
b2_colorViolet = 0xEE82EE,
b2_colorWheat = 0xF5DEB3,
b2_colorWhite = 0xFFFFFF,
b2_colorWhiteSmoke = 0xF5F5F5,
b2_colorYellow = 0xFFFF00,
b2_colorYellowGreen = 0x9ACD32,

b2_colorBox2DRed = 0xDC3132,
b2_colorBox2DBlue = 0x30AEBF,
b2_colorBox2DGreen = 0x8CC924,
b2_colorBox2DYellow = 0xFFEE8C
end type

public constant xb2GetGraphColor = define_c_func(box,"+b2GetGraphColor",{C_INT},C_INT)

public function b2GetGraphColor(atom index)
	return c_func(xb2GetGraphColor,{index})
end function

public constant b2DebugDraw = define_c_struct({
	C_POINTER, --DrawPolygonFcn
	C_POINTER, --DrawSolidPolygon
	C_POINTER, --DrawCircle
	C_POINTER, --DrawSolidCircle
	C_POINTER, --DrawSolidCapsule
	C_POINTER, --DrawLine
	C_POINTER, --DrawTransform
	C_POINTER, --DrawPoint
	C_POINTER, --DrawString
	C_POINTER, --DrawBounds
	b2AABB,    --drawingBounds
	C_FLOAT, --forceScale
	C_FLOAT, --jointScale
	C_BOOL, --drawContacts
	C_BOOL, --drawAnchorA
	C_BOOL, --drawShapes
	C_BOOL,	--drawChainNormals
	C_BOOL, --drawJoints
	C_BOOL, --drawJointExtras
	C_BOOL, --drawBounds
	C_BOOL, --drawMass
	C_BOOL, --drawGraphColors
	C_BOOL, --drawContactFeatures
	C_BOOL, --drawContactNormals
	C_BOOL, --drawContactForces
	C_BOOL, --drawFrictionForces
	C_BOOL, --drawIslands
	C_POINTER --context
})

public constant xb2DefaultDebugDraw = define_c_func(box,"+b2DefaultDebugDraw",{},b2DebugDraw)

public function b2DefaultDebugDraw()
	return c_func(xb2DefaultDebugDraw,{})
end function

public constant b2ReplayInfo = define_c_struct({
	C_INT, --frameCount
	C_INT, --workerCount
	C_FLOAT, --timeStep
	C_INT,  --subStepCount
	C_FLOAT, --lengthScale
	b2AABB  --bounds
})

public enum type b2ReplayQueryType
	b2_replayQueryOverlapAABB = 0,
	b2_replayQueryOverlapShape,
b2_replayQueryCastRay,
b2_replayQueryCastShape,
b2_replayQueryCollideMover,
b2_replayQueryCastRayClosest,
b2_replayQueryCastMover
end type

public constant b2ReplayQueryInfo = define_c_struct({
	C_INT, --type
	b2QueryFilter, --filter
	b2AABB,     --aabb
	b2Vec2,    --origin
	b2Vec2,    --translation
	C_INT     --hitCount
})

public constant b2ReplayQueryHit = define_c_struct({
	C_POINTER, --shapeID
	b2Vec2,    --point
	b2Vec2,   --normal
	C_FLOAT   --fraction
})

public constant xb2CreateWorld = define_c_func(box,"+b2CreateWorld",{C_POINTER},C_POINTER)

public function b2CreateWorld(atom def)
	return c_func(xb2CreateWorld,{def})
end function

public constant xb2DestroyWorld = define_c_proc(box,"+b2DestroyWorld",{C_POINTER})

public procedure b2DestroyWorld(atom worldID)
	c_proc(xb2DestroyWorld,{worldID})
end procedure

public constant xb2World_IsValid = define_c_func(box,"+b2World_IsValid",{C_POINTER},C_BOOL)

public function b2World_IsValid(atom id)
	return c_func(xb2World_IsValid,{id})
end function

public constant xb2World_Step = define_c_proc(box,"+b2World_Step",{C_POINTER,C_FLOAT,C_INT})

public procedure b2World_Step(atom worldID,atom timeStep,atom subStepCount)
	c_proc(xb2World_Step,{worldID,timeStep,subStepCount})
end procedure

public constant xb2World_BeginStep = define_c_func(box,"+b2World_BeginStep",{C_POINTER,C_FLOAT,C_INT},b2TaskBatch)

public function b2World_BeginStep(atom worldID,atom timeStep,atom subStepCount)
	return c_func(xb2World_BeginStep,{worldID,timeStep,subStepCount})
end function

public constant xb2World_ContinueStep = define_c_func(box,"+b2World_ContinueStep",{C_POINTER},b2TaskBatch)

public function b2World_ContinueStep(atom worldID)
	return c_func(xb2World_ContinueStep,{worldID})
end function

public constant xb2World_Draw = define_c_proc(box,"+b2World_Draw",{C_POINTER,C_POINTER})

public procedure b2World_Draw(atom worldID,atom draw)
	c_proc(xb2World_Draw,{worldID,draw})
end procedure

public constant xb2World_GetBounds = define_c_func(box,"+b2World_GetBounds",{C_POINTER},b2AABB)

public function b2World_GetBounds(atom worldID)
	return c_func(xb2World_GetBounds,{worldID})
end function

public constant xb2World_GetBodyEvents = define_c_func(box,"+b2World_GetBodyEvents",{C_POINTER},b2BodyEvents)

public function b2World_GetBodyEvents(atom worldID)
	return c_func(xb2World_GetBodyEvents,{worldID})
end function

public constant xb2World_GetSensorEvents = define_c_func(box,"+b2World_GetSensorEvents",{C_POINTER},b2SensorEvents)

public function b2World_GetSensorEvents(atom worldID)
	return c_func(xb2World_GetSensorEvents,{worldID})
end function

public constant xb2World_GetContactEvents = define_c_func(box,"+b2World_GetContactEvents",{C_POINTER},b2ContactEvents)

public function b2World_GetContactEvents(atom worldID)
	return c_func(xb2World_GetContactEvents,{worldID})
end function

public constant xb2World_GetJointEvents = define_c_func(box,"+b2World_GetJointEvents",{C_POINTER},b2JointEvents)

public function b2World_GetJointEvents(atom worldID)
	return c_func(xb2World_GetJointEvents,{worldID})
end function

public constant xb2World_OverlapAABB = define_c_func(box,"+b2World_OverlapAABB",{C_POINTER,b2Vec2,b2AABB,b2QueryFilter,C_POINTER,C_POINTER},b2TreeStats)

public function b2World_OverlapAABB(atom worldID,sequence origin,sequence aabb,sequence filter,object fcn,atom context)
	return c_func(xb2World_OverlapAABB,{worldID,origin,aabb,filter,fcn,context})
end function

public constant xb2World_OverlapShape = define_c_func(box,"+b2World_OverlapShape",{C_POINTER,b2Vec2,C_POINTER,b2QueryFilter,C_POINTER,C_POINTER},b2TreeStats)

public function b2World_OverlapShape(atom worldID,sequence origin,atom proxy,sequence filter,object fcn,atom context)
	return c_func(xb2World_OverlapShape,{worldID,origin,proxy,filter,fcn,context})
end function

public constant xb2World_CastRay = define_c_func(box,"+b2World_CastRay",{C_POINTER,b2Vec2,b2Vec2,b2QueryFilter,C_POINTER,C_POINTER},b2TreeStats)

public function b2World_CastRay(atom worldID,sequence origin,sequence translation,sequence filter,object fcn,atom context)
	return c_func(xb2World_CastRay,{worldID,origin,translation,filter,fcn,context})
end function

public constant xb2World_CastRayClosest = define_c_func(box,"+b2World_CastRayClosest",{C_POINTER,b2Vec2,b2Vec2,b2QueryFilter},b2RayResult)

public function b2World_CastRayClosest(atom worldID,sequence origin,sequence translation,sequence filter)
	return c_func(xb2World_CastRayClosest,{worldID,origin,translation,filter})
end function

public constant xb2World_CastShape = define_c_func(box,"+b2World_CastShape",{C_POINTER,b2Vec2,C_POINTER,b2Vec2,b2QueryFilter,C_POINTER,C_POINTER},b2TreeStats)

public function b2World_CastShape(atom worldID,sequence origin,atom proxy,sequence translation,sequence filter,object fcn,atom context)
	return c_func(xb2World_CastShape,{worldID,origin,proxy,translation,filter,fcn,context})
end function

public constant xb2World_CastMover = define_c_func(box,"+b2World_CastMover",{C_POINTER,b2Vec2,C_POINTER,b2Vec2,b2QueryFilter},C_FLOAT)

public function b2World_CastMover(atom worldID,sequence origin,atom mover,sequence translation,sequence filter)
	return c_func(xb2World_CastMover,{worldID,origin,mover,translation,filter})
end function

public constant xb2World_CollideMover = define_c_proc(box,"+b2World_CollideMover",{C_POINTER,b2Vec2,C_POINTER,b2QueryFilter,C_POINTER,C_POINTER})

public procedure b2World_CollideMover(atom worldID,sequence origin,atom mover,sequence filter,object fcn,atom context)
	c_proc(xb2World_CollideMover,{worldID,origin,mover,filter,fcn,context})
end procedure

public constant xb2World_EnableSleeping = define_c_proc(box,"+b2World_EnableSleeping",{C_POINTER,C_BOOL})

public procedure b2World_EnableSleeping(atom worldID,atom flag)
	c_proc(xb2World_EnableSleeping,{worldID,flag})
end procedure

public constant xb2World_IsSleepingEnabled = define_c_func(box,"+b2World_IsSleepingEnabled",{C_POINTER},C_BOOL)

public function b2World_IsSleepingEnabled(atom worldID)
	return c_func(xb2World_IsSleepingEnabled,{worldID})
end function

public constant xb2World_EnableContinuous = define_c_proc(box,"+b2World_EnableContinuous",{C_POINTER,C_BOOL})

public procedure b2World_EnableContinuous(atom worldID,atom flag)
	c_proc(xb2World_EnableContinuous,{worldID,flag})
end procedure

public constant xb2World_IsContinuousEnabled = define_c_func(box,"+b2World_IsContinuousEnabled",{C_POINTER},C_BOOL)

public function b2World_IsContinuousEnabled(atom worldID)
	return c_func(xb2World_IsContinuousEnabled,{worldID})
end function

public constant xb2World_SetRestitutionThreshold = define_c_proc(box,"+b2World_SetRestitutionThreshold",{C_POINTER,C_FLOAT})

public procedure b2World_SetRestitutionThreshold(atom worldID,atom val)
	c_proc(xb2World_SetRestitutionThreshold,{worldID,val})
end procedure

public constant xb2World_GetRestitutionThreshold = define_c_func(box,"+b2World_GetRestitutionThreshold",{C_POINTER},C_FLOAT)

public function b2World_GetRestitutionThreshold(atom worldID)
	return c_func(xb2World_GetRestitutionThreshold,{worldID})
end function

public constant xb2World_SetRestitutionIterations = define_c_proc(box,"+b2World_SetRestitutionIterations",{C_POINTER,C_INT})

public procedure b2World_SetRestitutionIterations(atom worldID,atom iterations)
	c_proc(xb2World_SetRestitutionIterations,{worldID,iterations})
end procedure

public constant xb2World_GetRestitutionIterations = define_c_func(box,"+b2World_GetRestitutionIterations",{C_POINTER},C_INT)

public function b2World_GetRestitutionIterations(atom worldID)
	return c_func(xb2World_GetRestitutionIterations,{worldID})
end function

public constant xb2World_EnableRestitutionPropagation = define_c_proc(box,"+b2World_EnableRestitutionPropagation",{C_POINTER,C_BOOL})

public procedure b2World_EnableRestitutionPropagation(atom worldID,atom flag)
	c_proc(xb2World_EnableRestitutionPropagation,{worldID,flag})
end procedure

public constant xb2World_IsRestitutionPropagationEnabled = define_c_func(box,"+b2World_IsRestitutionPropagationEnabled",{C_POINTER},C_BOOL)

public function b2World_IsRestitutionPropagationEnabled(atom worldID)
	return c_func(xb2World_IsRestitutionPropagationEnabled,{worldID})
end function

public constant xb2World_SetHitEventThreshold = define_c_proc(box,"+b2World_SetHitEventThreshold",{C_POINTER,C_FLOAT})

public procedure b2World_SetHitEventThreshold(atom worldID,atom val)
	c_proc(xb2World_SetHitEventThreshold,{worldID,val})
end procedure

public constant xb2World_GetHitEventThreshold = define_c_func(box,"+b2World_GetHitEventThreshold",{C_POINTER},C_FLOAT)

public function b2World_GetHitEventThreshold(atom worldID)
	return c_func(xb2World_GetHitEventThreshold,{worldID})
end function

public constant xb2World_SetCustomFilterCallback = define_c_proc(box,"+b2World_SetCustomFilterCallback",{C_POINTER,C_POINTER,C_POINTER})

public procedure b2World_SetCustomFilterCallback(atom worldID,object fcn,atom context)
	c_proc(xb2World_SetCustomFilterCallback,{worldID,fcn,context})
end procedure

public constant xb2World_SetPreSolveCallback = define_c_proc(box,"+b2World_SetPreSolveCallback",{C_POINTER,C_POINTER,C_POINTER,C_POINTER})

public procedure b2World_SetPreSolveCallback(atom worldID,object preSolve,object preCont,atom context)
	c_proc(xb2World_SetPreSolveCallback,{worldID,preSolve,preCont,context})
end procedure

public constant xb2World_SetGravity = define_c_proc(box,"+b2World_SetGravity",{C_POINTER,b2Vec2})

public procedure b2World_SetGravity(atom worldID,sequence gravity)
	c_proc(xb2World_SetGravity,{worldID,gravity})
end procedure

public constant xb2World_GetGravity = define_c_func(box,"+b2World_GetGravity",{C_POINTER},b2Vec2)

public function b2World_GetGravity(atom worldID)
	return c_func(xb2World_GetGravity,{worldID})
end function

public constant xb2World_Explode = define_c_proc(box,"+b2World_Explode",{C_POINTER,C_POINTER})

public procedure b2World_Explode(atom worldID,atom explosionDef)
	c_proc(xb2World_Explode,{worldID,explosionDef})
end procedure

public constant xb2World_SetContactTuning = define_c_proc(box,"+b2World_SetContactTuning",{C_POINTER,C_FLOAT,C_FLOAT,C_FLOAT})

public procedure b2World_SetContactTuning(atom worldID,atom hertz,atom dampingRatio,atom pushSpeed)
	c_proc(xb2World_SetContactTuning,{worldID,hertz,dampingRatio,pushSpeed})
end procedure

public constant xb2World_GetContactTuning = define_c_proc(box,"+b2World_GetContactTuning",{C_POINTER,C_POINTER,C_POINTER,C_POINTER})

public procedure b2World_GetContactTuning(atom worldID,atom hertz,atom dampingRatio,atom pushSpeed)
	c_proc(xb2World_GetContactTuning,{worldID,hertz,dampingRatio,pushSpeed})
end procedure

public constant xb2World_SetContactRecycleDistance = define_c_proc(box,"+b2World_SetContactRecycleDistance",{C_POINTER,C_FLOAT})

public procedure b2World_SetContactRecycleDistance(atom worldID,atom recycleDistance)
	c_proc(xb2World_SetContactRecycleDistance,{worldID,recycleDistance})
end procedure

public constant xb2World_GetContactRecycleDistance = define_c_func(box,"+b2World_GetContactRecycleDistance",{C_POINTER},C_FLOAT)

public function b2World_GetContactRecycleDistance(atom worldID)
	return c_func(xb2World_GetContactRecycleDistance,{worldID})
end function

public constant xb2World_SetMaxLinearSpeed = define_c_proc(box,"+b2World_SetMaxLinearSpeed",{C_POINTER,C_FLOAT})

public procedure b2World_SetMaxLinearSpeed(atom worldID,atom maximumLinearSpeed)
	c_proc(xb2World_SetMaxLinearSpeed,{worldID,maximumLinearSpeed})
end procedure

public constant xb2World_GetMaxLinearSpeed = define_c_func(box,"+b2World_GetMaxLinearSpeed",{C_POINTER},C_FLOAT)

public function b2World_GetMaxLinearSpeed(atom worldID)
	return c_func(xb2World_GetMaxLinearSpeed,{worldID})
end function

public constant xb2World_EnableWarmStarting = define_c_proc(box,"+b2World_EnableWarmStarting",{C_POINTER,C_BOOL})

public procedure b2World_EnableWarmStarting(atom worldID,atom flag)
	c_proc(xb2World_EnableWarmStarting,{worldID,flag})
end procedure

public constant xb2World_IsWarmStartingEnabled = define_c_func(box,"+b2World_IsWarmStartingEnabled",{C_POINTER},C_BOOL)

public function b2World_IsWarmStartingEnabled(atom worldID)
	return c_func(xb2World_IsWarmStartingEnabled,{worldID})
end function

public constant xb2World_EnableSSE2Fallback = define_c_proc(box,"+b2World_EnableSSE2Fallback",{C_POINTER,C_BOOL})

public procedure b2World_EnableSSE2Fallback(atom worldID,atom flag)
	c_proc(xb2World_EnableSSE2Fallback,{worldID,flag})
end procedure

public constant xb2World_GetAwakeBodyCount = define_c_func(box,"+b2World_GetAwakeBodyCount",{C_POINTER},C_INT)

public function b2World_GetAwakeBodyCount(atom worldID)
	return c_func(xb2World_GetAwakeBodyCount,{worldID})
end function

public constant xb2World_GetProfile = define_c_func(box,"+b2World_GetProfile",{C_POINTER},b2Profile)

public function b2World_GetProfile(atom worldID)
	return c_func(xb2World_GetProfile,{worldID})
end function

public constant xb2World_GetCounters = define_c_func(box,"+b2World_GetCounters",{C_POINTER},b2Counters)

public function b2World_GetCounters(atom worldID)
	return c_func(xb2World_GetCounters,{worldID})
end function

public constant xb2World_GetMaxCapacity = define_c_func(box,"+b2World_GetMaxCapacity",{C_POINTER},b2Capacity)

public function b2World_GetMaxCapacity(atom worldID)
	return c_func(xb2World_GetMaxCapacity,{worldID})
end function

public constant xb2World_SetUserData = define_c_proc(box,"+b2World_SetUserData",{C_POINTER,C_POINTER})

public procedure b2World_SetUserData(atom worldID,atom userData)
	c_proc(xb2World_SetUserData,{worldID,userData})
end procedure

public constant xb2World_GetUserData = define_c_func(box,"+b2World_GetUserData",{C_POINTER},C_POINTER)

public function b2World_GetUserData(atom worldID)
	return c_func(xb2World_GetUserData,{worldID})
end function

public constant xb2World_SetFrictionCallback = define_c_proc(box,"+b2World_SetFrictionCallback",{C_POINTER,C_POINTER})

public procedure b2World_SetFrictionCallback(atom worldID,object cb)
	c_proc(xb2World_SetFrictionCallback,{worldID,cb})
end procedure

public constant xb2World_SetRestitutionCallback = define_c_proc(box,"+b2World_SetRestitutionCallback",{C_POINTER,C_POINTER})

public procedure b2World_SetRestitutionCallback(atom worldID,object cb)
	c_proc(xb2World_SetRestitutionCallback,{worldID,cb})
end procedure

public constant xb2World_SetWorkerCount = define_c_proc(box,"+b2World_SetWorkerCount",{C_POINTER,C_INT})

public procedure b2World_SetWorkerCount(atom worldID,atom count)
	c_proc(xb2World_SetWorkerCount,{worldID,count})
end procedure

public constant xb2World_GetWorkerCount = define_c_func(box,"+b2World_GetWorkerCount",{C_POINTER},C_INT)

public function b2World_GetWorkerCount(atom worldID)
	return c_func(xb2World_GetWorkerCount,{worldID})
end function

public constant xb2World_DumpMemoryStats = define_c_proc(box,"+b2World_DumpMemoryStats",{C_POINTER})

public procedure b2World_DumpMemoryStats(atom worldID)
	c_proc(xb2World_DumpMemoryStats,{worldID})
end procedure

public constant xb2World_RebuildStaticTree = define_c_proc(box,"+b2World_RebuildStaticTree",{C_POINTER})

public procedure b2World_RebuildStaticTree(atom worldID)
	c_proc(xb2World_RebuildStaticTree,{worldID})
end procedure

public constant xb2World_GetStateHash = define_c_func(box,"+b2World_GetStateHash",{C_POINTER},C_UINT64)

public function b2World_GetStateHash(atom worldID)
	return c_func(xb2World_GetStateHash,{worldID})
end function

public constant xb2CreateRecording = define_c_func(box,"+b2CreateRecording",{C_INT},C_POINTER)

public function b2CreateRecording(atom byteCapacity)
	return c_func(xb2CreateRecording,{byteCapacity})
end function

public constant xb2DestroyRecording = define_c_proc(box,"+b2DestroyRecording",{C_POINTER})

public procedure b2DestroyRecording(atom recording)
	c_proc(xb2DestroyRecording,{recording})
end procedure

public constant xb2Recording_GetData = define_c_func(box,"+b2Recording_GetData",{C_POINTER},C_POINTER)

public function b2Recording_GetData(atom recording)
	return c_func(xb2Recording_GetData,{recording})
end function

public constant xb2Recording_GetSize = define_c_func(box,"+b2Recording_GetSize",{C_POINTER},C_INT)

public function b2Recording_GetSize(atom recording)
	return c_func(xb2Recording_GetSize,{recording})
end function

public constant xb2World_StartRecording = define_c_proc(box,"+b2World_StartRecording",{C_POINTER,C_POINTER})

public procedure b2World_StartRecording(atom worldID,atom recording)
	c_proc(xb2World_StartRecording,{worldID,recording})
end procedure

public constant xb2World_StopRecording = define_c_proc(box,"+b2World_StopRecording",{C_POINTER})

public procedure b2World_StopRecording(atom worldID)
	c_proc(xb2World_StopRecording,{worldID})
end procedure

public constant xb2Recording_SaveToFile = define_c_func(box,"+b2Recording_SaveToFile",{C_POINTER,C_STRING},C_BOOL)

public function b2Recording_SaveToFile(atom recording,sequence path)
	return c_func(xb2Recording_SaveToFile,{recording,path})
end function

public constant xb2CreateRecordingFromFile = define_c_func(box,"+b2CreateRecordingFromFile",{C_STRING},C_POINTER)

public function b2CreateRecordingFromFile(sequence path)
	return c_func(xb2CreateRecordingFromFile,{path})
end function

public constant xb2World_GetSnapshot = define_c_func(box,"+b2World_GetSnapshot",{C_POINTER,C_POINTER,C_INT},C_INT)

public function b2World_GetSnapshot(atom worldID,atom image,atom capacity)
	return c_func(xb2World_GetSnapshot,{worldID,image,capacity})
end function

public constant xb2World_RestoreFromSnapshot = define_c_func(box,"+b2World_RestoreFromSnapshot",{C_POINTER,C_POINTER,C_INT},C_BOOL)

public function b2World_RestoreFromSnapshot(atom worldID,atom image,atom size)
	return c_func(xb2World_RestoreFromSnapshot,{worldID,image,size})
end function

public constant xb2CreateWorldFromSnapshot = define_c_func(box,"+b2CreateWorldFromSnapshot",{C_POINTER,C_INT,C_INT},C_POINTER)

public function b2CreateWorldFromSnapshot(atom image,atom size,atom workerCount)
	return c_func(xb2CreateWorldFromSnapshot,{image,size,workerCount})
end function

public constant xb2CreateBody = define_c_func(box,"+b2CreateBody",{C_POINTER,C_POINTER},C_POINTER)

public function b2CreateBody(atom worldID,atom def)
	return c_func(xb2CreateBody,{worldID,def})
end function

public constant xb2DestroyBody = define_c_proc(box,"+b2DestroyBody",{C_POINTER})

public procedure b2DestroyBody(atom bodyID)
	c_proc(xb2DestroyBody,{bodyID})
end procedure

public constant xb2Body_IsValid = define_c_func(box,"+b2Body_IsValid",{C_POINTER},C_BOOL)

public function b2Body_IsValid(atom id)
	return c_func(xb2Body_IsValid,{id})
end function

public constant xb2Body_GetType = define_c_func(box,"+b2Body_GetType",{C_POINTER},C_INT)

public function b2Body_GetType(atom bodyID)
	return c_func(xb2Body_GetType,{bodyID})
end function

public constant xb2Body_SetType = define_c_proc(box,"+b2Body_SetType",{C_POINTER,C_INT})

public procedure b2Body_SetType(atom bodyID,b2BodyType xtype)
	c_proc(xb2Body_SetType,{bodyID,xtype})
end procedure

public constant xb2Body_SetName = define_c_proc(box,"+b2Body_SetName",{C_POINTER,C_STRING})

public procedure b2Body_SetName(atom bodyID,sequence name)
	c_proc(xb2Body_SetName,{bodyID,name})
end procedure

public constant xb2Body_GetName = define_c_func(box,"+b2Body_GetName",{C_POINTER},C_STRING)

public function b2Body_GetName(atom bodyID)
	return c_func(xb2Body_GetName,{bodyID})
end function

public constant xb2Body_SetUserData = define_c_proc(box,"+b2Body_SetUserData",{C_POINTER,C_POINTER})

public procedure b2Body_SetUserData(atom bodyID,atom userData)
	c_proc(xb2Body_SetUserData,{bodyID,userData})
end procedure

public constant xb2Body_GetUserData = define_c_func(box,"+b2Body_GetUserData",{C_POINTER},C_POINTER)

public function b2Body_GetUserData(atom bodyID)
	return c_func(xb2Body_GetUserData,{bodyID})
end function

public constant xb2Body_GetPosition = define_c_func(box,"+b2Body_GetPosition",{C_POINTER},b2Vec2)

public function b2Body_GetPosition(atom bodyID)
	return c_func(xb2Body_GetPosition,{bodyID})
end function

public constant xb2Body_GetRotation = define_c_func(box,"+b2Body_GetRotation",{C_POINTER},b2Rot)

public function b2Body_GetRotation(atom bodyID)
	return c_func(xb2Body_GetRotation,{bodyID})
end function

public constant xb2Body_GetTransform = define_c_func(box,"+b2Body_GetTransform",{C_POINTER},b2WorldTransform)

public function b2Body_GetTransform(atom bodyID)
	return c_func(xb2Body_GetTransform,{bodyID})
end function

public constant xb2Body_SetTransform = define_c_proc(box,"+b2Body_SetTransform",{C_POINTER,b2Vec2,b2Rot})

public procedure b2Body_SetTransform(atom bodyID,sequence pos,sequence rotation)
	c_proc(xb2Body_SetTransform,{bodyID,pos,rotation})
end procedure

public constant xb2Body_GetLocalPoint = define_c_func(box,"+b2Body_GetLocalPoint",{C_POINTER,b2Vec2},b2Vec2)

public function b2Body_GetLocalPoint(atom bodyID,sequence worldPoint)
	return c_func(xb2Body_GetLocalPoint,{bodyID,worldPoint})
end function

public constant xb2Body_GetWorldPoint = define_c_func(box,"+b2Body_GetWorldPoint",{C_POINTER,b2Vec2},b2Vec2)

public function b2Body_GetWorldPoint(atom bodyID,sequence localPoint)
	return c_func(xb2Body_GetWorldPoint,{bodyID,localPoint})
end function

public constant xb2Body_GetLocalVector = define_c_func(box,"+b2Body_GetLocalVector",{C_POINTER,b2Vec2},b2Vec2)

public function b2Body_GetLocalVector(atom bodyID,sequence worldVector)
	return c_func(xb2Body_GetLocalVector,{bodyID,worldVector})
end function

public constant xb2Body_GetWorldVector = define_c_func(box,"+b2Body_GetWorldVector",{C_POINTER,b2Vec2},b2Vec2)

public function b2Body_GetWorldVector(atom bodyID,sequence localVector)
	return c_func(xb2Body_GetWorldVector,{bodyID,localVector})
end function

public constant xb2Body_GetLinearVelocity = define_c_func(box,"+b2Body_GetLinearVelocity",{C_POINTER},b2Vec2)

public function b2Body_GetLinearVelocity(atom bodyID)
	return c_func(xb2Body_GetLinearVelocity,{bodyID})
end function

public constant xb2Body_GetAngularVelocity = define_c_func(box,"+b2Body_GetAngularVelocity",{C_POINTER},C_FLOAT)

public function b2Body_GetAngularVelocity(atom bodyID)
	return c_func(xb2Body_GetAngularVelocity,{bodyID})
end function

public constant xb2Body_SetLinearVelocity = define_c_proc(box,"+b2Body_SetLinearVelocity",{C_POINTER,b2Vec2})

public procedure b2Body_SetLinearVelocity(atom bodyID,sequence linearVelocity)
	c_proc(xb2Body_SetLinearVelocity,{bodyID,linearVelocity})
end procedure

public constant xb2Body_SetAngularVelocity = define_c_proc(box,"+b2Body_SetAngularVelocity",{C_POINTER,C_FLOAT})

public procedure b2Body_SetAngularVelocity(atom bodyID,atom angularVelocity)
	c_proc(xb2Body_SetAngularVelocity,{bodyID,angularVelocity})
end procedure

public constant xb2Body_SetTargetTransform = define_c_proc(box,"+b2Body_SetTargetTransform",{C_POINTER,b2WorldTransform,C_FLOAT,C_BOOL})

public procedure b2Body_SetTargetTransform(atom bodyID,sequence target,atom timeStep,atom wake)
	c_proc(xb2Body_SetTargetTransform,{bodyID,target,timeStep,wake})
end procedure

public constant xb2Body_GetLocalPointVelocity = define_c_func(box,"+b2Body_GetLocalPointVelocity",{C_POINTER,b2Vec2},b2Vec2)

public function b2Body_GetLocalPointVelocity(atom bodyID,sequence localPoint)
	return c_func(xb2Body_GetLocalPointVelocity,{bodyID,localPoint})
end function

public constant xb2Body_GetWorldPointVelocity = define_c_func(box,"+b2Body_GetWorldPointVelocity",{C_POINTER,b2Vec2},b2Vec2)

public function b2Body_GetWorldPointVelocity(atom bodyID,sequence worldPoint)
	return c_func(xb2Body_GetWorldPointVelocity,{bodyID,worldPoint})
end function

public constant xb2Body_ApplyForce = define_c_proc(box,"+b2Body_ApplyForce",{C_POINTER,b2Vec2,b2Vec2,C_BOOL})

public procedure b2Body_ApplyForce(atom bodyID,sequence force,sequence point,atom wake)
	c_proc(xb2Body_ApplyForce,{bodyID,force,point,wake})
end procedure

public constant xb2Body_ApplyForceToCenter = define_c_proc(box,"+b2Body_ApplyForceToCenter",{C_POINTER,b2Vec2,C_BOOL})

public procedure b2Body_ApplyForceToCenter(atom bodyID,sequence force,atom wake)
	c_proc(xb2Body_ApplyForceToCenter,{bodyID,force,wake})
end procedure

public constant xb2Body_ApplyTorque = define_c_proc(box,"+b2Body_ApplyTorque",{C_POINTER,C_FLOAT,C_BOOL})

public procedure b2Body_ApplyTorque(atom bodyID,atom torque,atom wake)
	c_proc(xb2Body_ApplyTorque,{bodyID,torque,wake})
end procedure

public constant xb2Body_ClearForces = define_c_proc(box,"+b2Body_ClearForces",{C_POINTER})

public procedure b2Body_ClearForces(atom bodyID)
	c_proc(xb2Body_ClearForces,{bodyID})
end procedure

public constant xb2Body_ApplyLinearImpulse = define_c_proc(box,"+b2Body_ApplyLinearImpulse",{C_POINTER,b2Vec2,b2Vec2,C_BOOL})

public procedure b2Body_ApplyLinearImpulse(atom bodyID,sequence impulse,sequence point,atom wake)
	c_proc(xb2Body_ApplyLinearImpulse,{bodyID,impulse,point,wake})
end procedure

public constant xb2Body_ApplyLinearImpulseToCenter = define_c_proc(box,"+b2Body_ApplyLinearImpulseToCenter",{C_POINTER,b2Vec2,C_BOOL})

public procedure b2Body_ApplyLinearImpulseToCenter(atom bodyID,sequence impulse,atom wake)
	c_proc(xb2Body_ApplyLinearImpulseToCenter,{bodyID,impulse,wake})
end procedure

public constant xb2Body_ApplyAngularImpulse = define_c_proc(box,"+b2Body_ApplyAngularImpulse",{C_POINTER,C_FLOAT,C_BOOL})

public procedure b2Body_ApplyAngularImpulse(atom bodyID,atom impulse,atom wake)
	c_proc(xb2Body_ApplyAngularImpulse,{bodyID,impulse,wake})
end procedure

public constant xb2Body_GetMass = define_c_func(box,"+b2Body_GetMass",{C_POINTER},C_FLOAT)

public function b2Body_GetMass(atom bodyID)
	return c_func(xb2Body_GetMass,{bodyID})
end function

public constant xb2Body_GetRotationalInertia = define_c_func(box,"+b2Body_GetRotationalInertia",{C_POINTER},C_FLOAT)

public function b2Body_GetRotationalInertia(atom bodyID)
	return c_func(xb2Body_GetRotationalInertia,{bodyID})
end function

public constant xb2Body_GetLocalCenter = define_c_func(box,"+b2Body_GetLocalCenter",{C_POINTER},b2Vec2)

public function b2Body_GetLocalCenter(atom bodyID)
	return c_func(xb2Body_GetLocalCenter,{bodyID})
end function

public constant xb2Body_GetWorldCenter = define_c_func(box,"+b2Body_GetWorldCenter",{C_POINTER},b2Vec2)

public function b2Body_GetWorldCenter(atom bodyID)
	return c_func(xb2Body_GetWorldCenter,{bodyID})
end function

public constant xb2Body_SetMassData = define_c_proc(box,"+b2Body_SetMassData",{C_POINTER,b2MassData})

public procedure b2Body_SetMassData(atom bodyID,sequence massData)
	c_proc(xb2Body_SetMassData,{bodyID,massData})
end procedure

public constant xb2Body_GetMassData = define_c_func(box,"+b2Body_GetMassData",{C_POINTER},b2MassData)

public function b2Body_GetMassData(atom bodyID)
	return c_func(xb2Body_GetMassData,{bodyID})
end function

public constant xb2Body_UpdateMassFromShapes = define_c_proc(box,"+b2Body_UpdateMassFromShapes",{C_POINTER})

public procedure b2Body_UpdateMassFromShapes(atom bodyID)
	c_proc(xb2Body_UpdateMassFromShapes,{bodyID})
end procedure

public constant xb2Body_SetLinearDamping = define_c_proc(box,"+b2Body_SetLinearDamping",{C_POINTER,C_FLOAT})

public procedure b2Body_SetLinearDamping(atom bodyID,atom linearDamping)
	c_proc(xb2Body_SetLinearDamping,{bodyID,linearDamping})
end procedure

public constant xb2Body_GetLinearDamping = define_c_func(box,"+b2Body_GetLinearDamping",{C_POINTER},C_FLOAT)

public function b2Body_GetLinearDamping(atom bodyID)
	return c_func(xb2Body_GetLinearDamping,{bodyID})
end function

public constant xb2Body_SetAngularDamping = define_c_proc(box,"+b2Body_SetAngularDamping",{C_POINTER,C_FLOAT})

public procedure b2Body_SetAngularDamping(atom bodyID,atom angularDamping)
	c_proc(xb2Body_SetAngularDamping,{bodyID,angularDamping})
end procedure

public constant xb2Body_GetAngularDamping = define_c_func(box,"+b2Body_GetAngularDamping",{C_POINTER},C_FLOAT)

public function b2Body_GetAngularDamping(atom bodyID)
	return c_func(xb2Body_GetAngularDamping,{bodyID})
end function

public constant xb2Body_SetGravityScale = define_c_proc(box,"+b2Body_SetGravityScale",{C_POINTER,C_FLOAT})

public procedure b2Body_SetGravityScale(atom bodyID,atom gravityScale)
	c_proc(xb2Body_SetGravityScale,{bodyID,gravityScale})
end procedure

public constant xb2Body_GetGravityScale = define_c_func(box,"+b2Body_GetGravityScale",{C_POINTER},C_FLOAT)

public function b2Body_GetGravityScale(atom bodyID)
	return c_func(xb2Body_GetGravityScale,{bodyID})
end function

public constant xb2Body_IsAwake = define_c_func(box,"+b2Body_IsAwake",{C_POINTER},C_BOOL)

public function b2Body_IsAwake(atom bodyID)
	return c_func(xb2Body_IsAwake,{bodyID})
end function

public constant xb2Body_SetAwake = define_c_proc(box,"+b2Body_SetAwake",{C_POINTER,C_BOOL})

public procedure b2Body_SetAwake(atom bodyID,atom wake)
	c_proc(xb2Body_SetAwake,{bodyID,wake})
end procedure

public constant xb2Body_WakeTouching = define_c_proc(box,"+b2Body_WakeTouching",{C_POINTER})

public procedure b2Body_WakeTouching(atom bodyID)
	c_proc(xb2Body_WakeTouching,{bodyID})
end procedure

public constant xb2Body_EnableSleeping = define_c_proc(box,"+b2Body_EnableSleeping",{C_POINTER,C_BOOL})

public procedure b2Body_EnableSleeping(atom bodyID,atom enableSleep)
	c_proc(xb2Body_EnableSleeping,{bodyID,enableSleep})
end procedure

public constant xb2Body_IsSleepingEnabled = define_c_func(box,"+b2Body_IsSleepingEnabled",{C_POINTER},C_BOOL)

public function b2Body_IsSleepingEnabled(atom bodyID)
	return c_func(xb2Body_IsSleepingEnabled,{bodyID})
end function

public constant xb2Body_SetSleepThreshold = define_c_proc(box,"+b2Body_SetSleepThreshold",{C_POINTER,C_FLOAT})

public procedure b2Body_SetSleepThreshold(atom bodyID,atom sleepThreshold)
	c_proc(xb2Body_SetSleepThreshold,{bodyID,sleepThreshold})
end procedure

public constant xb2Body_GetSleepThreshold = define_c_func(box,"+b2Body_GetSleepThreshold",{C_POINTER},C_FLOAT)

public function b2Body_GetSleepThreshold(atom bodyID)
	return c_func(xb2Body_GetSleepThreshold,{bodyID})
end function

public constant xb2Body_SetSafetyFactor = define_c_proc(box,"+b2Body_SetSafetyFactor",{C_POINTER,C_FLOAT})

public procedure b2Body_SetSafetyFactor(atom bodyID,atom safetyFactor)
	c_proc(xb2Body_SetSafetyFactor,{bodyID,safetyFactor})
end procedure

public constant xb2Body_GetSafetyFactor = define_c_func(box,"+b2Body_GetSafetyFactor",{C_POINTER},C_FLOAT)

public function b2Body_GetSafetyFactor(atom bodyID)
	return c_func(xb2Body_GetSafetyFactor,{bodyID})
end function

public constant xb2Body_IsEnabled = define_c_func(box,"+b2Body_IsEnabled",{C_POINTER},C_BOOL)

public function b2Body_IsEnabled(atom bodyID)
	return c_func(xb2Body_IsEnabled,{bodyID})
end function

public constant xb2Body_Disable = define_c_proc(box,"+b2Body_Disable",{C_POINTER})

public procedure b2Body_Disable(atom bodyID)
	c_proc(xb2Body_Disable,{bodyID})
end procedure

public constant xb2Body_Enable = define_c_proc(box,"+b2Body_Enable",{C_POINTER})

public procedure b2Body_Enable(atom bodyID)
	c_proc(xb2Body_Enable,{bodyID})
end procedure

public constant xb2Body_SetMotionLocks = define_c_proc(box,"+b2Body_SetMotionLocks",{C_POINTER,b2MotionLocks})

public procedure b2Body_SetMotionLocks(atom bodyID,sequence locks)
	c_proc(xb2Body_SetMotionLocks,{bodyID,locks})
end procedure

public constant xb2Body_GetMotionLocks = define_c_func(box,"+b2Body_GetMotionLocks",{C_POINTER},b2MotionLocks)

public function b2Body_GetMotionLocks(atom bodyID)
	return c_func(xb2Body_GetMotionLocks,{bodyID})
end function

public constant xb2Body_SetBullet = define_c_proc(box,"+b2Body_SetBullet",{C_POINTER,C_BOOL})

public procedure b2Body_SetBullet(atom bodyID,atom flag)
	c_proc(xb2Body_SetBullet,{bodyID,flag})
end procedure

public constant xb2Body_IsBullet = define_c_func(box,"+b2Body_IsBullet",{C_POINTER},C_BOOL)

public function b2Body_IsBullet(atom bodyID)
	return c_func(xb2Body_IsBullet,{bodyID})
end function

public constant xb2Body_EnableContactRecycling = define_c_proc(box,"+b2Body_EnableContactRecycling",{C_POINTER,C_BOOL})

public procedure b2Body_EnableContactRecycling(atom bodyID,atom flag)
	c_proc(xb2Body_EnableContactRecycling,{bodyID,flag})
end procedure

public constant xb2Body_IsContactRecyclingEnabled = define_c_func(box,"+b2Body_IsContactRecyclingEnabled",{C_POINTER},C_BOOL)

public function b2Body_IsContactRecyclingEnabled(atom bodyID)
	return c_func(xb2Body_IsContactRecyclingEnabled,{bodyID})
end function

public constant xb2Body_EnableContactEvents = define_c_proc(box,"+b2Body_EnableContactEvents",{C_POINTER,C_BOOL})

public procedure b2Body_EnableContactEvents(atom bodyID,atom flag)
	c_proc(xb2Body_EnableContactEvents,{bodyID,flag})
end procedure

public constant xb2Body_EnableHitEvents = define_c_proc(box,"+b2Body_EnableHitEvents",{C_POINTER,C_BOOL})

public procedure b2Body_EnableHitEvents(atom bodyID,atom flag)
	c_proc(xb2Body_EnableHitEvents,{bodyID,flag})
end procedure

public constant xb2Body_GetWorld = define_c_func(box,"+b2Body_GetWorld",{C_POINTER},C_POINTER)

public function b2Body_GetWorld(atom bodyID)
	return c_func(xb2Body_GetWorld,{bodyID})
end function

public constant xb2Body_GetShapeCount = define_c_func(box,"+b2Body_GetShapeCount",{C_POINTER},C_INT)

public function b2Body_GetShapeCount(atom bodyID)
	return c_func(xb2Body_GetShapeCount,{bodyID})
end function

public constant xb2Body_GetShapes = define_c_func(box,"+b2Body_GetShapes",{C_POINTER,C_POINTER,C_INT},C_INT)

public function b2Body_GetShapes(atom bodyID,atom shapeArray,atom capacity)
	return c_func(xb2Body_GetShapes,{bodyID,shapeArray,capacity})
end function

public constant xb2Body_GetJointCount = define_c_func(box,"+b2Body_GetJointCount",{C_POINTER},C_INT)

public function b2Body_GetJointCount(atom bodyID)
	return c_func(xb2Body_GetJointCount,{bodyID})
end function

public constant xb2Body_GetJoints = define_c_func(box,"+b2Body_GetJoints",{C_POINTER,C_POINTER,C_INT},C_INT)

public function b2Body_GetJoints(atom bodyID,atom jointArray,atom capacity)
	return c_func(xb2Body_GetJoints,{bodyID,jointArray,capacity})
end function

public constant xb2Body_GetContactCapacity = define_c_func(box,"+b2Body_GetContactCapacity",{C_POINTER},C_INT)

public function b2Body_GetContactCapacity(atom bodyID)
	return c_func(xb2Body_GetContactCapacity,{bodyID})
end function

public constant xb2Body_GetContactData = define_c_func(box,"+b2Body_GetContactData",{C_POINTER,C_POINTER,C_INT},C_INT)

public function b2Body_GetContactData(atom bodyID,atom contactData,atom capacity)
	return c_func(xb2Body_GetContactData,{bodyID,contactData,capacity})
end function

public constant xb2Body_ComputeBounds = define_c_func(box,"+b2Body_ComputeBounds",{C_POINTER},b2AABB)

public function b2Body_ComputeBounds(atom bodyID)
	return c_func(xb2Body_ComputeBounds,{bodyID})
end function

public constant xb2Body_GetMinExtent = define_c_func(box,"+b2Body_GetMinExtent",{C_POINTER},C_FLOAT)

public function b2Body_GetMinExtent(atom bodyID)
	return c_func(xb2Body_GetMinExtent,{bodyID})
end function

public constant xb2Body_GetMaxExtent = define_c_func(box,"+b2Body_GetMaxExtent",{C_POINTER},C_FLOAT)

public function b2Body_GetMaxExtent(atom bodyID)
	return c_func(xb2Body_GetMaxExtent,{bodyID})
end function

public constant xb2Body_GetMaxExtentFromOrigin = define_c_func(box,"+b2Body_GetMaxExtentFromOrigin",{C_POINTER},C_FLOAT)

public function b2Body_GetMaxExtentFromOrigin(atom bodyID)
	return c_func(xb2Body_GetMaxExtentFromOrigin,{bodyID})
end function

public constant xb2CreateCircleShape = define_c_func(box,"+b2CreateCircleShape",{C_POINTER,C_POINTER,C_POINTER},C_POINTER)

public function b2CreateCircleShape(atom bodyID,atom def,atom circle)
	return c_func(xb2CreateCircleShape,{bodyID,def,circle})
end function

public constant xb2CreateSegmentShape = define_c_func(box,"+b2CreateSegmentShape",{C_POINTER,C_POINTER,C_POINTER},C_POINTER)

public function b2CreateSegmentShape(atom bodyID,atom def,atom segment)
	return c_func(xb2CreateSegmentShape,{bodyID,def,segment})
end function

public constant xb2CreateChainSegmentShape = define_c_func(box,"+b2CreateChainSegmentShape",{C_POINTER,C_POINTER,C_POINTER},C_POINTER)

public function b2CreateChainSegmentShape(atom bodyID,atom def,atom chainSegment)
	return c_func(xb2CreateChainSegmentShape,{bodyID,def,chainSegment})
end function

public constant xb2CreateCapsuleShape = define_c_func(box,"+b2CreateCapsuleShape",{C_POINTER,C_POINTER,C_POINTER},C_POINTER)

public function b2CreateCapsuleShape(atom bodyID,atom def,atom capsule)
	return c_func(xb2CreateCapsuleShape,{bodyID,def,capsule})
end function

public constant xb2CreatePolygonShape = define_c_func(box,"+b2CreatePolygonShape",{C_POINTER,C_POINTER,C_POINTER},C_POINTER)

public function b2CreatePolygonShape(atom bodyID,atom def,atom polygon)
	return c_func(xb2CreatePolygonShape,{bodyID,def,polygon})
end function

public constant xb2DestroyShape = define_c_proc(box,"+b2DestroyShape",{C_POINTER,C_BOOL})

public procedure b2DestroyShape(atom shapeID,atom updateBodyMass)
	c_proc(xb2DestroyShape,{shapeID,updateBodyMass})
end procedure

public constant xb2Shape_IsValid = define_c_func(box,"+b2Shape_IsValid",{C_POINTER},C_BOOL)

public function b2Shape_IsValid(atom id)
	return c_func(xb2Shape_IsValid,{id})
end function

public constant xb2Shape_GetType = define_c_func(box,"+b2Shape_GetType",{C_POINTER},C_INT)

public function b2Shape_GetType(atom shapeID)
	return c_func(xb2Shape_GetType,{shapeID})
end function

public constant xb2Shape_GetBody = define_c_func(box,"+b2Shape_GetBody",{C_POINTER},C_POINTER)

public function b2Shape_GetBody(atom shapeID)
	return c_func(xb2Shape_GetBody,{shapeID})
end function

public constant xb2Shape_GetWorld = define_c_func(box,"+b2Shape_GetWorld",{C_POINTER},C_POINTER)

public function b2Shape_GetWorld(atom shapeID)
	return c_func(xb2Shape_GetWorld,{shapeID})
end function

public constant xb2Shape_IsSensor = define_c_func(box,"+b2Shape_IsSensor",{C_POINTER},C_BOOL)

public function b2Shape_IsSensor(atom shapeID)
	return c_func(xb2Shape_IsSensor,{shapeID})
end function

public constant xb2Shape_SetUserData = define_c_proc(box,"+b2Shape_SetUserData",{C_POINTER,C_POINTER})

public procedure b2Shape_SetUserData(atom shapeID,atom userData)
	c_proc(xb2Shape_SetUserData,{shapeID,userData})
end procedure

public constant xb2Shape_GetUserData = define_c_func(box,"+b2Shape_GetUserData",{C_POINTER},C_POINTER)

public function b2Shape_GetUserData(atom shapeID)
	return c_func(xb2Shape_GetUserData,{shapeID})
end function

public constant xb2Shape_SetDensity = define_c_proc(box,"+b2Shape_SetDensity",{C_POINTER,C_FLOAT,C_BOOL})

public procedure b2Shape_SetDensity(atom shapeID,atom density,atom updateBodyMass)
	c_proc(xb2Shape_SetDensity,{shapeID,density,updateBodyMass})
end procedure

public constant xb2Shape_GetDensity = define_c_func(box,"+b2Shape_GetDensity",{C_POINTER},C_FLOAT)

public function b2Shape_GetDensity(atom shapeID)
	return c_func(xb2Shape_GetDensity,{shapeID})
end function

public constant xb2Shape_SetFriction = define_c_proc(box,"+b2Shape_SetFriction",{C_POINTER,C_FLOAT})

public procedure b2Shape_SetFriction(atom shapeID,atom friction)
	c_proc(xb2Shape_SetFriction,{shapeID,friction})
end procedure

public constant xb2Shape_GetFriction = define_c_func(box,"+b2Shape_GetFriction",{C_POINTER},C_FLOAT)

public function b2Shape_GetFriction(atom shapeID)
	return c_func(xb2Shape_GetFriction,{shapeID})
end function

public constant xb2Shape_SetRestitution = define_c_proc(box,"+b2Shape_SetRestitution",{C_POINTER,C_FLOAT})

public procedure b2Shape_SetRestitution(atom shapeID,atom restitution)
	c_proc(xb2Shape_SetRestitution,{shapeID,restitution})
end procedure

public constant xb2Shape_GetRestitution = define_c_func(box,"+b2Shape_GetRestitution",{C_POINTER},C_FLOAT)

public function b2Shape_GetRestitution(atom shapeID)
	return c_func(xb2Shape_GetRestitution,{shapeID})
end function

public constant xb2Shape_SetUserMaterial = define_c_proc(box,"+b2Shape_SetUserMaterial",{C_POINTER,C_UINT64})

public procedure b2Shape_SetUserMaterial(atom shapeID,atom material)
	c_proc(xb2Shape_SetUserMaterial,{shapeID,material})
end procedure

public constant xb2Shape_GetUserMaterial = define_c_func(box,"+b2Shape_GetUserMaterial",{C_POINTER},C_UINT64)

public function b2Shape_GetUserMaterial(atom shapeID)
	return c_func(xb2Shape_GetUserMaterial,{shapeID})
end function

public constant xb2Shape_SetSurfaceMaterial = define_c_proc(box,"+b2Shape_SetSurfaceMaterial",{C_POINTER,C_POINTER})

public procedure b2Shape_SetSurfaceMaterial(atom shapeID,atom surfaceMaterial)
	c_proc(xb2Shape_SetSurfaceMaterial,{shapeID,surfaceMaterial})
end procedure

public constant xb2Shape_GetSurfaceMaterial = define_c_func(box,"+b2Shape_GetSurfaceMaterial",{C_POINTER},b2SurfaceMaterial)

public function b2Shape_GetSurfaceMaterial(atom shapeID)
	return c_func(xb2Shape_GetSurfaceMaterial,{shapeID})
end function

public constant xb2Shape_GetFilter = define_c_func(box,"+b2Shape_GetFilter",{C_POINTER},b2Filter)

public function b2Shape_GetFilter(atom shapeID)
	return c_func(xb2Shape_GetFilter,{shapeID})
end function

public constant xb2Shape_SetFilter = define_c_proc(box,"+b2Shape_SetFilter",{C_POINTER,b2Filter})

public procedure b2Shape_SetFilter(atom shapeID,sequence filter)
	c_proc(xb2Shape_SetFilter,{shapeID,filter})
end procedure

public constant xb2Shape_EnableSensorEvents = define_c_proc(box,"+b2Shape_EnableSensorEvents",{C_POINTER,C_BOOL})

public procedure b2Shape_EnableSensorEvents(atom shapeID,atom flag)
	c_proc(xb2Shape_EnableSensorEvents,{shapeID,flag})
end procedure

public constant xb2Shape_AreSensorEventsEnabled = define_c_func(box,"+b2Shape_AreSensorEventsEnabled",{C_POINTER},C_BOOL)

public function b2Shape_AreSensorEventsEnabled(atom shapeID)
	return c_func(xb2Shape_AreSensorEventsEnabled,{shapeID})
end function

public constant xb2Shape_EnableContactEvents = define_c_proc(box,"+b2Shape_EnableContactEvents",{C_POINTER,C_BOOL})

public procedure b2Shape_EnableContactEvents(atom shapeID,atom flag)
	c_proc(xb2Shape_EnableContactEvents,{shapeID,flag})
end procedure

public constant xb2Shape_AreContactEventsEnabled = define_c_func(box,"+b2Shape_AreContactEventsEnabled",{C_POINTER},C_BOOL)

public function b2Shape_AreContactEventsEnabled(atom shapeID)
	return c_func(xb2Shape_AreContactEventsEnabled,{shapeID})
end function

public constant xb2Shape_EnablePreSolveEvents = define_c_proc(box,"+b2Shape_EnablePreSolveEvents",{C_POINTER,C_BOOL})

public procedure b2Shape_EnablePreSolveEvents(atom shapeID,atom flag)
	c_proc(xb2Shape_EnablePreSolveEvents,{shapeID,flag})
end procedure

public constant xb2Shape_ArePreSolveEventsEnabled = define_c_func(box,"+b2Shape_ArePreSolveEventsEnabled",{C_POINTER},C_BOOL)

public function b2Shape_ArePreSolveEventsEnabled(atom shapeID)
	return c_func(xb2Shape_ArePreSolveEventsEnabled,{shapeID})
end function

public constant xb2Shape_EnableHitEvents = define_c_proc(box,"+b2Shape_EnableHitEvents",{C_POINTER,C_BOOL})

public procedure b2Shape_EnableHitEvents(atom shapeID,atom flag)
	c_proc(xb2Shape_EnableHitEvents,{shapeID,flag})
end procedure

public constant xb2Shape_AreHitEventsEnabled = define_c_func(box,"+b2Shape_AreHitEventsEnabled",{C_POINTER},C_BOOL)

public function b2Shape_AreHitEventsEnabled(atom shapeID)
	return c_func(xb2Shape_AreHitEventsEnabled,{shapeID})
end function

public constant xb2Shape_TestPoint = define_c_func(box,"+b2Shape_TestPoint",{C_POINTER,b2Vec2},C_BOOL)

public function b2Shape_TestPoint(atom shapeID,sequence point)
	return c_func(xb2Shape_TestPoint,{shapeID,point})
end function

public constant xb2Shape_CastRay = define_c_func(box,"+b2Shape_CastRay",{C_POINTER,b2Vec2,b2Vec2},b2WorldCastOutput)

public function b2Shape_CastRay(atom shapeID,sequence origin,sequence translation)
	return c_func(xb2Shape_CastRay,{shapeID,origin,translation})
end function

public constant xb2Shape_GetCircle = define_c_func(box,"+b2Shape_GetCircle",{C_POINTER},b2Circle)

public function b2Shape_GetCircle(atom shapeID)
	return c_func(xb2Shape_GetCircle,{shapeID})
end function

public constant xb2Shape_GetSegment = define_c_func(box,"+b2Shape_GetSegment",{C_POINTER},b2Segment)

public function b2Shape_GetSegment(atom shapeID)
	return c_func(xb2Shape_GetSegment,{shapeID})
end function

public constant xb2Shape_GetChainSegment = define_c_func(box,"+b2Shape_GetChainSegment",{C_POINTER},b2ChainSegment)

public function b2Shape_GetChainSegment(atom shapeID)
	return c_func(xb2Shape_GetChainSegment,{shapeID})
end function

public constant xb2Shape_GetCapsule = define_c_func(box,"+b2Shape_GetCapsule",{C_POINTER},b2Capsule)

public function b2Shape_GetCapsule(atom shapeID)
	return c_func(xb2Shape_GetCapsule,{shapeID})
end function

public constant xb2Shape_GetPolygon = define_c_func(box,"+b2Shape_GetPolygon",{C_POINTER},b2Polygon)

public function b2Shape_GetPolygon(atom shapeID)
	return c_func(xb2Shape_GetPolygon,{shapeID})
end function

public constant xb2Shape_SetCircle = define_c_proc(box,"+b2Shape_SetCircle",{C_POINTER,C_POINTER})

public procedure b2Shape_SetCircle(atom shapeID,atom circle)
	c_proc(xb2Shape_SetCircle,{shapeID,circle})
end procedure

public constant xb2Shape_SetCapsule = define_c_proc(box,"+b2Shape_SetCapsule",{C_POINTER,C_POINTER})

public procedure b2Shape_SetCapsule(atom shapeID,atom capsule)
	c_proc(xb2Shape_SetCapsule,{shapeID,capsule})
end procedure

public constant xb2Shape_SetSegment = define_c_proc(box,"+b2Shape_SetSegment",{C_POINTER,C_POINTER})

public procedure b2Shape_SetSegment(atom shapeID,atom segment)
	c_proc(xb2Shape_SetSegment,{shapeID,segment})
end procedure

public constant xb2Shape_SetPolygon = define_c_proc(box,"+b2Shape_SetPolygon",{C_POINTER,C_POINTER})

public procedure b2Shape_SetPolygon(atom shapeID,atom polygon)
	c_proc(xb2Shape_SetPolygon,{shapeID,polygon})
end procedure

public constant xb2Shape_SetChainSegment = define_c_proc(box,"+b2Shape_SetChainSegment",{C_POINTER,C_POINTER})

public procedure b2Shape_SetChainSegment(atom shapeID,atom chainSegment)
	c_proc(xb2Shape_SetChainSegment,{shapeID,chainSegment})
end procedure

public constant xb2Shape_GetParentChain = define_c_func(box,"+b2Shape_GetParentChain",{C_POINTER},C_POINTER)

public function b2Shape_GetParentChain(atom shapeID)
	return c_func(xb2Shape_GetParentChain,{shapeID})
end function

public constant xb2Shape_GetContactCapacity = define_c_func(box,"+b2Shape_GetContactCapacity",{C_POINTER},C_INT)

public function b2Shape_GetContactCapacity(atom shapeID)
	return c_func(xb2Shape_GetContactCapacity,{shapeID})
end function

public constant xb2Shape_GetContactData = define_c_func(box,"+b2Shape_GetContactData",{C_POINTER,C_POINTER,C_INT},C_INT)

public function b2Shape_GetContactData(atom shapeID,atom contactData,atom capacity)
	return c_func(xb2Shape_GetContactData,{shapeID,contactData,capacity})
end function

public constant xb2Shape_GetSensorCapacity = define_c_func(box,"+b2Shape_GetSensorCapacity",{C_POINTER},C_INT)

public function b2Shape_GetSensorCapacity(atom shapeID)
	return c_func(xb2Shape_GetSensorCapacity,{shapeID})
end function

public constant xb2Shape_GetSensorData = define_c_func(box,"+b2Shape_GetSensorData",{C_POINTER,C_POINTER,C_INT},C_INT)

public function b2Shape_GetSensorData(atom shapeID,atom visitorIDs,atom capacity)
	return c_func(xb2Shape_GetSensorData,{shapeID,visitorIDs,capacity})
end function

public constant xb2Shape_GetBounds = define_c_func(box,"+b2Shape_GetBounds",{C_POINTER},b2AABB)

public function b2Shape_GetBounds(atom shapeID)
	return c_func(xb2Shape_GetBounds,{shapeID})
end function

public constant xb2Shape_ComputeMassData = define_c_func(box,"+b2Shape_ComputeMassData",{C_POINTER},b2MassData)

public function b2Shape_ComputeMassData(atom shapeID)
	return c_func(xb2Shape_ComputeMassData,{shapeID})
end function

public constant xb2Shape_GetClosestPoint = define_c_func(box,"+b2Shape_GetClosestPoint",{C_POINTER,b2Vec2},b2Vec2)

public function b2Shape_GetClosestPoint(atom shapeID,sequence target)
	return c_func(xb2Shape_GetClosestPoint,{shapeID,target})
end function

public constant xb2Shape_ApplyWind = define_c_proc(box,"+b2Shape_ApplyWind",{C_POINTER,b2Vec2,C_FLOAT,C_FLOAT,C_BOOL})

public procedure b2Shape_ApplyWind(atom shapeID,sequence wind,atom drag,atom lift,atom wake)
	c_proc(xb2Shape_ApplyWind,{shapeID,wind,drag,lift,wake})
end procedure

public constant xb2CreateChain = define_c_func(box,"+b2CreateChain",{C_POINTER,C_POINTER},C_POINTER)

public function b2CreateChain(atom bodyID,atom def)
	return c_func(xb2CreateChain,{bodyID,def})
end function

public constant xb2DestroyChain = define_c_proc(box,"+b2DestroyChain",{C_POINTER})

public procedure b2DestroyChain(atom chainID)
	c_proc(xb2DestroyChain,{chainID})
end procedure

public constant xb2Chain_GetWorld = define_c_func(box,"+b2Chain_GetWorld",{C_POINTER},C_POINTER)

public function b2Chain_GetWorld(atom chainID)
	return c_func(xb2Chain_GetWorld,{chainID})
end function

public constant xb2Chain_GetSegmentCount = define_c_func(box,"+b2Chain_GetSegmentCount",{C_POINTER},C_INT)

public function b2Chain_GetSegmentCount(atom chainID)
	return c_func(xb2Chain_GetSegmentCount,{chainID})
end function

public constant xb2Chain_GetSegments = define_c_func(box,"+b2Chain_GetSegments",{C_POINTER,C_POINTER,C_INT},C_INT)

public function b2Chain_GetSegments(atom chainID,atom segmentArray,atom capacity)
	return c_func(xb2Chain_GetSegments,{chainID,segmentArray,capacity})
end function

public constant xb2Chain_SetAllSurfaceMaterials = define_c_proc(box,"+b2Chain_SetAllSurfaceMaterials",{C_POINTER,C_POINTER})

public procedure b2Chain_SetAllSurfaceMaterials(atom chainID,atom material)
	c_proc(xb2Chain_SetAllSurfaceMaterials,{chainID,material})
end procedure

public constant xb2Chain_SetSurfaceMaterial = define_c_proc(box,"+b2Chain_SetSurfaceMaterial",{C_POINTER,C_POINTER,C_INT})

public procedure b2Chain_SetSurfaceMaterial(atom chainID,atom material,atom segmentIndex)
	c_proc(xb2Chain_SetSurfaceMaterial,{chainID,material,segmentIndex})
end procedure

public constant xb2Chain_GetSurfaceMaterial = define_c_func(box,"+b2Chain_GetSurfaceMaterial",{C_POINTER,C_INT},b2SurfaceMaterial)

public function b2Chain_GetSurfaceMaterial(atom chainID,atom segmentIndex)
	return c_func(xb2Chain_GetSurfaceMaterial,{chainID,segmentIndex})
end function

public constant xb2Chain_IsValid = define_c_func(box,"+b2Chain_IsValid",{C_POINTER},C_BOOL)

public function b2Chain_IsValid(atom id)
	return c_func(xb2Chain_IsValid,{id})
end function

public constant xb2DestroyJoint = define_c_proc(box,"+b2DestroyJoint",{C_POINTER})

public procedure b2DestroyJoint(atom jointID)
	c_proc(xb2DestroyJoint,{jointID})
end procedure

public constant xb2Joint_IsValid = define_c_func(box,"+b2Joint_IsValid",{C_POINTER},C_BOOL)

public function b2Joint_IsValid(atom id)
	return c_func(xb2Joint_IsValid,{id})
end function

public constant xb2Joint_GetType = define_c_func(box,"+b2Joint_GetType",{C_POINTER},C_INT)

public function b2Joint_GetType(atom jointID)
	return c_func(xb2Joint_GetType,{jointID})
end function

public constant xb2Joint_GetBodyA = define_c_func(box,"+b2Joint_GetBodyA",{C_POINTER},C_POINTER)

public function b2Joint_GetBodyA(atom jointID)
	return c_func(xb2Joint_GetBodyA,{jointID})
end function

public constant xb2Joint_GetBodyB = define_c_func(box,"+b2Joint_GetBodyB",{C_POINTER},C_POINTER)

public function b2Joint_GetBodyB(atom jointID)
	return c_func(xb2Joint_GetBodyB,{jointID})
end function

public constant xb2Joint_GetWorld = define_c_func(box,"+b2Joint_GetWorld",{C_POINTER},C_POINTER)

public function b2Joint_GetWorld(atom jointID)
	return c_func(xb2Joint_GetWorld,{jointID})
end function

public constant xb2Joint_SetLocalFrameA = define_c_proc(box,"+b2Joint_SetLocalFrameA",{C_POINTER,b2Transform})

public procedure b2Joint_SetLocalFrameA(atom jointID,sequence localFrame)
	c_proc(xb2Joint_SetLocalFrameA,{jointID,localFrame})
end procedure

public constant xb2Joint_GetLocalFrameA = define_c_func(box,"+b2Joint_GetLocalFrameA",{C_POINTER},b2Transform)

public function b2Joint_GetLocalFrameA(atom jointID)
	return c_func(xb2Joint_GetLocalFrameA,{jointID})
end function

public constant xb2Joint_SetLocalFrameB = define_c_proc(box,"+b2Joint_SetLocalFrameB",{C_POINTER,b2Transform})

public procedure b2Joint_SetLocalFrameB(atom jointID,sequence localFrame)
	c_proc(xb2Joint_SetLocalFrameB,{jointID,localFrame})
end procedure

public constant xb2Joint_GetLocalFrameB = define_c_func(box,"+b2Joint_GetLocalFrameB",{C_POINTER},b2Transform)

public function b2Joint_GetLocalFrameB(atom jointID)
	return c_func(xb2Joint_GetLocalFrameB,{jointID})
end function

public constant xb2Joint_SetCollideConnected = define_c_proc(box,"+b2Joint_SetCollideConnected",{C_POINTER,C_BOOL})

public procedure b2Joint_SetCollideConnected(atom jointID,atom shouldCollide)
	c_proc(xb2Joint_SetCollideConnected,{jointID,shouldCollide})
end procedure

public constant xb2Joint_GetCollideConnected = define_c_func(box,"+b2Joint_GetCollideConnected",{C_POINTER},C_BOOL)

public function b2Joint_GetCollideConnected(atom jointID)
	return c_func(xb2Joint_GetCollideConnected,{jointID})
end function

public constant xb2Joint_SetUserData = define_c_proc(box,"+b2Joint_SetUserData",{C_POINTER,C_POINTER})

public procedure b2Joint_SetUserData(atom jointID,atom userData)
	c_proc(xb2Joint_SetUserData,{jointID,userData})
end procedure

public constant xb2Joint_GetUserData = define_c_func(box,"+b2Joint_GetUserData",{C_POINTER},C_POINTER)

public function b2Joint_GetUserData(atom jointID)
	return c_func(xb2Joint_GetUserData,{jointID})
end function

public constant xb2Joint_WakeBodies = define_c_proc(box,"+b2Joint_WakeBodies",{C_POINTER})

public procedure b2Joint_WakeBodies(atom jointID)
	c_proc(xb2Joint_WakeBodies,{jointID})
end procedure

public constant xb2Joint_GetConstraintForce = define_c_func(box,"+b2Joint_GetConstraintForce",{C_POINTER},b2Vec2)

public function b2Joint_GetConstraintForce(atom jointID)
	return c_func(xb2Joint_GetConstraintForce,{jointID})
end function

public constant xb2Joint_GetConstraintTorque = define_c_func(box,"+b2Joint_GetConstraintTorque",{C_POINTER},C_FLOAT)

public function b2Joint_GetConstraintTorque(atom jointID)
	return c_func(xb2Joint_GetConstraintTorque,{jointID})
end function

public constant xb2Joint_GetLinearSeparation = define_c_func(box,"+b2Joint_GetLinearSeparation",{C_POINTER},C_FLOAT)

public function b2Joint_GetLinearSeparation(atom jointID)
	return c_func(xb2Joint_GetLinearSeparation,{jointID})
end function

public constant xb2Joint_GetAngularSeparation = define_c_func(box,"+b2Joint_GetAngularSeparation",{C_POINTER},C_FLOAT)

public function b2Joint_GetAngularSeparation(atom jointID)
	return c_func(xb2Joint_GetAngularSeparation,{jointID})
end function

public constant xb2Joint_SetConstraintTuning = define_c_proc(box,"+b2Joint_SetConstraintTuning",{C_POINTER,C_FLOAT,C_FLOAT})

public procedure b2Joint_SetConstraintTuning(atom jointID,atom hertz,atom dampingRatio)
	c_proc(xb2Joint_SetConstraintTuning,{jointID,hertz,dampingRatio})
end procedure

public constant xb2Joint_GetConstraintTuning = define_c_proc(box,"+b2Joint_GetConstraintTuning",{C_POINTER,C_POINTER,C_POINTER})

public procedure b2Joint_GetConstraintTuning(atom jointID,atom hertz,atom dampingRatio)
	c_proc(xb2Joint_GetConstraintTuning,{jointID,hertz,dampingRatio})
end procedure

public constant xb2Joint_SetForceThreshold = define_c_proc(box,"+b2Joint_SetForceThreshold",{C_POINTER,C_FLOAT})

public procedure b2Joint_SetForceThreshold(atom jointID,atom threshold)
	c_proc(xb2Joint_SetForceThreshold,{jointID,threshold})
end procedure

public constant xb2Joint_GetForceThreshold = define_c_func(box,"+b2Joint_GetForceThreshold",{C_POINTER},C_FLOAT)

public function b2Joint_GetForceThreshold(atom jointID)
	return c_func(xb2Joint_GetForceThreshold,{jointID})
end function

public constant xb2Joint_SetTorqueThreshold = define_c_proc(box,"+b2Joint_SetTorqueThreshold",{C_POINTER,C_FLOAT})

public procedure b2Joint_SetTorqueThreshold(atom jointID,atom threshold)
	c_proc(xb2Joint_SetTorqueThreshold,{jointID,threshold})
end procedure

public constant xb2Joint_GetTorqueThreshold = define_c_func(box,"+b2Joint_GetTorqueThreshold",{C_POINTER},C_FLOAT)

public function b2Joint_GetTorqueThreshold(atom jointID)
	return c_func(xb2Joint_GetTorqueThreshold,{jointID})
end function

public constant xb2CreateDistanceJoint = define_c_func(box,"+b2CreateDistanceJoint",{C_POINTER,C_POINTER},C_POINTER)

public function b2CreateDistanceJoint(atom worldID,atom def)
	return c_func(xb2CreateDistanceJoint,{worldID,def})
end function

public constant xb2DistanceJoint_SetRestLength = define_c_proc(box,"+b2DistanceJoint_SetRestLength",{C_POINTER,C_FLOAT})

public procedure b2DistanceJoint_SetRestLength(atom jointID,atom len)
	c_proc(xb2DistanceJoint_SetRestLength,{jointID,len})
end procedure

public constant xb2DistanceJoint_GetRestLength = define_c_func(box,"+b2DistanceJoint_GetRestLength",{C_POINTER},C_FLOAT)

public function b2DistanceJoint_GetRestLength(atom jointID)
	return c_func(xb2DistanceJoint_GetRestLength,{jointID})
end function

public constant xb2DistanceJoint_EnableSpring = define_c_proc(box,"+b2DistanceJoint_EnableSpring",{C_POINTER,C_BOOL})

public procedure b2DistanceJoint_EnableSpring(atom jointID,atom enableSpring)
	c_proc(xb2DistanceJoint_EnableSpring,{jointID,enableSpring})
end procedure

public constant xb2DistanceJoint_IsSpringEnabled = define_c_func(box,"+b2DistanceJoint_IsSpringEnabled",{C_POINTER},C_BOOL)

public function b2DistanceJoint_IsSpringEnabled(atom jointID)
	return c_func(xb2DistanceJoint_IsSpringEnabled,{jointID})
end function

public constant xb2DistanceJoint_SetSpringForceRange = define_c_proc(box,"+b2DistanceJoint_SetSpringForceRange",{C_POINTER,C_FLOAT,C_FLOAT})

public procedure b2DistanceJoint_SetSpringForceRange(atom jointID,atom lowerForce,atom upperForce)
	c_proc(xb2DistanceJoint_SetSpringForceRange,{jointID,lowerForce,upperForce})
end procedure

public constant xb2DistanceJoint_GetSpringForceRange = define_c_proc(box,"+b2DistanceJoint_GetSpringForceRange",{C_POINTER,C_POINTER,C_POINTER})

public procedure b2DistanceJoint_GetSpringForceRange(atom jointID,atom lowerForce,atom upperForce)
	c_proc(xb2DistanceJoint_GetSpringForceRange,{jointID,lowerForce,upperForce})
end procedure

public constant xb2DistanceJoint_SetSpringHertz = define_c_proc(box,"+b2DistanceJoint_SetSpringHertz",{C_POINTER,C_FLOAT})

public procedure b2DistanceJoint_SetSpringHertz(atom jointID,atom hertz)
	c_proc(xb2DistanceJoint_SetSpringHertz,{jointID,hertz})
end procedure

public constant xb2DistanceJoint_SetSpringDampingRatio = define_c_proc(box,"+b2DistanceJoint_SetSpringDampingRatio",{C_POINTER,C_FLOAT})

public procedure b2DistanceJoint_SetSpringDampingRatio(atom jointID,atom dampingRatio)
	c_proc(xb2DistanceJoint_SetSpringDampingRatio,{jointID,dampingRatio})
end procedure

public constant xb2DistanceJoint_GetSpringHertz = define_c_func(box,"+b2DistanceJoint_GetSpringHertz",{C_POINTER},C_FLOAT)

public function b2DistanceJoint_GetSpringHertz(atom jointID)
	return c_func(xb2DistanceJoint_GetSpringHertz,{jointID})
end function

public constant xb2DistanceJoint_GetSpringDampingRatio = define_c_func(box,"+b2DistanceJoint_GetSpringDampingRatio",{C_POINTER},C_FLOAT)

public function b2DistanceJoint_GetSpringDampingRatio(atom jointID)
	return c_func(xb2DistanceJoint_GetSpringDampingRatio,{jointID})
end function

public constant xb2DistanceJoint_GetSpringForce = define_c_func(box,"+b2DistanceJoint_GetSpringForce",{C_POINTER},C_FLOAT)

public function b2DistanceJoint_GetSpringForce(atom jointID)
	return c_func(xb2DistanceJoint_GetSpringForce,{jointID})
end function

public constant xb2DistanceJoint_EnableLimit = define_c_proc(box,"+b2DistanceJoint_EnableLimit",{C_POINTER,C_BOOL})

public procedure b2DistanceJoint_EnableLimit(atom jointID,atom enableLimit)
	c_proc(xb2DistanceJoint_EnableLimit,{jointID,enableLimit})
end procedure

public constant xb2DistanceJoint_IsLimitEnabled = define_c_func(box,"+b2DistanceJoint_IsLimitEnabled",{C_POINTER},C_BOOL)

public function b2DistanceJoint_IsLimitEnabled(atom jointID)
	return c_func(xb2DistanceJoint_IsLimitEnabled,{jointID})
end function

public constant xb2DistanceJoint_SetLimits = define_c_proc(box,"+b2DistanceJoint_SetLimits",{C_POINTER,C_FLOAT,C_FLOAT})

public procedure b2DistanceJoint_SetLimits(atom jointID,atom minLen,atom maxLen)
	c_proc(xb2DistanceJoint_SetLimits,{jointID,minLen,maxLen})
end procedure

public constant xb2DistanceJoint_GetLowerLimit = define_c_func(box,"+b2DistanceJoint_GetLowerLimit",{C_POINTER},C_FLOAT)

public function b2DistanceJoint_GetLowerLimit(atom jointID)
	return c_func(xb2DistanceJoint_GetLowerLimit,{jointID})
end function

public constant xb2DistanceJoint_GetUpperLimit = define_c_func(box,"+b2DistanceJoint_GetUpperLimit",{C_POINTER},C_FLOAT)

public function b2DistanceJoint_GetUpperLimit(atom jointID)
	return c_func(xb2DistanceJoint_GetUpperLimit,{jointID})
end function

public constant xb2DistanceJoint_GetCurrentLength = define_c_func(box,"+b2DistanceJoint_GetCurrentLength",{C_POINTER},C_FLOAT)

public function b2DistanceJoint_GetCurrentLength(atom jointID)
	return c_func(xb2DistanceJoint_GetCurrentLength,{jointID})
end function

public constant xb2DistanceJoint_EnableMotor = define_c_proc(box,"+b2DistanceJoint_EnableMotor",{C_POINTER,C_BOOL})

public procedure b2DistanceJoint_EnableMotor(atom jointID,atom enableMotor)
	c_proc(xb2DistanceJoint_EnableMotor,{jointID,enableMotor})
end procedure

public constant xb2DistanceJoint_IsMotorEnabled = define_c_func(box,"+b2DistanceJoint_IsMotorEnabled",{C_POINTER},C_BOOL)

public function b2DistanceJoint_IsMotorEnabled(atom jointID)
	return c_func(xb2DistanceJoint_IsMotorEnabled,{jointID})
end function

public constant xb2DistanceJoint_SetTargetMotorSpeed = define_c_proc(box,"+b2DistanceJoint_SetTargetMotorSpeed",{C_POINTER,C_FLOAT})

public procedure b2DistanceJoint_SetTargetMotorSpeed(atom jointID,atom motorSpeed)
	c_proc(xb2DistanceJoint_SetTargetMotorSpeed,{jointID,motorSpeed})
end procedure

public constant xb2DistanceJoint_GetTargetMotorSpeed = define_c_func(box,"+b2DistanceJoint_GetTargetMotorSpeed",{C_POINTER},C_FLOAT)

public function b2DistanceJoint_GetTargetMotorSpeed(atom jointID)
	return c_func(xb2DistanceJoint_GetTargetMotorSpeed,{jointID})
end function

public constant xb2DistanceJoint_SetMaxMotorForce = define_c_proc(box,"+b2DistanceJoint_SetMaxMotorForce",{C_POINTER,C_FLOAT})

public procedure b2DistanceJoint_SetMaxMotorForce(atom jointID,atom force)
	c_proc(xb2DistanceJoint_SetMaxMotorForce,{jointID,force})
end procedure

public constant xb2DistanceJoint_GetMaxMotorForce = define_c_func(box,"+b2DistanceJoint_GetMaxMotorForce",{C_POINTER},C_FLOAT)

public function b2DistanceJoint_GetMaxMotorForce(atom jointID)
	return c_func(xb2DistanceJoint_GetMaxMotorForce,{jointID})
end function

public constant xb2DistanceJoint_GetCurrentMotorForce = define_c_func(box,"+b2DistanceJoint_GetCurrentMotorForce",{C_POINTER},C_FLOAT)

public function b2DistanceJoint_GetCurrentMotorForce(atom jointID)
	return c_func(xb2DistanceJoint_GetCurrentMotorForce,{jointID})
end function

public constant xb2CreateFilterJoint = define_c_func(box,"+b2CreateFilterJoint",{C_POINTER,C_POINTER},C_POINTER)

public function b2CreateFilterJoint(atom worldID,atom def)
	return c_func(xb2CreateFilterJoint,{worldID,def})
end function

public constant xb2CreateMotorJoint = define_c_func(box,"+b2CreateMotorJoint",{C_POINTER,C_POINTER},C_POINTER)

public function b2CreateMotorJoint(atom worldID,atom def)
	return c_func(xb2CreateMotorJoint,{worldID,def})
end function

public constant xb2MotorJoint_SetLinearVelocity = define_c_proc(box,"+b2MotorJoint_SetLinearVelocity",{C_POINTER,b2Vec2})

public procedure b2MotorJoint_SetLinearVelocity(atom jointID,sequence velocity)
	c_proc(xb2MotorJoint_SetLinearVelocity,{jointID,velocity})
end procedure

public constant xb2MotorJoint_GetLinearVelocity = define_c_func(box,"+b2MotorJoint_GetLinearVelocity",{C_POINTER},b2Vec2)

public function b2MotorJoint_GetLinearVelocity(atom jointID)
	return c_func(xb2MotorJoint_GetLinearVelocity,{jointID})
end function

public constant xb2MotorJoint_SetAngularVelocity = define_c_proc(box,"+b2MotorJoint_SetAngularVelocity",{C_POINTER,C_FLOAT})

public procedure b2MotorJoint_SetAngularVelocity(atom jointID,atom velocity)
	c_proc(xb2MotorJoint_SetAngularVelocity,{jointID,velocity})
end procedure

public constant xb2MotorJoint_GetAngularVelocity = define_c_func(box,"+b2MotorJoint_GetAngularVelocity",{C_POINTER},C_FLOAT)

public function b2MotorJoint_GetAngularVelocity(atom jointID)
	return c_func(xb2MotorJoint_GetAngularVelocity,{jointID})
end function

public constant xb2MotorJoint_SetMaxVelocityForce = define_c_proc(box,"+b2MotorJoint_SetMaxVelocityForce",{C_POINTER,C_FLOAT})

public procedure b2MotorJoint_SetMaxVelocityForce(atom jointID,atom maxForce)
	c_proc(xb2MotorJoint_SetMaxVelocityForce,{jointID,maxForce})
end procedure

public constant xb2MotorJoint_GetMaxVelocityForce = define_c_func(box,"+b2MotorJoint_GetMaxVelocityForce",{C_POINTER},C_FLOAT)

public function b2MotorJoint_GetMaxVelocityForce(atom jointID)
	return c_func(xb2MotorJoint_GetMaxVelocityForce,{jointID})
end function

public constant xb2MotorJoint_SetMaxVelocityTorque = define_c_proc(box,"+b2MotorJoint_SetMaxVelocityTorque",{C_POINTER,C_FLOAT})

public procedure b2MotorJoint_SetMaxVelocityTorque(atom jointID,atom maxTorque)
	c_proc(xb2MotorJoint_SetMaxVelocityTorque,{jointID,maxTorque})
end procedure

public constant xb2MotorJoint_GetMaxVelocityTorque = define_c_func(box,"+b2MotorJoint_GetMaxVelocityTorque",{C_POINTER},C_FLOAT)

public function b2MotorJoint_GetMaxVelocityTorque(atom jointID)
	return c_func(xb2MotorJoint_GetMaxVelocityTorque,{jointID})
end function

public constant xb2MotorJoint_SetLinearHertz = define_c_proc(box,"+b2MotorJoint_SetLinearHertz",{C_POINTER,C_FLOAT})

public procedure b2MotorJoint_SetLinearHertz(atom jointID,atom hertz)
	c_proc(xb2MotorJoint_SetLinearHertz,{jointID,hertz})
end procedure

public constant xb2MotorJoint_GetLinearHertz = define_c_func(box,"+b2MotorJoint_GetLinearHertz",{C_POINTER},C_FLOAT)

public function b2MotorJoint_GetLinearHertz(atom jointID)
	return c_func(xb2MotorJoint_GetLinearHertz,{jointID})
end function

public constant xb2MotorJoint_SetLinearDampingRatio = define_c_proc(box,"+b2MotorJoint_SetLinearDampingRatio",{C_POINTER,C_FLOAT})

public procedure b2MotorJoint_SetLinearDampingRatio(atom jointID,atom damping)
	c_proc(xb2MotorJoint_SetLinearDampingRatio,{jointID,damping})
end procedure

public constant xb2MotorJoint_GetLinearDampingRatio = define_c_func(box,"+b2MotorJoint_GetLinearDampingRatio",{C_POINTER},C_FLOAT)

public function b2MotorJoint_GetLinearDampingRatio(atom jointID)
	return c_func(xb2MotorJoint_GetLinearDampingRatio,{jointID})
end function

public constant xb2MotorJoint_SetAngularHertz = define_c_proc(box,"+b2MotorJoint_SetAngularHertz",{C_POINTER,C_FLOAT})

public procedure b2MotorJoint_SetAngularHertz(atom jointID,atom hertz)
	c_proc(xb2MotorJoint_SetAngularHertz,{jointID,hertz})
end procedure

public constant xb2MotorJoint_GetAngularHertz = define_c_func(box,"+b2MotorJoint_GetAngularHertz",{C_POINTER},C_FLOAT)

public function b2MotorJoint_GetAngularHertz(atom jointID)
	return c_func(xb2MotorJoint_GetAngularHertz,{jointID})
end function

public constant xb2MotorJoint_SetAngularDampingRatio = define_c_proc(box,"+b2MotorJoint_SetAngularDampingRatio",{C_POINTER,C_FLOAT})

public procedure b2MotorJoint_SetAngularDampingRatio(atom jointID,atom damping)
	c_proc(xb2MotorJoint_SetAngularDampingRatio,{jointID,damping})
end procedure

public constant xb2MotorJoint_GetAngularDampingRatio = define_c_func(box,"+b2MotorJoint_GetAngularDampingRatio",{C_POINTER},C_FLOAT)

public function b2MotorJoint_GetAngularDampingRatio(atom jointID)
	return c_func(xb2MotorJoint_GetAngularDampingRatio,{jointID})
end function

public constant xb2MotorJoint_SetMaxSpringForce = define_c_proc(box,"+b2MotorJoint_SetMaxSpringForce",{C_POINTER,C_FLOAT})

public procedure b2MotorJoint_SetMaxSpringForce(atom jointID,atom maxForce)
	c_proc(xb2MotorJoint_SetMaxSpringForce,{jointID,maxForce})
end procedure

public constant xb2MotorJoint_GetMaxSpringForce = define_c_func(box,"+b2MotorJoint_GetMaxSpringForce",{C_POINTER},C_FLOAT)

public function b2MotorJoint_GetMaxSpringForce(atom jointID)
	return c_func(xb2MotorJoint_GetMaxSpringForce,{jointID})
end function

public constant xb2MotorJoint_SetMaxSpringTorque = define_c_proc(box,"+b2MotorJoint_SetMaxSpringTorque",{C_POINTER,C_FLOAT})

public procedure b2MotorJoint_SetMaxSpringTorque(atom jointID,atom maxTorque)
	c_proc(xb2MotorJoint_SetMaxSpringTorque,{jointID,maxTorque})
end procedure

public constant xb2MotorJoint_GetMaxSpringTorque = define_c_func(box,"+b2MotorJoint_GetMaxSpringTorque",{C_POINTER},C_FLOAT)

public function b2MotorJoint_GetMaxSpringTorque(atom jointID)
	return c_func(xb2MotorJoint_GetMaxSpringTorque,{jointID})
end function

public constant xb2CreateMoverJoint = define_c_func(box,"+b2CreateMoverJoint",{C_POINTER,C_POINTER},C_POINTER)

public function b2CreateMoverJoint(atom worldID,atom def)
	return c_func(xb2CreateMoverJoint,{worldID,def})
end function

public constant xb2MoverJoint_SetLinearVelocity = define_c_proc(box,"+b2MoverJoint_SetLinearVelocity",{C_POINTER,b2Vec2})

public procedure b2MoverJoint_SetLinearVelocity(atom jointID,sequence velocity)
	c_proc(xb2MoverJoint_SetLinearVelocity,{jointID,velocity})
end procedure

public constant xb2MoverJoint_GetLinearVelocity = define_c_func(box,"+b2MoverJoint_GetLinearVelocity",{C_POINTER},b2Vec2)

public function b2MoverJoint_GetLinearVelocity(atom jointID)
	return c_func(xb2MoverJoint_GetLinearVelocity,{jointID})
end function

public constant xb2MoverJoint_SetMaxVelocityForce = define_c_proc(box,"+b2MoverJoint_SetMaxVelocityForce",{C_POINTER,b2Vec2})

public procedure b2MoverJoint_SetMaxVelocityForce(atom jointID,sequence maxForce)
	c_proc(xb2MoverJoint_SetMaxVelocityForce,{jointID,maxForce})
end procedure

public constant xb2MoverJoint_GetMaxVelocityForce = define_c_func(box,"+b2MoverJoint_GetMaxVelocityForce",{C_POINTER},b2Vec2)

public function b2MoverJoint_GetMaxVelocityForce(atom jointID)
	return c_func(xb2MoverJoint_GetMaxVelocityForce,{jointID})
end function

public constant xb2CreatePogoJoint = define_c_func(box,"+b2CreatePogoJoint",{C_POINTER,C_POINTER},C_POINTER)

public function b2CreatePogoJoint(atom worldID,atom def)
	return c_func(xb2CreatePogoJoint,{worldID,def})
end function

public constant xb2PogoJoint_SetRestLength = define_c_proc(box,"+b2PogoJoint_SetRestLength",{C_POINTER,C_FLOAT})

public procedure b2PogoJoint_SetRestLength(atom jointID,atom len)
	c_proc(xb2PogoJoint_SetRestLength,{jointID,len})
end procedure

public constant xb2PogoJoint_GetRestLength = define_c_func(box,"+b2PogoJoint_GetRestLength",{C_POINTER},C_FLOAT)

public function b2PogoJoint_GetRestLength(atom jointID)
	return c_func(xb2PogoJoint_GetRestLength,{jointID})
end function

public constant xb2PogoJoint_SetSpringHertz = define_c_proc(box,"+b2PogoJoint_SetSpringHertz",{C_POINTER,C_FLOAT})

public procedure b2PogoJoint_SetSpringHertz(atom jointID,atom hertz)
	c_proc(xb2PogoJoint_SetSpringHertz,{jointID,hertz})
end procedure

public constant xb2PogoJoint_GetSpringHertz = define_c_func(box,"+b2PogoJoint_GetSpringHertz",{C_POINTER},C_FLOAT)

public function b2PogoJoint_GetSpringHertz(atom jointID)
	return c_func(xb2PogoJoint_GetSpringHertz,{jointID})
end function

public constant xb2PogoJoint_SetSpringDampingRatio = define_c_proc(box,"+b2PogoJoint_SetSpringDampingRatio",{C_POINTER,C_FLOAT})

public procedure b2PogoJoint_SetSpringDampingRatio(atom jointID,atom dampingRatio)
	c_proc(xb2PogoJoint_SetSpringDampingRatio,{jointID,dampingRatio})
end procedure

public constant xb2PogoJoint_GetSpringDampingRatio = define_c_func(box,"+b2PogoJoint_GetSpringDampingRatio",{C_POINTER},C_FLOAT)

public function b2PogoJoint_GetSpringDampingRatio(atom jointID)
	return c_func(xb2PogoJoint_GetSpringDampingRatio,{jointID})
end function

public constant xb2PogoJoint_GetCurrentLength = define_c_func(box,"+b2PogoJoint_GetCurrentLength",{C_POINTER},C_FLOAT)

public function b2PogoJoint_GetCurrentLength(atom jointID)
	return c_func(xb2PogoJoint_GetCurrentLength,{jointID})
end function

public constant xb2PogoJoint_GetCurrentSpeed = define_c_func(box,"+b2PogoJoint_GetCurrentSpeed",{C_POINTER},C_FLOAT)

public function b2PogoJoint_GetCurrentSpeed(atom jointID)
	return c_func(xb2PogoJoint_GetCurrentSpeed,{jointID})
end function

public constant xb2PogoJoint_GetImpulse = define_c_func(box,"+b2PogoJoint_GetImpulse",{C_POINTER},C_FLOAT)

public function b2PogoJoint_GetImpulse(atom jointID)
	return c_func(xb2PogoJoint_GetImpulse,{jointID})
end function

public constant xb2CreatePrismaticJoint = define_c_func(box,"+b2CreatePrismaticJoint",{C_POINTER,C_POINTER},C_POINTER)

public function b2CreatePrismaticJoint(atom worldID,atom def)
	return c_func(xb2CreatePrismaticJoint,{worldID,def})
end function

public constant xb2PrismaticJoint_EnableSpring = define_c_proc(box,"+b2PrismaticJoint_EnableSpring",{C_POINTER,C_BOOL})

public procedure b2PrismaticJoint_EnableSpring(atom jointID,atom enableSpring)
	c_proc(xb2PrismaticJoint_EnableSpring,{jointID,enableSpring})
end procedure

public constant xb2PrismaticJoint_IsSpringEnabled = define_c_func(box,"+b2PrismaticJoint_IsSpringEnabled",{C_POINTER},C_BOOL)

public function b2PrismaticJoint_IsSpringEnabled(atom jointID)
	return c_func(xb2PrismaticJoint_IsSpringEnabled,{jointID})
end function

public constant xb2PrismaticJoint_SetSpringHertz = define_c_proc(box,"+b2PrismaticJoint_SetSpringHertz",{C_POINTER,C_FLOAT})

public procedure b2PrismaticJoint_SetSpringHertz(atom jointID,atom hertz)
	c_proc(xb2PrismaticJoint_SetSpringHertz,{jointID,hertz})
end procedure

public constant xb2PrismaticJoint_GetSpringHertz = define_c_func(box,"+b2PrismaticJoint_GetSpringHertz",{C_POINTER},C_FLOAT)

public function b2PrismaticJoint_GetSpringHertz(atom jointID)
	return c_func(xb2PrismaticJoint_GetSpringHertz,{jointID})
end function

public constant xb2PrismaticJoint_SetSpringDampingRatio = define_c_proc(box,"+b2PrismaticJoint_SetSpringDampingRatio",{C_POINTER,C_FLOAT})

public procedure b2PrismaticJoint_SetSpringDampingRatio(atom jointID,atom dampingRatio)
	c_proc(xb2PrismaticJoint_SetSpringDampingRatio,{jointID,dampingRatio})
end procedure

public constant xb2PrismaticJoint_GetSpringDampingRatio = define_c_func(box,"+b2PrismaticJoint_GetSpringDampingRatio",{C_POINTER},C_FLOAT)

public function b2PrismaticJoint_GetSpringDampingRatio(atom jointID)
	return c_func(xb2PrismaticJoint_GetSpringDampingRatio,{jointID})
end function

public constant xb2PrismaticJoint_SetTargetTranslation = define_c_proc(box,"+b2PrismaticJoint_SetTargetTranslation",{C_POINTER,C_FLOAT})

public procedure b2PrismaticJoint_SetTargetTranslation(atom jointID,atom translation)
	c_proc(xb2PrismaticJoint_SetTargetTranslation,{jointID,translation})
end procedure

public constant xb2PrismaticJoint_GetTargetTranslation = define_c_func(box,"+b2PrismaticJoint_GetTargetTranslation",{C_POINTER},C_FLOAT)

public function b2PrismaticJoint_GetTargetTranslation(atom jointID)
	return c_func(xb2PrismaticJoint_GetTargetTranslation,{jointID})
end function

public constant xb2PrismaticJoint_EnableLimit = define_c_proc(box,"+b2PrismaticJoint_EnableLimit",{C_POINTER,C_BOOL})

public procedure b2PrismaticJoint_EnableLimit(atom jointID,atom enableLimit)
	c_proc(xb2PrismaticJoint_EnableLimit,{jointID,enableLimit})
end procedure

public constant xb2PrismaticJoint_IsLimitEnabled = define_c_func(box,"+b2PrismaticJoint_IsLimitEnabled",{C_POINTER},C_BOOL)

public function b2PrismaticJoint_IsLimitEnabled(atom jointID)
	return c_func(xb2PrismaticJoint_IsLimitEnabled,{jointID})
end function

public constant xb2PrismaticJoint_GetLowerLimit = define_c_func(box,"+b2PrismaticJoint_GetLowerLimit",{C_POINTER},C_FLOAT)

public function b2PrismaticJoint_GetLowerLimit(atom jointID)
	return c_func(xb2PrismaticJoint_GetLowerLimit,{jointID})
end function

public constant xb2PrismaticJoint_GetUpperLimit = define_c_func(box,"+b2PrismaticJoint_GetUpperLimit",{C_POINTER},C_FLOAT)

public function b2PrismaticJoint_GetUpperLimit(atom jointID)
	return c_func(xb2PrismaticJoint_GetUpperLimit,{jointID})
end function

public constant xb2PrismaticJoint_SetLimits = define_c_proc(box,"+b2PrismaticJoint_SetLimits",{C_POINTER,C_FLOAT,C_FLOAT})

public procedure b2PrismaticJoint_SetLimits(atom jointID,atom lower,atom upper)
	c_proc(xb2PrismaticJoint_SetLimits,{jointID,lower,upper})
end procedure

public constant xb2PrismaticJoint_EnableMotor = define_c_proc(box,"+b2PrismaticJoint_EnableMotor",{C_POINTER,C_BOOL})

public procedure b2PrismaticJoint_EnableMotor(atom jointID,atom enableMotor)
	c_proc(xb2PrismaticJoint_EnableMotor,{jointID,enableMotor})
end procedure

public constant xb2PrismaticJoint_IsMotorEnabled = define_c_func(box,"+b2PrismaticJoint_IsMotorEnabled",{C_POINTER},C_BOOL)

public function b2PrismaticJoint_IsMotorEnabled(atom jointID)
	return c_func(xb2PrismaticJoint_IsMotorEnabled,{jointID})
end function

public constant xb2PrismaticJoint_SetTargetMotorSpeed = define_c_proc(box,"+b2PrismaticJoint_SetTargetMotorSpeed",{C_POINTER,C_FLOAT})

public procedure b2PrismaticJoint_SetTargetMotorSpeed(atom jointID,atom motorSpeed)
	c_proc(xb2PrismaticJoint_SetTargetMotorSpeed,{jointID,motorSpeed})
end procedure

public constant xb2PrismaticJoint_GetTargetMotorSpeed = define_c_func(box,"+b2PrismaticJoint_GetTargetMotorSpeed",{C_POINTER},C_FLOAT)

public function b2PrismaticJoint_GetTargetMotorSpeed(atom jointID)
	return c_func(xb2PrismaticJoint_GetTargetMotorSpeed,{jointID})
end function

public constant xb2PrismaticJoint_SetMaxMotorForce = define_c_proc(box,"+b2PrismaticJoint_SetMaxMotorForce",{C_POINTER,C_FLOAT})

public procedure b2PrismaticJoint_SetMaxMotorForce(atom jointID,atom force)
	c_proc(xb2PrismaticJoint_SetMaxMotorForce,{jointID,force})
end procedure

public constant xb2PrismaticJoint_GetMaxMotorForce = define_c_func(box,"+b2PrismaticJoint_GetMaxMotorForce",{C_POINTER},C_FLOAT)

public function b2PrismaticJoint_GetMaxMotorForce(atom jointID)
	return c_func(xb2PrismaticJoint_GetMaxMotorForce,{jointID})
end function

public constant xb2PrismaticJoint_GetCurrentTranslation = define_c_func(box,"+b2PrismaticJoint_GetCurrentTranslation",{C_POINTER},C_FLOAT)

public function b2PrismaticJoint_GetCurrentTranslation(atom jointID)
	return c_func(xb2PrismaticJoint_GetCurrentTranslation,{jointID})
end function

public constant xb2PrismaticJoint_GetCurrentSpeed = define_c_func(box,"+b2PrismaticJoint_GetCurrentSpeed",{C_POINTER},C_FLOAT)

public function b2PrismaticJoint_GetCurrentSpeed(atom jointID)
	return c_func(xb2PrismaticJoint_GetCurrentSpeed,{jointID})
end function

public constant xb2PrismaticJoint_GetCurrentMotorForce = define_c_func(box,"+b2PrismaticJoint_GetCurrentMotorForce",{C_POINTER},C_FLOAT)

public function b2PrismaticJoint_GetCurrentMotorForce(atom jointID)
	return c_func(xb2PrismaticJoint_GetCurrentMotorForce,{jointID})
end function

public constant xb2CreateRevoluteJoint = define_c_func(box,"+b2CreateRevoluteJoint",{C_POINTER,C_POINTER},C_POINTER)

public function b2CreateRevoluteJoint(atom worldID,atom def)
	return c_func(xb2CreateRevoluteJoint,{worldID,def})
end function

public constant xb2RevoluteJoint_EnableSpring = define_c_proc(box,"+b2RevoluteJoint_EnableSpring",{C_POINTER,C_BOOL})

public procedure b2RevoluteJoint_EnableSpring(atom jointID,atom enableSpring)
	c_proc(xb2RevoluteJoint_EnableSpring,{jointID,enableSpring})
end procedure

public constant xb2RevoluteJoint_IsSpringEnabled = define_c_func(box,"+b2RevoluteJoint_IsSpringEnabled",{C_POINTER},C_BOOL)

public function b2RevoluteJoint_IsSpringEnabled(atom jointID)
	return c_func(xb2RevoluteJoint_IsSpringEnabled,{jointID})
end function

public constant xb2RevoluteJoint_SetSpringHertz = define_c_proc(box,"+b2RevoluteJoint_SetSpringHertz",{C_POINTER,C_FLOAT})

public procedure b2RevoluteJoint_SetSpringHertz(atom jointID,atom hertz)
	c_proc(xb2RevoluteJoint_SetSpringHertz,{jointID,hertz})
end procedure

public constant xb2RevoluteJoint_GetSpringHertz = define_c_func(box,"+b2RevoluteJoint_GetSpringHertz",{C_POINTER},C_FLOAT)

public function b2RevoluteJoint_GetSpringHertz(atom jointID)
	return c_func(xb2RevoluteJoint_GetSpringHertz,{jointID})
end function

public constant xb2RevoluteJoint_SetSpringDampingRatio = define_c_proc(box,"+b2RevoluteJoint_SetSpringDampingRatio",{C_POINTER,C_FLOAT})

public procedure b2RevoluteJoint_SetSpringDampingRatio(atom jointID,atom dampingRatio)
	c_proc(xb2RevoluteJoint_SetSpringDampingRatio,{jointID,dampingRatio})
end procedure

public constant xb2RevoluteJoint_GetSpringDampingRatio = define_c_func(box,"+b2RevoluteJoint_GetSpringDampingRatio",{C_POINTER},C_FLOAT)

public function b2RevoluteJoint_GetSpringDampingRatio(atom jointID)
	return c_func(xb2RevoluteJoint_GetSpringDampingRatio,{jointID})
end function

public constant xb2RevoluteJoint_SetTargetAngle = define_c_proc(box,"+b2RevoluteJoint_SetTargetAngle",{C_POINTER,C_FLOAT})

public procedure b2RevoluteJoint_SetTargetAngle(atom jointID,atom angle)
	c_proc(xb2RevoluteJoint_SetTargetAngle,{jointID,angle})
end procedure

public constant xb2RevoluteJoint_GetTargetAngle = define_c_func(box,"+b2RevoluteJoint_GetTargetAngle",{C_POINTER},C_FLOAT)

public function b2RevoluteJoint_GetTargetAngle(atom jointID)
	return c_func(xb2RevoluteJoint_GetTargetAngle,{jointID})
end function

public constant xb2RevoluteJoint_EnableLimit = define_c_proc(box,"+b2RevoluteJoint_EnableLimit",{C_POINTER,C_BOOL})

public procedure b2RevoluteJoint_EnableLimit(atom jointID,atom enableLimit)
	c_proc(xb2RevoluteJoint_EnableLimit,{jointID,enableLimit})
end procedure

public constant xb2RevoluteJoint_IsLimitEnabled = define_c_func(box,"+b2RevoluteJoint_IsLimitEnabled",{C_POINTER},C_BOOL)

public function b2RevoluteJoint_IsLimitEnabled(atom jointID)
	return c_func(xb2RevoluteJoint_IsLimitEnabled,{jointID})
end function

public constant xb2RevoluteJoint_GetLowerLimit = define_c_func(box,"+b2RevoluteJoint_GetLowerLimit",{C_POINTER},C_FLOAT)

public function b2RevoluteJoint_GetLowerLimit(atom jointID)
	return c_func(xb2RevoluteJoint_GetLowerLimit,{jointID})
end function

public constant xb2RevoluteJoint_GetUpperLimit = define_c_func(box,"+b2RevoluteJoint_GetUpperLimit",{C_POINTER},C_FLOAT)

public function b2RevoluteJoint_GetUpperLimit(atom jointID)
	return c_func(xb2RevoluteJoint_GetUpperLimit,{jointID})
end function

public constant xb2RevoluteJoint_SetLimits = define_c_proc(box,"+b2RevoluteJoint_SetLimits",{C_POINTER,C_FLOAT,C_FLOAT})

public procedure b2RevoluteJoint_SetLimits(atom jointID,atom lower,atom upper)
	c_proc(xb2RevoluteJoint_SetLimits,{jointID,lower,upper})
end procedure

public constant xb2RevoluteJoint_EnableMotor = define_c_proc(box,"+b2RevoluteJoint_EnableMotor",{C_POINTER,C_BOOL})

public procedure b2RevoluteJoint_EnableMotor(atom jointID,atom enable)
	c_proc(xb2RevoluteJoint_EnableMotor,{jointID,enable})
end procedure

public constant xb2RevoluteJoint_IsMotorEnabled = define_c_func(box,"+b2RevoluteJoint_IsMotorEnabled",{C_POINTER},C_BOOL)

public function b2RevoluteJoint_IsMotorEnabled(atom jointID)
	return c_func(xb2RevoluteJoint_IsMotorEnabled,{jointID})
end function

public constant xb2RevoluteJoint_SetTargetMotorSpeed = define_c_proc(box,"+b2RevoluteJoint_SetTargetMotorSpeed",{C_POINTER,C_FLOAT})

public procedure b2RevoluteJoint_SetTargetMotorSpeed(atom jointID,atom motorSpeed)
	c_proc(xb2RevoluteJoint_SetTargetMotorSpeed,{jointID,motorSpeed})
end procedure

public constant xb2RevoluteJoint_GetTargetMotorSpeed = define_c_func(box,"+b2RevoluteJoint_GetTargetMotorSpeed",{C_POINTER},C_FLOAT)

public function b2RevoluteJoint_GetTargetMotorSpeed(atom jointID)
	return c_func(xb2RevoluteJoint_GetTargetMotorSpeed,{jointID})
end function

public constant xb2RevoluteJoint_SetMaxMotorTorque = define_c_proc(box,"+b2RevoluteJoint_SetMaxMotorTorque",{C_POINTER,C_FLOAT})

public procedure b2RevoluteJoint_SetMaxMotorTorque(atom jointID,atom torque)
	c_proc(xb2RevoluteJoint_SetMaxMotorTorque,{jointID,torque})
end procedure

public constant xb2RevoluteJoint_GetMaxMotorTorque = define_c_func(box,"+b2RevoluteJoint_GetMaxMotorTorque",{C_POINTER},C_FLOAT)

public function b2RevoluteJoint_GetMaxMotorTorque(atom jointID)
	return c_func(xb2RevoluteJoint_GetMaxMotorTorque,{jointID})
end function

public constant xb2RevoluteJoint_GetCurrentAngle = define_c_func(box,"+b2RevoluteJoint_GetCurrentAngle",{C_POINTER},C_FLOAT)

public function b2RevoluteJoint_GetCurrentAngle(atom jointID)
	return c_func(xb2RevoluteJoint_GetCurrentAngle,{jointID})
end function

public constant xb2RevoluteJoint_GetCurrentSpeed = define_c_func(box,"+b2RevoluteJoint_GetCurrentSpeed",{C_POINTER},C_FLOAT)

public function b2RevoluteJoint_GetCurrentSpeed(atom jointID)
	return c_func(xb2RevoluteJoint_GetCurrentSpeed,{jointID})
end function

public constant xb2RevoluteJoint_GetCurrentMotorTorque = define_c_func(box,"+b2RevoluteJoint_GetCurrentMotorTorque",{C_POINTER},C_FLOAT)

public function b2RevoluteJoint_GetCurrentMotorTorque(atom jointID)
	return c_func(xb2RevoluteJoint_GetCurrentMotorTorque,{jointID})
end function

public constant xb2CreateWeldJoint = define_c_func(box,"+b2CreateWeldJoint",{C_POINTER,C_POINTER},C_POINTER)

public function b2CreateWeldJoint(atom worldID,atom def)
	return c_func(xb2CreateWeldJoint,{worldID,def})
end function

public constant xb2WeldJoint_SetLinearHertz = define_c_proc(box,"+b2WeldJoint_SetLinearHertz",{C_POINTER,C_FLOAT})

public procedure b2WeldJoint_SetLinearHertz(atom jointID,atom hertz)
	c_proc(xb2WeldJoint_SetLinearHertz,{jointID,hertz})
end procedure

public constant xb2WeldJoint_GetLinearHertz = define_c_func(box,"+b2WeldJoint_GetLinearHertz",{C_POINTER},C_FLOAT)

public function b2WeldJoint_GetLinearHertz(atom jointID)
	return c_func(xb2WeldJoint_GetLinearHertz,{jointID})
end function

public constant xb2WeldJoint_SetLinearDampingRatio = define_c_proc(box,"+b2WeldJoint_SetLinearDampingRatio",{C_POINTER,C_FLOAT})

public procedure b2WeldJoint_SetLinearDampingRatio(atom jointID,atom dampingRatio)
	c_proc(xb2WeldJoint_SetLinearDampingRatio,{jointID,dampingRatio})
end procedure

public constant xb2WeldJoint_GetLinearDampingRatio = define_c_func(box,"+b2WeldJoint_GetLinearDampingRatio",{C_POINTER},C_FLOAT)

public function b2WeldJoint_GetLinearDampingRatio(atom jointID)
	return c_func(xb2WeldJoint_GetLinearDampingRatio,{jointID})
end function

public constant xb2WeldJoint_SetAngularHertz = define_c_proc(box,"+b2WeldJoint_SetAngularHertz",{C_POINTER,C_FLOAT})

public procedure b2WeldJoint_SetAngularHertz(atom jointID,atom hertz)
	c_proc(xb2WeldJoint_SetAngularHertz,{jointID,hertz})
end procedure

public constant xb2WeldJoint_GetAngularHertz = define_c_func(box,"+b2WeldJoint_GetAngularHertz",{C_POINTER},C_FLOAT)

public function b2WeldJoint_GetAngularHertz(atom jointID)
	return c_func(xb2WeldJoint_GetAngularHertz,{jointID})
end function

public constant xb2WeldJoint_SetAngularDampingRatio = define_c_proc(box,"+b2WeldJoint_SetAngularDampingRatio",{C_POINTER,C_FLOAT})

public procedure b2WeldJoint_SetAngularDampingRatio(atom jointID,atom dampingRatio)
	c_proc(xb2WeldJoint_SetAngularDampingRatio,{jointID,dampingRatio})
end procedure

public constant xb2WeldJoint_GetAngularDampingRatio = define_c_func(box,"+b2WeldJoint_GetAngularDampingRatio",{C_POINTER},C_FLOAT)

public function b2WeldJoint_GetAngularDampingRatio(atom jointID)
	return c_func(xb2WeldJoint_GetAngularDampingRatio,{jointID})
end function

public constant xb2CreateWheelJoint = define_c_func(box,"+b2CreateWheelJoint",{C_POINTER,C_POINTER},C_POINTER)

public function b2CreateWheelJoint(atom worldID,atom def)
	return c_func(xb2CreateWheelJoint,{worldID,def})
end function

public constant xb2WheelJoint_EnableSpring = define_c_proc(box,"+b2WheelJoint_EnableSpring",{C_POINTER,C_BOOL})

public procedure b2WheelJoint_EnableSpring(atom jointID,atom enableSpring)
	c_proc(xb2WheelJoint_EnableSpring,{jointID,enableSpring})
end procedure

public constant xb2WheelJoint_IsSpringEnabled = define_c_func(box,"+b2WheelJoint_IsSpringEnabled",{C_POINTER},C_BOOL)

public function b2WheelJoint_IsSpringEnabled(atom jointID)
	return c_func(xb2WheelJoint_IsSpringEnabled,{jointID})
end function

public constant xb2WheelJoint_SetSpringHertz = define_c_proc(box,"+b2WheelJoint_SetSpringHertz",{C_POINTER,C_FLOAT})

public procedure b2WheelJoint_SetSpringHertz(atom jointID,atom hertz)
	c_proc(xb2WheelJoint_SetSpringHertz,{jointID,hertz})
end procedure

public constant xb2WheelJoint_GetSpringHertz = define_c_func(box,"+b2WheelJoint_GetSpringHertz",{C_POINTER},C_FLOAT)

public function b2WheelJoint_GetSpringHertz(atom jointID)
	return c_func(xb2WheelJoint_GetSpringHertz,{jointID})
end function

public constant xb2WheelJoint_SetSpringDampingRatio = define_c_proc(box,"+b2WheelJoint_SetSpringDampingRatio",{C_POINTER,C_FLOAT})

public procedure b2WheelJoint_SetSpringDampingRatio(atom jointID,atom dampingRatio)
	c_proc(xb2WheelJoint_SetSpringDampingRatio,{jointID,dampingRatio})
end procedure

public constant xb2WheelJoint_GetSpringDampingRatio = define_c_func(box,"+b2WheelJoint_GetSpringDampingRatio",{C_POINTER},C_FLOAT)

public function b2WheelJoint_GetSpringDampingRatio(atom jointID)
	return c_func(xb2WheelJoint_GetSpringDampingRatio,{jointID})
end function

public constant xb2WheelJoint_EnableLimit = define_c_proc(box,"+b2WheelJoint_EnableLimit",{C_POINTER,C_BOOL})

public procedure b2WheelJoint_EnableLimit(atom jointID,atom enableLimit)
	c_proc(xb2WheelJoint_EnableLimit,{jointID,enableLimit})
end procedure

public constant xb2WheelJoint_IsLimitEnabled = define_c_func(box,"+b2WheelJoint_IsLimitEnabled",{C_POINTER},C_BOOL)

public function b2WheelJoint_IsLimitEnabled(atom jointID)
	return c_func(xb2WheelJoint_IsLimitEnabled,{jointID})
end function

public constant xb2WheelJoint_GetLowerLimit = define_c_func(box,"+b2WheelJoint_GetLowerLimit",{C_POINTER},C_FLOAT)

public function b2WheelJoint_GetLowerLimit(atom jointID)
	return c_func(xb2WheelJoint_GetLowerLimit,{jointID})
end function

public constant xb2WheelJoint_GetUpperLimit = define_c_func(box,"+b2WheelJoint_GetUpperLimit",{C_POINTER},C_FLOAT)

public function b2WheelJoint_GetUpperLimit(atom jointID)
	return c_func(xb2WheelJoint_GetUpperLimit,{jointID})
end function

public constant xb2WheelJoint_SetLimits = define_c_proc(box,"+b2WheelJoint_SetLimits",{C_POINTER,C_FLOAT,C_FLOAT})

public procedure b2WheelJoint_SetLimits(atom jointID,atom lower,atom upper)
	c_proc(xb2WheelJoint_SetLimits,{jointID,lower,upper})
end procedure

public constant xb2WheelJoint_EnableMotor = define_c_proc(box,"+b2WheelJoint_EnableMotor",{C_POINTER,C_BOOL})

public procedure b2WheelJoint_EnableMotor(atom jointID,atom enableMotor)
	c_proc(xb2WheelJoint_EnableMotor,{jointID,enableMotor})
end procedure

public constant xb2WheelJoint_IsMotorEnabled = define_c_func(box,"+b2WheelJoint_IsMotorEnabled",{C_POINTER},C_BOOL)

public function b2WheelJoint_IsMotorEnabled(atom jointID)
	return c_func(xb2WheelJoint_IsMotorEnabled,{jointID})
end function

public constant xb2WheelJoint_SetTargetMotorSpeed = define_c_proc(box,"+b2WheelJoint_SetTargetMotorSpeed",{C_POINTER,C_FLOAT})

public procedure b2WheelJoint_SetTargetMotorSpeed(atom jointID,atom motorSpeed)
	c_proc(xb2WheelJoint_SetTargetMotorSpeed,{jointID,motorSpeed})
end procedure

public constant xb2WheelJoint_GetTargetMotorSpeed = define_c_func(box,"+b2WheelJoint_GetTargetMotorSpeed",{C_POINTER},C_FLOAT)

public function b2WheelJoint_GetTargetMotorSpeed(atom jointID)
	return c_func(xb2WheelJoint_GetTargetMotorSpeed,{jointID})
end function

public constant xb2WheelJoint_SetMaxMotorTorque = define_c_proc(box,"+b2WheelJoint_SetMaxMotorTorque",{C_POINTER,C_FLOAT})

public procedure b2WheelJoint_SetMaxMotorTorque(atom jointID,atom torque)
	c_proc(xb2WheelJoint_SetMaxMotorTorque,{jointID,torque})
end procedure

public constant xb2WheelJoint_GetMaxMotorTorque = define_c_func(box,"+b2WheelJoint_GetMaxMotorTorque",{C_POINTER},C_FLOAT)

public function b2WheelJoint_GetMaxMotorTorque(atom jointID)
	return c_func(xb2WheelJoint_GetMaxMotorTorque,{jointID})
end function

public constant xb2WheelJoint_GetCurrentMotorTorque = define_c_func(box,"+b2WheelJoint_GetCurrentMotorTorque",{C_POINTER},C_FLOAT)

public function b2WheelJoint_GetCurrentMotorTorque(atom jointID)
	return c_func(xb2WheelJoint_GetCurrentMotorTorque,{jointID})
end function

public constant xb2Contact_IsValid = define_c_func(box,"+b2Contact_IsValid",{C_POINTER},C_BOOL)

public function b2Contact_IsValid(atom id)
	return c_func(xb2Contact_IsValid,{id})
end function

public constant xb2Contact_GetData = define_c_func(box,"+b2Contact_GetData",{C_POINTER},b2ContactData)

public function b2Contact_GetData(atom contactID)
	return c_func(xb2Contact_GetData,{contactID})
end function

public constant xb2ValidateRecording = define_c_func(box,"+b2ValidateRecording",{C_POINTER,C_INT,C_INT},C_BOOL)

public function b2ValidateRecording(atom data,atom size,atom workerCount)
	return c_func(xb2ValidateRecording,{data,size,workerCount})
end function

public constant xb2CreateReplay = define_c_func(box,"+b2CreateReplay",{C_POINTER,C_INT,C_INT},C_POINTER)

public function b2CreateReplay(atom data,atom size,atom workerCount)
	return c_func(xb2CreateReplay,{data,size,workerCount})
end function

public constant xb2DestroyReplay = define_c_proc(box,"+b2DestroyReplay",{C_POINTER})

public procedure b2DestroyReplay(atom player)
	c_proc(xb2DestroyReplay,{player})
end procedure

public constant xb2Replay_StepFrame = define_c_func(box,"+b2Replay_StepFrame",{C_POINTER},C_BOOL)

public function b2Replay_StepFrame(atom player)
	return c_func(xb2Replay_StepFrame,{player})
end function

public constant xb2Replay_GetWorldId = define_c_func(box,"+b2Replay_GetWorldId",{C_POINTER},C_POINTER)

public function b2Replay_GetWorldId(atom player)
	return c_func(xb2Replay_GetWorldId,{player})
end function

public constant xb2Replay_Restart = define_c_proc(box,"+b2Replay_Restart",{C_POINTER})

public procedure b2Replay_Restart(atom player)
	c_proc(xb2Replay_Restart,{player})
end procedure

public constant xb2Replay_SeekFrame = define_c_proc(box,"+b2Replay_SeekFrame",{C_POINTER,C_INT})

public procedure b2Replay_SeekFrame(atom player,atom targetFrame)
	c_proc(xb2Replay_SeekFrame,{player,targetFrame})
end procedure

public constant xb2Replay_GetFrame = define_c_func(box,"+b2Replay_GetFrame",{C_POINTER},C_INT)

public function b2Replay_GetFrame(atom player)
	return c_func(xb2Replay_GetFrame,{player})
end function

public constant xb2Replay_GetInfo = define_c_func(box,"+b2Replay_GetInfo",{C_POINTER},b2ReplayInfo)

public function b2Replay_GetInfo(atom player)
	return c_func(xb2Replay_GetInfo,{player})
end function

public constant xb2Replay_IsAtEnd = define_c_func(box,"+b2Replay_IsAtEnd",{C_POINTER},C_BOOL)

public function b2Replay_IsAtEnd(atom player)
	return c_func(xb2Replay_IsAtEnd,{player})
end function

public constant xb2Replay_HasDiverged = define_c_func(box,"+b2Replay_HasDiverged",{C_POINTER},C_BOOL)

public function b2Replay_HasDiverged(atom player)
	return c_func(xb2Replay_HasDiverged,{player})
end function

public constant xb2Replay_GetDivergeFrame = define_c_func(box,"+b2Replay_GetDivergeFrame",{C_POINTER},C_INT)

public function b2Replay_GetDivergeFrame(atom player)
	return c_func(xb2Replay_GetDivergeFrame,{player})
end function

public constant xb2Replay_SetKeyframePolicy = define_c_proc(box,"+b2Replay_SetKeyframePolicy",{C_POINTER,C_SIZE_T,C_INT})

public procedure b2Replay_SetKeyframePolicy(atom player,atom budgetBytes,atom minIntervalFrames)
	c_proc(xb2Replay_SetKeyframePolicy,{player,budgetBytes,minIntervalFrames})
end procedure

public constant xb2Replay_GetKeyframeBudget = define_c_func(box,"+b2Replay_GetKeyframeBudget",{C_POINTER},C_SIZE_T)

public function b2Replay_GetKeyframeBudget(atom player)
	return c_func(xb2Replay_GetKeyframeBudget,{player})
end function

public constant xb2Replay_GetKeyframeMinInterval = define_c_func(box,"+b2Replay_GetKeyframeMinInterval",{C_POINTER},C_INT)

public function b2Replay_GetKeyframeMinInterval(atom player)
	return c_func(xb2Replay_GetKeyframeMinInterval,{player})
end function

public constant xb2Replay_GetKeyframeInterval = define_c_func(box,"+b2Replay_GetKeyframeInterval",{C_POINTER},C_INT)

public function b2Replay_GetKeyframeInterval(atom player)
	return c_func(xb2Replay_GetKeyframeInterval,{player})
end function

public constant xb2Replay_GetKeyframeBytes = define_c_func(box,"+b2Replay_GetKeyframeBytes",{C_POINTER},C_SIZE_T)

public function b2Replay_GetKeyframeBytes(atom player)
	return c_func(xb2Replay_GetKeyframeBytes,{player})
end function

public constant xb2Replay_DrawFrameQueries = define_c_proc(box,"+b2Replay_DrawFrameQueries",{C_POINTER,C_POINTER,C_INT})

public procedure b2Replay_DrawFrameQueries(atom player,atom draw,atom queryIndex)
	c_proc(xb2Replay_DrawFrameQueries,{player,draw,queryIndex})
end procedure

public constant xb2Replay_GetFrameQueryCount = define_c_func(box,"+b2Replay_GetFrameQueryCount",{C_POINTER},C_INT)

public function b2Replay_GetFrameQueryCount(atom player)
	return c_func(xb2Replay_GetFrameQueryCount,{player})
end function

public constant xb2Replay_GetFrameQuery = define_c_func(box,"+b2Replay_GetFrameQuery",{C_POINTER,C_INT},b2ReplayQueryInfo)

public function b2Replay_GetFrameQuery(atom player,atom index)
	return c_func(xb2Replay_GetFrameQuery,{player,index})
end function

public constant xb2Replay_GetFrameQueryHit = define_c_func(box,"+b2Replay_GetFrameQueryHit",{C_POINTER,C_INT,C_INT},b2ReplayQueryHit)

public function b2Replay_GetFrameQueryHit(atom player,atom queryIndex,atom hitIndex)
	return c_func(xb2Replay_GetFrameQueryHit,{player,queryIndex,hitIndex})
end function

public constant xb2Replay_GetBodyCount = define_c_func(box,"+b2Replay_GetBodyCount",{C_POINTER},C_INT)

public function b2Replay_GetBodyCount(atom player)
	return c_func(xb2Replay_GetBodyCount,{player})
end function

public constant xb2Replay_GetBodyId = define_c_func(box,"+b2Replay_GetBodyId",{C_POINTER,C_INT},C_POINTER)

public function b2Replay_GetBodyId(atom player,atom index)
	return c_func(xb2Replay_GetBodyId,{player,index})
end function

public function b2Rot_GetAngle(sequence rotation)
	atom c = rotation[1]
    atom s = rotation[2]

    if c > 0 then
        return arctan(s / c)
    elsif c < 0 then
        if s >= 0 then
            return arctan(s / c) + PI
        else
            return arctan(s / c) - PI
        end if
    elsif s > 0 then
        return PI / 2
    elsif s < 0 then
        return -PI / 2
    end if

    return 0.0
end function

--For testing purposes
--sequence ver = b2GetVersion()

--printf(1,"Major :%d Minor: %d Revision: %d",{ver[1],ver[2],ver[3]})
­11.18