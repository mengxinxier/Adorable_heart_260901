Includes = {
	"buttonstate.fxh"
}

PixelShader =
{
	Samplers =
	{
		MapTexture =
		{
			Index = 0
			MagFilter = "Linear"
			MinFilter = "Linear"
			MipFilter = "None"
			AddressU = "Clamp"
			AddressV = "Clamp"
		}
	}
}

VertexStruct VS_OUTPUT
{
	float4 vPosition : PDX_POSITION;
	float2 vTexCoord : TEXCOORD0;
	float4 vAnimData : TEXCOORD1;
	float4 vPetal0 : TEXCOORD2;
	float4 vPetal1 : TEXCOORD3;
	float4 vPetal2 : TEXCOORD4;
};

VertexShader =
{
	MainCode VertexShader
	[[
		static const float NO_OF_FRAMES = 2.0f;

		#ifdef PDX_DIRECTX_9
		float4 petalPose( float t, float t0, float duration, float2 origin, float2 velocity, float seed )
		{
			float u = saturate( ( t - t0 ) / duration );
			float2 pos = origin + velocity * ( u * u * ( 1.45f - 0.45f * u ) );
			pos.x += 0.028f * sin( u * 7.4f + seed );
			float a = smoothstep( 0.0f, 0.18f, u ) * ( 1.0f - smoothstep( 0.58f, 1.0f, u ) );
			return float4( pos, seed + u * 2.5f, a * 0.90f );
		}
		#endif

		VS_OUTPUT main( const VS_INPUT v )
		{
			VS_OUTPUT Out;
			float t = saturate( ( Offset.x + AnimationTime / NO_OF_FRAMES ) * ( NO_OF_FRAMES / ( NO_OF_FRAMES - 1.0f ) ) );
			Out.vPosition = mul( WorldViewProjectionMatrix, float4( v.vPosition.xyz, 1.0f ) );
			Out.vTexCoord = v.vTexCoord + Offset;
			Out.vAnimData = float4( v.vTexCoord.x * NO_OF_FRAMES, v.vTexCoord.y, t, Offset.x );
		#ifdef PDX_DIRECTX_9
			Out.vPetal0 = petalPose( t, 0.685f, 0.270f, float2( 0.30f, 0.79f ), float2( 0.42f, -0.44f ), 0.7f );
			Out.vPetal1 = petalPose( t, 0.700f, 0.258f, float2( 0.43f, 0.79f ), float2( 0.44f, -0.36f ), 3.4f );
			Out.vPetal2 = petalPose( t, 0.718f, 0.246f, float2( 0.53f, 0.71f ), float2( 0.16f, -0.50f ), 5.5f );
		#else
			Out.vPetal0 = float4( 0.0f, 0.0f, 0.0f, 0.0f );
			Out.vPetal1 = Out.vPetal0;
			Out.vPetal2 = Out.vPetal0;
		#endif
			return Out;
		}
	]]
}

PixelShader =
{
	MainCode PixelShader
	[[
		static const float ASPECT  = 1.777778f;
		static const float CELL_AR = 0.888889f;

		//C2五次平滑阶跃（起止速度与加速度均为零）
		float qstep( float e0, float e1, float x )
		{
			float u = saturate( ( x - e0 ) / ( e1 - e0 ) );
			return u * u * u * ( u * ( u * 6.0f - 15.0f ) + 10.0f );
		}

		float hash21( float2 p )
		{
			p = frac( p * float2( 123.34f, 456.21f ) );
			p += dot( p, p + 45.32f );
			return frac( p.x * p.y );
		}

		//夜莺从左下角优雅滑翔斜掠全屏飞向右上角
		float2 birdPath( float s )
		{
			float sc = saturate( s );
			float x = lerp( -0.10f, 1.14f, s );
			float y = lerp( 0.86f, 0.08f, s ) - 0.072f * sin( sc * 3.1415926f );
			return float2( x, y );
		}

		//自然飞鸟“爬升轻快振翅 -> 中段纯帧展翼悠然滑翔 -> 离镜舒展补振”非等速单调相位
		float birdWingPhase( float s )
		{
			float sc = saturate( s );
			return sc * 3.95f - 0.555f * atan( ( sc - 0.56f ) / 0.15f ) - 0.555f * atan( 0.56f / 0.15f ) + 0.3012f;
		}

		//当前瞬时振翅活力（0=中段滑翔、1=爬升/离镜振翅，用于驱动轻柔气动浮力）
		float birdFlapEnergy( float s )
		{
			float u = ( saturate( s ) - 0.56f ) / 0.15f;
			float rate = 3.95f - ( 0.555f / 0.15f ) / ( 1.0f + u * u );
			return saturate( ( rate - 0.30f ) / 3.40f );
		}

		float4 blendOver( float4 dst, float4 src )
		{
			float sa = saturate( src.a );
			float outA = sa + dst.a * ( 1.0f - sa );
			float3 premul = src.rgb * sa + dst.rgb * dst.a * ( 1.0f - sa );
			return float4( premul / max( outA, 0.0001f ), outA );
		}

		//左半区4x2高清精灵图集采样（Row 0: 4帧均距对齐夜莺；Row 1: 3形态自然玫瑰花瓣）
		float4 sampleAtlasCell( float col, float row, float2 uv, float2 center, float sizeH, float ang, float flipX, float squashX )
		{
			float2 p = float2( ( uv.x - center.x ) * ASPECT, uv.y - center.y );
			float ca = cos( ang );
			float sa = sin( ang );
			float rx = (  p.x * ca + p.y * sa ) / max( squashX, 0.28f );
			float ry = ( -p.x * sa + p.y * ca );

			float2 luv = float2( rx / ( sizeH * CELL_AR ) + 0.5f, ry / sizeH + 0.5f );
			float inBox = step( 0.015f, luv.x ) * step( luv.x, 0.985f ) * step( 0.015f, luv.y ) * step( luv.y, 0.985f );
			if ( inBox <= 0.001f )
			{
				return float4( 0.0f, 0.0f, 0.0f, 0.0f );
			}
			float lx = ( flipX > 0.5f ) ? ( 1.0f - luv.x ) : luv.x;
			float2 suv = float2( ( ( col + clamp( lx, 0.018f, 0.982f ) ) * 0.25f ) * 0.5f,
			                     ( row + clamp( luv.y, 0.018f, 0.982f ) ) * 0.5f );
			float4 c = tex2Dlod0( MapTexture, suv );
			return float4( c.rgb, c.a * inBox );
		}

		//预乘Alpha 9-tap双环浅景深大虚焦花瓣采样（零黑边、零离散重影）
		float4 samplePetalBokeh( float col, float2 uv, float2 center, float sizeH, float ang, float flipX, float squashX, float softR )
		{
			float4 c0 = sampleAtlasCell( col, 1.0f, uv, center, sizeH, ang, flipX, squashX );
			float r1 = softR * 0.48f;
			float r2 = softR;
			float4 a1 = sampleAtlasCell( col, 1.0f, uv + float2(  r1,  0.0f ), center, sizeH, ang, flipX, squashX );
			float4 a2 = sampleAtlasCell( col, 1.0f, uv + float2( -r1,  0.0f ), center, sizeH, ang, flipX, squashX );
			float4 a3 = sampleAtlasCell( col, 1.0f, uv + float2(  0.0f,  r1 * ASPECT ), center, sizeH, ang, flipX, squashX );
			float4 a4 = sampleAtlasCell( col, 1.0f, uv + float2(  0.0f, -r1 * ASPECT ), center, sizeH, ang, flipX, squashX );
			float4 b1 = sampleAtlasCell( col, 1.0f, uv + float2(  r2 * 0.71f,  r2 * 0.71f * ASPECT ), center, sizeH, ang, flipX, squashX );
			float4 b2 = sampleAtlasCell( col, 1.0f, uv + float2( -r2 * 0.71f,  r2 * 0.71f * ASPECT ), center, sizeH, ang, flipX, squashX );
			float4 b3 = sampleAtlasCell( col, 1.0f, uv + float2(  r2 * 0.71f, -r2 * 0.71f * ASPECT ), center, sizeH, ang, flipX, squashX );
			float4 b4 = sampleAtlasCell( col, 1.0f, uv + float2( -r2 * 0.71f, -r2 * 0.71f * ASPECT ), center, sizeH, ang, flipX, squashX );
			float sumA = c0.a * 2.4f + ( a1.a + a2.a + a3.a + a4.a ) * 1.15f + ( b1.a + b2.a + b3.a + b4.a ) * 0.75f;
			if ( sumA <= 0.0005f )
			{
				return float4( 0.0f, 0.0f, 0.0f, 0.0f );
			}
			float3 sumRGB = c0.rgb * ( c0.a * 2.4f )
			              + ( a1.rgb * a1.a + a2.rgb * a2.a + a3.rgb * a3.a + a4.rgb * a4.a ) * 1.15f
			              + ( b1.rgb * b1.a + b2.rgb * b2.a + b3.rgb * b3.a + b4.rgb * b4.a ) * 0.75f;
			return float4( sumRGB / sumA, sumA * ( 1.0f / 10.0f ) );
		}

		//四帧均距躯干锁焦夜莺采样（非对称生物振翅节奏：下扑干脆有力、上抬舒展滑翔！）
		float4 sampleNightingale4F( float phase, float2 uv, float2 center, float sizeH, float ang )
		{
			float u = frac( phase );
			//下扑 0->3 仅占 36% 周期（利落有力），上抬与展翼滑翔 3->0 占 64% 周期（轻盈舒展）
			float pose = ( u < 0.36f ) ? ( 3.0f * ( u / 0.36f ) ) : ( 3.0f * ( 1.0f - ( u - 0.36f ) / 0.64f ) );
			float idx0 = min( floor( pose ), 2.0f );
			float idx1 = idx0 + 1.0f;
			float bl   = qstep( 0.38f, 0.62f, pose - idx0 );
			float4 c0 = sampleAtlasCell( idx0, 0.0f, uv, center, sizeH, ang, 0.0f, 1.0f );
			float4 c1 = sampleAtlasCell( idx1, 0.0f, uv, center, sizeH, ang, 0.0f, 1.0f );
			float outA = lerp( c0.a, c1.a, bl );
			if ( outA <= 0.0005f ) return float4( 0.0f, 0.0f, 0.0f, 0.0f );
			float3 pm = lerp( c0.rgb * c0.a, c1.rgb * c1.a, bl );
			return float4( pm / outA, outA );
		}

		float4 sampleLuciliaTap( float2 puv )
		{
			float inBox = step( 0.002f, puv.x ) * step( puv.x, 0.998f ) * step( 0.002f, puv.y ) * step( puv.y, 0.998f );
			float2 cUV = float2( 0.5015f + clamp( puv.x, 0.002f, 0.998f ) * 0.497f, clamp( puv.y, 0.002f, 0.998f ) );
			float4 c = tex2Dlod0( MapTexture, cUV );
			return float4( c.rgb, c.a * inBox );
		}

		//13-tap双环同心高斯预乘Alpha电影抽焦（丝般柔润失焦/合焦，零重影零晃动）
		float4 sampleLuciliaSilky( float2 puv, float blurR )
		{
			float4 c0 = sampleLuciliaTap( puv );
			if ( blurR <= 0.00025f )
			{
				return c0;
			}
			float r1x = blurR * 0.450f;
			float r1y = blurR * 0.450f * ASPECT;
			float r2x = blurR * 1.000f;
			float r2y = blurR * 1.000f * ASPECT;

			float4 i1 = sampleLuciliaTap( puv + float2(  r1x,          0.0f ) );
			float4 i2 = sampleLuciliaTap( puv + float2( -r1x,          0.0f ) );
			float4 i3 = sampleLuciliaTap( puv + float2(  r1x * 0.50f,  r1y * 0.866f ) );
			float4 i4 = sampleLuciliaTap( puv + float2( -r1x * 0.50f,  r1y * 0.866f ) );
			float4 i5 = sampleLuciliaTap( puv + float2(  r1x * 0.50f, -r1y * 0.866f ) );
			float4 i6 = sampleLuciliaTap( puv + float2( -r1x * 0.50f, -r1y * 0.866f ) );

			float4 o1 = sampleLuciliaTap( puv + float2(  0.0f,         r2y ) );
			float4 o2 = sampleLuciliaTap( puv + float2(  0.0f,        -r2y ) );
			float4 o3 = sampleLuciliaTap( puv + float2(  r2x * 0.866f, r2y * 0.50f ) );
			float4 o4 = sampleLuciliaTap( puv + float2( -r2x * 0.866f, r2y * 0.50f ) );
			float4 o5 = sampleLuciliaTap( puv + float2(  r2x * 0.866f,-r2y * 0.50f ) );
			float4 o6 = sampleLuciliaTap( puv + float2( -r2x * 0.866f,-r2y * 0.50f ) );

			float w0 = 0.24f;
			float w1 = 0.075f;
			float w2 = 0.051667f;
			float sumA = c0.a * w0
			           + ( i1.a + i2.a + i3.a + i4.a + i5.a + i6.a ) * w1
			           + ( o1.a + o2.a + o3.a + o4.a + o5.a + o6.a ) * w2;
			if ( sumA <= 0.0004f )
			{
				return float4( 0.0f, 0.0f, 0.0f, 0.0f );
			}
			float3 sumRGB = c0.rgb * ( c0.a * w0 )
			              + ( i1.rgb * i1.a + i2.rgb * i2.a + i3.rgb * i3.a + i4.rgb * i4.a + i5.rgb * i5.a + i6.rgb * i6.a ) * w1
			              + ( o1.rgb * o1.a + o2.rgb * o2.a + o3.rgb * o3.a + o4.rgb * o4.a + o5.rgb * o5.a + o6.rgb * o6.a ) * w2;
			return float4( sumRGB / sumA, sumA );
		}

		//三形态自然玫瑰花瓣随风涡旋飘散
		float4 sampleSwirlPetal( float2 uv, float t, float variantCol, float2 origin, float2 vel, float curveBend, float sizeH, float tStart, float dur, float seed, float softR )
		{
			float dt = ( t - tStart ) / dur;
			if ( dt <= 0.0f || dt >= 1.0f )
			{
				return float4( 0.0f, 0.0f, 0.0f, 0.0f );
			}
			float ease = dt * dt * ( 1.45f - 0.45f * dt );
			float2 perp = float2( -vel.y, vel.x );
			float arc = sin( dt * 3.1415926f ) * curveBend;
			float swayX = 0.028f * sin( dt * 7.4f + seed );
			float swayY = 0.022f * cos( dt * 6.2f + seed * 1.35f );
			float2 pos = origin + vel * ease + perp * arc + float2( swayX, swayY );

			// Bound the rotated cell and every bokeh tap before evaluating its UVs.
			float2 delta = abs( uv - pos ) * float2( ASPECT, 1.0f );
			if ( max( delta.x, delta.y ) > sizeH * 0.71f + 1.80f * softR )
				return float4( 0.0f, 0.0f, 0.0f, 0.0f );

			float rot = seed + dt * ( 2.2f + 1.3f * sin( seed * 1.9f ) );
			float flipX = step( 3.1f, seed );
			float sq = 0.52f + 0.48f * abs( cos( dt * 5.8f + seed ) );
			float grow = lerp( 0.58f, 1.08f, qstep( 0.0f, 0.34f, dt ) );
			float env = qstep( 0.00f, 0.18f, dt ) * ( 1.0f - qstep( 0.58f, 1.00f, dt ) );

			float4 c;
			if ( softR > 0.001f )
			{
				c = samplePetalBokeh( variantCol, uv, pos, sizeH * grow, rot, flipX, sq, softR );
				env *= 0.78f;
			}
			else
			{
				c = sampleAtlasCell( variantCol, 1.0f, uv, pos, sizeH * grow, rot, flipX, sq );
				env *= 0.90f;
			}
			c.rgb = lerp( c.rgb, c.rgb * float3( 0.88f, 0.82f, 0.92f ), 0.22f );
			return float4( c.rgb, c.a * env );
		}

		float rainLayer( float2 uv, float t, float cols, float rows, float speed, float slant, float density, float sharpness, float seed )
		{
			float2 g = float2( ( uv.x * ASPECT + uv.y * slant ) * cols, uv.y * rows );
			float colId = floor( g.x );
			float hCol = hash21( float2( colId + seed * 13.7f, seed * 3.1f + 2.3f ) );
			float yFlow = g.y - t * speed * ( 0.80f + 0.40f * hCol ) + hCol * 23.1f;
			float rowId = floor( yFlow );
			float hCell = hash21( float2( colId + seed * 29.3f, rowId + seed * 7.9f ) );
			float active = step( density, hCell );
			float xPos = 0.16f + 0.68f * frac( hCell * 23.17f );
			float dx = abs( frac( g.x ) - xPos );
			float fy = frac( yFlow );
			float lenVar = 0.48f + 0.40f * frac( hCell * 37.9f );
			float vMask = smoothstep( 0.04f, lenVar * 0.78f, fy ) * ( 1.0f - smoothstep( lenVar * 0.78f, lenVar, fy ) );
			float hMask = saturate( 1.0f - dx * sharpness );
			float bright = 0.48f + 0.52f * frac( hCell * 11.3f );
			return active * vMask * ( hMask * hMask ) * bright;
		}

		float softBokeh( float2 uv, float2 center, float radius )
		{
			float2 d = float2( ( uv.x - center.x ) * ASPECT, uv.y - center.y );
			float r = length( d ) / radius;
			return exp( -( r * r ) * 1.55f ) * 0.75f + smoothstep( 1.00f, 0.35f, r ) * 0.25f;
		}

		float lensDrops( float2 uv, float t, float edgeMask )
		{
			float2 g = float2( uv.x * ASPECT * 6.5f, uv.y * 6.5f );
			float2 id = floor( g );
			float2 f = frac( g ) - 0.5f;
			float h = hash21( id + 31.4f );
			float show = step( 0.84f, h );
			float2 off = float2( ( frac( h * 17.3f ) - 0.5f ) * 0.42f,
			                     ( frac( h * 41.9f ) - 0.5f ) * 0.38f + t * 0.15f * ( 0.4f + h ) );
			off.y = frac( off.y + 0.5f ) - 0.5f;
			float2 q = f - off;
			float d = length( float2( q.x * 1.16f, q.y * 0.86f ) );
			float rad = 0.070f + 0.050f * frac( h * 9.7f );
			float rim = exp( -pow( ( d - rad * 0.74f ) / ( rad * 0.22f ), 2.0f ) ) * smoothstep( -rad * 0.2f, rad * 0.8f, q.y );
			float spec = exp( -pow( length( q - float2( -rad * 0.20f, -rad * 0.26f ) ) / ( rad * 0.28f ), 2.0f ) );
			return show * edgeMask * saturate( rim * 0.44f + spec * 0.72f );
		}

		float mistField( float2 uv, float t )
		{
			float2 p = float2( uv.x * ASPECT, uv.y );
			float c1 = sin( p.x * 2.1f + p.y * 1.2f - t * 1.2f ) * cos( p.y * 2.8f - p.x * 0.9f + t * 0.8f );
			float c2 = sin( p.x * 4.8f - p.y * 2.5f - t * 1.9f ) * sin( p.y * 4.1f + p.x * 1.7f - t * 1.1f );
			float c3 = cos( p.x * 8.6f + p.y * 5.0f - t * 2.4f ) * sin( p.y * 7.2f - p.x * 3.1f + t * 1.5f );
			return saturate( 0.50f + 0.28f * c1 + 0.15f * c2 + 0.07f * c3 );
		}

		float birdDust( float2 uv, float t, float sBird )
		{
			float2 g = float2( uv.x * ASPECT * 26.0f, uv.y * 26.0f );
			float2 id = floor( g );
			float2 f = frac( g ) - 0.5f;
			float h1 = hash21( id + 11.3f );
			float h2 = frac( h1 * 43.17f );
			float show = step( 0.68f, h1 );

			float sLocal = saturate( ( uv.x + 0.10f ) / 1.24f );
			float tLocal = 0.03f + sLocal * 0.51f;
			float age = t - tLocal;
			float alive = qstep( 0.00f, 0.035f, age ) * ( 1.0f - qstep( 0.09f, 0.28f, age ) ) * step( sLocal, sBird );

			float2 pathP = birdPath( sLocal );
			float band = exp( -pow( ( uv.y - ( pathP.y + 0.028f * age ) ) / 0.068f, 2.0f ) );

			float2 off = float2( ( h2 - 0.5f ) * 0.62f + 0.10f * sin( t * 8.0f + h1 * 20.0f ),
			                     ( frac( h1 * 13.7f ) - 0.5f ) * 0.62f + 0.12f * age );
			float d = length( f - off );
			float dotGlow = exp( -( d * d ) / 0.009f );
			float twinkle = 0.52f + 0.48f * sin( t * 20.0f + h1 * 50.0f );
			return show * alive * band * dotGlow * twinkle;
		}

		float dissolveEmbers( float2 uv, float t )
		{
			float env = qstep( 0.68f, 0.78f, t ) * ( 1.0f - qstep( 0.86f, 0.966f, t ) );
			if ( env <= 0.002f ) return 0.0f;
			float dt = max( 0.0f, t - 0.68f );
			float2 driftUV = float2( uv.x - dt * 0.30f, uv.y + dt * 0.20f );
			float2 g = float2( driftUV.x * ASPECT * 20.0f, driftUV.y * 20.0f );
			float2 id = floor( g );
			float2 f = frac( g ) - 0.5f;
			float h1 = hash21( id + 53.7f );
			float show = step( 0.76f, h1 );
			float2 off = float2( ( frac( h1 * 29.1f ) - 0.5f ) * 0.60f + 0.10f * sin( t * 6.8f + h1 * 20.0f ),
			                     ( frac( h1 * 17.3f ) - 0.5f ) * 0.60f );
			float d = length( f - off );
			float glow = exp( -( d * d ) / 0.011f );
			float twk = 0.52f + 0.48f * sin( t * 16.0f + h1 * 45.0f );
			float2 dOrg = float2( ( uv.x - ( 0.50f + dt * 0.22f ) ) * ASPECT, uv.y - ( 0.62f - dt * 0.16f ) );
			float spread = exp( -( dOrg.x * dOrg.x / 0.38f + dOrg.y * dOrg.y / 0.30f ) );
			return show * env * spread * glow * twk;
		}

	#ifdef PDX_DIRECTX_11
		// origin.xy, velocity.xy
		static const float4 PetalPaths[20] = {
			float4( 0.30f, 0.79f, 0.42f, -0.44f ),
			float4( 0.36f, 0.76f, 0.32f, -0.46f ),
			float4( 0.43f, 0.79f, 0.44f, -0.36f ),
			float4( 0.28f, 0.82f, 0.30f, -0.50f ),
			float4( 0.54f, 0.74f, 0.38f, -0.42f ),
			float4( 0.53f, 0.71f, 0.16f, -0.50f ),
			float4( 0.42f, 0.42f, -0.12f, -0.25f ),
			float4( 0.56f, 0.75f, 0.38f, -0.30f ),
			float4( 0.44f, 0.75f, 0.24f, -0.44f ),
			float4( 0.59f, 0.67f, 0.34f, -0.36f ),
			float4( 0.60f, 0.47f, 0.30f, -0.26f ),
			float4( 0.65f, 0.75f, 0.26f, -0.44f ),
			float4( 0.39f, 0.57f, 0.22f, -0.36f ),
			float4( 0.58f, 0.45f, 0.28f, -0.25f ),
			float4( 0.69f, 0.78f, 0.22f, -0.48f ),
			float4( 0.50f, 0.66f, 0.14f, -0.46f ),
			float4( 0.35f, 0.66f, 0.34f, -0.40f ),
			float4( 0.29f, 0.83f, 0.40f, -0.64f ),
			float4( 0.49f, 0.82f, 0.42f, -0.60f ),
			float4( 0.61f, 0.84f, 0.32f, -0.54f )
		};
		// bend, height, start, duration
		static const float4 PetalTiming[20] = {
			float4( 0.08f, 0.068f, 0.685f, 0.270f ),
			float4( -0.07f, 0.060f, 0.695f, 0.262f ),
			float4( 0.09f, 0.072f, 0.700f, 0.258f ),
			float4( -0.09f, 0.064f, 0.705f, 0.255f ),
			float4( 0.09f, 0.076f, 0.712f, 0.250f ),
			float4( -0.10f, 0.066f, 0.718f, 0.246f ),
			float4( 0.08f, 0.060f, 0.722f, 0.240f ),
			float4( -0.08f, 0.072f, 0.728f, 0.236f ),
			float4( 0.07f, 0.062f, 0.734f, 0.230f ),
			float4( -0.09f, 0.068f, 0.740f, 0.224f ),
			float4( 0.07f, 0.064f, 0.746f, 0.218f ),
			float4( -0.08f, 0.068f, 0.752f, 0.212f ),
			float4( 0.06f, 0.058f, 0.758f, 0.206f ),
			float4( -0.07f, 0.060f, 0.764f, 0.200f ),
			float4( 0.09f, 0.066f, 0.770f, 0.194f ),
			float4( -0.09f, 0.062f, 0.782f, 0.184f ),
			float4( 0.08f, 0.060f, 0.786f, 0.180f ),
			float4( -0.09f, 0.155f, 0.708f, 0.254f ),
			float4( 0.10f, 0.172f, 0.736f, 0.228f ),
			float4( -0.08f, 0.148f, 0.760f, 0.204f )
		};
		// seed, blur radius, atlas column, unused
		static const float4 PetalStyle[20] = {
			float4( 0.7f, 0.0f, 0.0f, 0.0f ),
			float4( 1.8f, 0.0f, 2.0f, 0.0f ),
			float4( 3.4f, 0.0f, 1.0f, 0.0f ),
			float4( 4.9f, 0.0f, 0.0f, 0.0f ),
			float4( 2.2f, 0.0f, 1.0f, 0.0f ),
			float4( 5.5f, 0.0f, 0.0f, 0.0f ),
			float4( 1.1f, 0.0f, 2.0f, 0.0f ),
			float4( 3.9f, 0.0f, 1.0f, 0.0f ),
			float4( 6.1f, 0.0f, 0.0f, 0.0f ),
			float4( 2.7f, 0.0f, 2.0f, 0.0f ),
			float4( 0.4f, 0.0f, 1.0f, 0.0f ),
			float4( 4.2f, 0.0f, 0.0f, 0.0f ),
			float4( 5.1f, 0.0f, 2.0f, 0.0f ),
			float4( 1.6f, 0.0f, 0.0f, 0.0f ),
			float4( 3.3f, 0.0f, 1.0f, 0.0f ),
			float4( 2.9f, 0.0f, 2.0f, 0.0f ),
			float4( 4.6f, 0.0f, 0.0f, 0.0f ),
			float4( 1.4f, 0.0066f, 0.0f, 0.0f ),
			float4( 3.8f, 0.0072f, 1.0f, 0.0f ),
			float4( 5.7f, 0.0062f, 2.0f, 0.0f )
		};
	#endif

		float4 main( VS_OUTPUT v ) : PDX_COLOR
		{
			float t = v.vAnimData.z;
			if ( t >= 0.97f )
			{
				return float4( 0.0f, 0.0f, 0.0f, 0.0f );
			}

			float2 uv = v.vAnimData.xy;
			float masterEnv = qstep( 0.00f, 0.14f, t ) * ( 1.0f - qstep( 0.83f, 0.968f, t ) );

		#ifdef PDX_DIRECTX_9
			// SM3 keeps the same atlas, timing and silhouettes without the cinematic blur passes.
			float4 acc = float4( 0.04f, 0.08f, 0.15f, 0.38f * masterEnv );
			float sLin = ( t - 0.03f ) / 0.51f;
			float sBird = sLin + 0.028f * sin( saturate( sLin ) * 3.1415926f ) * ( 1.0f - saturate( sLin ) );
			if ( sBird > -0.06f && sBird < 1.08f )
			{
				float4 bird = sampleNightingale4F( birdWingPhase( sBird ), uv, birdPath( sBird ), 0.328f, -0.34f );
				bird.a *= qstep( -0.06f, 0.05f, sBird ) * ( 1.0f - qstep( 0.95f, 1.08f, sBird ) );
				acc = blendOver( acc, bird );
			}
			if ( t > 0.36f && t < 0.875f )
			{
				float2 puv = ( uv - float2( 0.50f, 0.59f ) ) / 0.64f + 0.5f;
				float4 luc = sampleLuciliaTap( puv );
				float fade = qstep( 0.36f, 0.66f, t ) * ( 1.0f - qstep( 0.67f, 0.875f, t ) );
				luc.a *= 0.52f * fade * ( 1.0f - qstep( 0.70f, 0.91f, puv.y ) );
				luc.rgb *= float3( 0.86f, 0.85f, 0.96f );
				acc = blendOver( acc, luc );
			}
			if ( t > 0.68f )
			{
				float4 petal0 = sampleAtlasCell( 0.0f, 1.0f, uv, v.vPetal0.xy, 0.068f, v.vPetal0.z, 0.0f, 1.0f );
				petal0.a *= v.vPetal0.w;
				acc = blendOver( acc, petal0 );
				float4 petal1 = sampleAtlasCell( 1.0f, 1.0f, uv, v.vPetal1.xy, 0.072f, v.vPetal1.z, 0.0f, 1.0f );
				petal1.a *= v.vPetal1.w;
				acc = blendOver( acc, petal1 );
				float4 petal2 = sampleAtlasCell( 0.0f, 1.0f, uv, v.vPetal2.xy, 0.066f, v.vPetal2.z, 0.0f, 1.0f );
				petal2.a *= v.vPetal2.w;
				acc = blendOver( acc, petal2 );
			}
			float rain = rainLayer( uv, t, 32.0f, 3.0f, 34.0f, 0.24f, 0.56f, 14.0f, 4.0f );
			acc = blendOver( acc, float4( 0.82f, 0.92f, 1.0f, rain * 0.42f * masterEnv ) );
			return acc * Color;
		#else
			//=================================================================
			// 1. 纯透明冷蓝雨夜电影滤镜 + 底部远景暖灯散景（零实心背景图）
			//=================================================================
			float2 dc = ( uv - 0.5f ) * float2( 1.05f, 1.18f );
			float rad = length( dc );
			float vig = smoothstep( 0.14f, 0.86f, rad );
			float mist = mistField( uv, t );

			float3 filterCol = lerp( float3( 0.044f, 0.086f, 0.156f ), float3( 0.016f, 0.032f, 0.068f ), vig );
			filterCol += float3( 0.026f, 0.050f, 0.088f ) * mist * ( 1.0f - vig * 0.45f );
			float filterA = saturate( lerp( 0.28f, 0.58f, vig ) * ( 0.90f + 0.12f * mist ) ) * masterEnv;
			float4 acc = float4( filterCol, filterA );

			float bkPulse = 0.90f + 0.10f * sin( t * 6.5f );
			float bkSum = ( softBokeh( uv, float2( 0.11f, 0.89f ), 0.11f ) * 0.16f
			              + softBokeh( uv, float2( 0.22f, 0.94f ), 0.075f ) * 0.13f
			              + softBokeh( uv, float2( 0.84f, 0.90f ), 0.12f ) * 0.15f
			              + softBokeh( uv, float2( 0.93f, 0.83f ), 0.075f ) * 0.12f ) * bkPulse * masterEnv;
			acc = blendOver( acc, float4( 1.00f, 0.70f, 0.38f, saturate( bkSum ) ) );

			//=================================================================
			// 2. 夜莺振翅滑翔光照场 + 远中景斜雨
			//=================================================================
			float sLin = ( t - 0.03f ) / 0.51f;
			float sBird = sLin + 0.028f * sin( saturate( sLin ) * 3.1415926f ) * ( 1.0f - saturate( sLin ) );
			float sEst = saturate( ( uv.x + 0.10f ) / 1.24f );
			float2 curveP = birdPath( sEst );
			float trailAge = sBird - sEst;
			float trailAlive = qstep( 0.003f, 0.034f, trailAge )
			                 * exp( -max( 0.0f, trailAge ) * 4.0f )
			                 * ( 1.0f - qstep( 0.44f, 0.60f, t ) );
			float wave = 0.008f * sin( sEst * 15.0f - t * 8.5f ) * smoothstep( 0.0f, 0.20f, trailAge );
			float dyTrail = abs( uv.y - ( curveP.y + wave ) );
			float wMod = 0.68f + 0.76f * smoothstep( 0.0f, 0.25f, trailAge );
			float silkCore = exp( -pow( dyTrail / ( 0.0040f * wMod ), 2.0f ) ) * trailAlive;
			float silkMist = exp( -pow( dyTrail / ( 0.0360f * wMod ), 2.0f ) ) * trailAlive;

			float2 curBirdP = birdPath( clamp( sBird, -0.2f, 1.2f ) );
			float dBird = length( float2( ( uv.x - curBirdP.x ) * ASPECT, uv.y - curBirdP.y ) );
			float birdActive = qstep( -0.08f, 0.08f, sBird ) * ( 1.0f - qstep( 0.92f, 1.12f, sBird ) );
			float birdHalo = exp( -( dBird * dBird ) / 0.15f ) * birdActive;
			float crimsonLight = saturate( silkMist * 1.10f + birdHalo * 0.85f );

			float rFar = rainLayer( uv, t, 56.0f, 4.4f, 22.0f, 0.22f, 0.42f, 14.5f, 1.0f );
			float rMid = rainLayer( uv, t, 32.0f, 3.0f, 34.0f, 0.24f, 0.56f, 14.0f, 4.0f );
			float3 rainFarCol = lerp( float3( 0.70f, 0.85f, 1.00f ), float3( 1.00f, 0.76f, 0.58f ), saturate( crimsonLight * 1.35f ) );
			float3 rainMidCol = lerp( float3( 0.82f, 0.92f, 1.00f ), float3( 1.00f, 0.84f, 0.64f ), saturate( crimsonLight * 1.45f ) );
			acc = blendOver( acc, float4( rainFarCol, saturate( rFar * ( 0.28f + 0.28f * crimsonLight ) * masterEnv ) ) );
			acc = blendOver( acc, float4( rainMidCol, saturate( rMid * ( 0.38f + 0.32f * crimsonLight ) * masterEnv ) ) );

			//=================================================================
			// 3. 前半段（t = 0.03 .. 0.55）：四帧均距自然振翅+中段展翼滑翔夜莺（左下->右上）
			//=================================================================
			if ( sBird > -0.10f && sBird < 1.24f )
			{
				acc = blendOver( acc, float4( 0.92f, 0.26f, 0.30f, saturate( silkMist * 0.22f ) ) );
				acc = blendOver( acc, float4( 1.00f, 0.82f, 0.58f, saturate( silkCore * 0.46f ) ) );

				float dust = birdDust( uv, t, sBird );
				float3 dustCol = lerp( float3( 1.00f, 0.42f, 0.34f ), float3( 1.00f, 0.90f, 0.64f ), frac( uv.x * 15.1f + uv.y * 11.7f ) );
				acc = blendOver( acc, float4( dustCol, saturate( dust * 0.72f ) ) );

				if ( sBird > -0.08f && sBird < 1.12f )
				{
					float sG1 = sBird - 0.028f;
					float g1Ph = birdWingPhase( sG1 );
					float g1En = birdFlapEnergy( sG1 );
					float2 g1Pos = birdPath( sG1 );
					g1Pos.y += -0.008f * g1En * sin( g1Ph * 6.2831853f );
					float2 g1Tan = birdPath( sG1 + 0.015f ) - birdPath( sG1 - 0.015f );
					float4 ghost1 = sampleNightingale4F( g1Ph, uv, g1Pos, 0.312f, atan2( g1Tan.y, g1Tan.x * ASPECT ) );
					ghost1.rgb = lerp( ghost1.rgb, float3( 1.00f, 0.52f, 0.34f ), 0.56f );
					ghost1.a *= 0.18f * qstep( -0.02f, 0.08f, sG1 ) * ( 1.0f - qstep( 0.92f, 1.04f, sG1 ) );
					acc = blendOver( acc, ghost1 );

					float bPh = birdWingPhase( sBird );
					float bEn = birdFlapEnergy( sBird );
					float2 bPos = birdPath( sBird );
					//仅在真实振翅阶段轻柔随下扑浮起，中段展翼滑翔时纹丝不动平稳御风！
					bPos.y += -0.009f * bEn * sin( bPh * 6.2831853f );
					float2 bTan = birdPath( sBird + 0.015f ) - birdPath( sBird - 0.015f );
					float bAng = atan2( bTan.y, bTan.x * ASPECT ) - 0.036f * bEn * cos( bPh * 6.2831853f );
					float4 bird = sampleNightingale4F( bPh, uv, bPos, 0.328f, bAng );
					float bVis = qstep( -0.06f, 0.05f, sBird ) * ( 1.0f - qstep( 0.95f, 1.08f, sBird ) );
					bird.a *= bVis;
					acc = blendOver( acc, bird );
				}
			}

			//=================================================================
			// 4. 结尾雨雾中景露西莉亚（t = 0.36 .. 0.875）：
			//    0.64倍居中中景留白构图（水平严格居中、下方柔雾自然淡入）+ 雨雾斜拂渐显 + 雨夜调色融入
			//=================================================================
			float inProg  = qstep( 0.36f, 0.66f, t );
			float outProg = qstep( 0.67f, 0.85f, t );
			float phLife  = inProg * ( 1.0f - qstep( 0.84f, 0.875f, t ) );

			float  lucScale = 0.64f;
			float2 lucPos   = float2( 0.50f, 0.59f );
			float2 lucPivot = float2( 0.50f, 0.50f );

			float faceGuard = 1.0f;
			if ( phLife > 0.001f )
			{
				float2 puv = ( uv - lucPos ) / lucScale + lucPivot;

				//沿夜莺余光与雨雾斜拂整体渐显，避免脸部突兀先弹出
				float sweepCoord = puv.x * 0.45f + ( 1.0f - puv.y ) * 0.32f - 0.18f * mist;
				float revealSweep = qstep( sweepCoord - 0.40f, sweepCoord + 0.28f, inProg * 1.38f - 0.18f );
				float revealMask = lerp( inProg, revealSweep, 0.52f ) * smoothstep( 0.00f, 0.85f, inProg );

				//下摆与四周柔雾收边，自然融入雨夜空气
				float bottomFeather = 1.0f - qstep( 0.70f, 0.91f, puv.y );
				float2 pRad = ( puv - float2( 0.50f, 0.50f ) ) * float2( 0.92f, 0.88f );
				float outerFeather = 1.0f - qstep( 0.52f, 0.76f, length( pRad ) );
				float mistVeil = ( 0.88f + 0.12f * mist ) * bottomFeather * outerFeather;

				//随雨夜微风由左下向右上推进的有机化瓣消散锋面
				float windCoord = puv.x * 0.68f + ( 1.0f - puv.y ) * 0.42f + 0.18f * mist;
				float dissolveFront = lerp( -0.18f, 1.44f, outProg );
				float remainMask = qstep( dissolveFront - 0.36f, dissolveFront + 0.24f, windCoord );
				float finalShapeMask = revealMask * remainMask * mistVeil * phLife;

				//13-tap双环柔润抽焦
				float blurIn  = ( 1.0f - qstep( 0.36f, 0.66f, t ) );
				float blurOut = qstep( 0.67f, 0.85f, t );
				float blurR   = 0.00055f + max( blurIn * blurIn * 1.15f, blurOut * blurOut * 1.35f ) * 0.0065f;

				//背后雨雾柔光托底
				float2 dBack = float2( ( uv.x - 0.50f ) * ASPECT, uv.y - 0.58f );
				float backMist = exp( -( dBack.x * dBack.x / 0.20f + dBack.y * dBack.y / 0.14f ) ) * revealMask * remainMask * phLife;
				acc = blendOver( acc, float4( 0.14f, 0.20f, 0.33f, saturate( backMist * 0.20f ) ) );

				float2 dRose = float2( ( uv.x - 0.547f ) * ASPECT, uv.y - 0.747f );
				float roseAura = exp( -( dRose.x * dRose.x + dRose.y * dRose.y ) / 0.042f ) * finalShapeMask;
				acc = blendOver( acc, float4( 0.96f, 0.34f, 0.32f, saturate( roseAura * 0.15f ) ) );

				// Outside the full blur footprint all taps have zero alpha.
				float2 extent = abs( puv - 0.5f ) - float2( blurR, blurR * ASPECT );
				if ( finalShapeMask > 0.001f && max( extent.x, extent.y ) <= 0.4981f )
				{
					float4 luc = sampleLuciliaSilky( puv, blurR );
					//雨夜冷暖融合调色
					float luma = dot( luc.rgb, float3( 0.299f, 0.587f, 0.114f ) );
					float3 nightGraded = lerp( luc.rgb * float3( 0.72f, 0.81f, 0.97f ), luc.rgb * float3( 0.90f, 0.85f, 0.88f ), smoothstep( 0.28f, 0.78f, luma ) );
					float redKeep = saturate( ( luc.r - max( luc.g, luc.b ) ) * 2.2f );
					luc.rgb = lerp( nightGraded, luc.rgb * float3( 0.98f, 0.84f, 0.86f ), redKeep * 0.58f );
					luc.rgb = lerp( luc.rgb, float3( 0.14f, 0.20f, 0.32f ), 0.12f * ( 1.0f - inProg * remainMask ) );

					float dissolveEdge = remainMask * ( 1.0f - remainMask ) * 4.0f * qstep( 0.67f, 0.72f, t );
					luc.rgb = lerp( luc.rgb, float3( 0.98f, 0.44f, 0.40f ), saturate( dissolveEdge * 0.52f ) );
					luc.a *= finalShapeMask * 0.52f;
					acc = blendOver( acc, luc );
				}

				float dFace = length( float2( ( uv.x - 0.494f ) * ASPECT, uv.y - 0.589f ) );
				faceGuard = lerp( 1.0f, 0.48f + 0.52f * smoothstep( 0.10f, 0.24f, dFace ), finalShapeMask );
			}

			//=================================================================
			// 5. 随风化瓣消散（t = 0.68 .. 0.966）：
			//    20片三形态舒展丝绒红玫瑰花瓣从居中双辫/发花/红斗篷/掌心玫瑰处依次剥落
			//=================================================================
			if ( t > 0.675f )
			{
			#ifdef PDX_DIRECTX_11
				// Keep one sampling body instead of inlining it twenty times.
				[loop]
				for ( int k = 0; k < 20; ++k )
				{
					float4 timing = PetalTiming[k];
					if ( t > timing.z && t < timing.z + timing.w )
					{
						float4 path = PetalPaths[k];
						float4 style = PetalStyle[k];
						float4 petal = sampleSwirlPetal( uv, t, style.z, path.xy, path.zw,
							timing.x, timing.y, timing.z, timing.w, style.x, style.y );
						if ( petal.a > 0.0f ) acc = blendOver( acc, petal );
					}
				}

			#else
				acc = blendOver( acc, sampleSwirlPetal( uv, t, 0.0f, float2( 0.30f, 0.79f ), float2(  0.42f, -0.44f ),  0.08f, 0.068f, 0.685f, 0.270f, 0.7f, 0.0f ) );
				acc = blendOver( acc, sampleSwirlPetal( uv, t, 2.0f, float2( 0.36f, 0.76f ), float2(  0.32f, -0.46f ), -0.07f, 0.060f, 0.695f, 0.262f, 1.8f, 0.0f ) );
				acc = blendOver( acc, sampleSwirlPetal( uv, t, 1.0f, float2( 0.43f, 0.79f ), float2(  0.44f, -0.36f ),  0.09f, 0.072f, 0.700f, 0.258f, 3.4f, 0.0f ) );
				acc = blendOver( acc, sampleSwirlPetal( uv, t, 0.0f, float2( 0.28f, 0.82f ), float2(  0.30f, -0.50f ), -0.09f, 0.064f, 0.705f, 0.255f, 4.9f, 0.0f ) );
				acc = blendOver( acc, sampleSwirlPetal( uv, t, 1.0f, float2( 0.54f, 0.74f ), float2(  0.38f, -0.42f ),  0.09f, 0.076f, 0.712f, 0.250f, 2.2f, 0.0f ) );
				acc = blendOver( acc, sampleSwirlPetal( uv, t, 0.0f, float2( 0.53f, 0.71f ), float2(  0.16f, -0.50f ), -0.10f, 0.066f, 0.718f, 0.246f, 5.5f, 0.0f ) );
				acc = blendOver( acc, sampleSwirlPetal( uv, t, 2.0f, float2( 0.42f, 0.42f ), float2( -0.12f, -0.25f ),  0.08f, 0.060f, 0.722f, 0.240f, 1.1f, 0.0f ) );
				acc = blendOver( acc, sampleSwirlPetal( uv, t, 1.0f, float2( 0.56f, 0.75f ), float2(  0.38f, -0.30f ), -0.08f, 0.072f, 0.728f, 0.236f, 3.9f, 0.0f ) );
				acc = blendOver( acc, sampleSwirlPetal( uv, t, 0.0f, float2( 0.44f, 0.75f ), float2(  0.24f, -0.44f ),  0.07f, 0.062f, 0.734f, 0.230f, 6.1f, 0.0f ) );
				acc = blendOver( acc, sampleSwirlPetal( uv, t, 2.0f, float2( 0.59f, 0.67f ), float2(  0.34f, -0.36f ), -0.09f, 0.068f, 0.740f, 0.224f, 2.7f, 0.0f ) );
				acc = blendOver( acc, sampleSwirlPetal( uv, t, 1.0f, float2( 0.60f, 0.47f ), float2(  0.30f, -0.26f ),  0.07f, 0.064f, 0.746f, 0.218f, 0.4f, 0.0f ) );
				acc = blendOver( acc, sampleSwirlPetal( uv, t, 0.0f, float2( 0.65f, 0.75f ), float2(  0.26f, -0.44f ), -0.08f, 0.068f, 0.752f, 0.212f, 4.2f, 0.0f ) );
				acc = blendOver( acc, sampleSwirlPetal( uv, t, 2.0f, float2( 0.39f, 0.57f ), float2(  0.22f, -0.36f ),  0.06f, 0.058f, 0.758f, 0.206f, 5.1f, 0.0f ) );
				acc = blendOver( acc, sampleSwirlPetal( uv, t, 0.0f, float2( 0.58f, 0.45f ), float2(  0.28f, -0.25f ), -0.07f, 0.060f, 0.764f, 0.200f, 1.6f, 0.0f ) );
				acc = blendOver( acc, sampleSwirlPetal( uv, t, 1.0f, float2( 0.69f, 0.78f ), float2(  0.22f, -0.48f ),  0.09f, 0.066f, 0.770f, 0.194f, 3.3f, 0.0f ) );
				acc = blendOver( acc, sampleSwirlPetal( uv, t, 2.0f, float2( 0.50f, 0.66f ), float2(  0.14f, -0.46f ), -0.09f, 0.062f, 0.782f, 0.184f, 2.9f, 0.0f ) );
				acc = blendOver( acc, sampleSwirlPetal( uv, t, 0.0f, float2( 0.35f, 0.66f ), float2(  0.34f, -0.40f ),  0.08f, 0.060f, 0.786f, 0.180f, 4.6f, 0.0f ) );
				acc = blendOver( acc, sampleSwirlPetal( uv, t, 0.0f, float2( 0.29f, 0.83f ), float2(  0.40f, -0.64f ), -0.09f, 0.155f, 0.708f, 0.254f, 1.4f, 0.0066f ) );
				acc = blendOver( acc, sampleSwirlPetal( uv, t, 1.0f, float2( 0.49f, 0.82f ), float2(  0.42f, -0.60f ),  0.10f, 0.172f, 0.736f, 0.228f, 3.8f, 0.0072f ) );
				acc = blendOver( acc, sampleSwirlPetal( uv, t, 2.0f, float2( 0.61f, 0.84f ), float2(  0.32f, -0.54f ), -0.08f, 0.148f, 0.760f, 0.204f, 5.7f, 0.0062f ) );
			#endif

				float dEmb = dissolveEmbers( uv, t );
				float3 dEmbCol = lerp( float3( 1.00f, 0.36f, 0.36f ), float3( 1.00f, 0.82f, 0.60f ), frac( uv.x * 13.3f + uv.y * 17.7f ) );
				acc = blendOver( acc, float4( dEmbCol, saturate( dEmb * 0.76f ) ) );
			}

			//=================================================================
			// 6. 前景疾雨丝 + 镜头外缘微弱雨珠 + 极细35mm有机颗粒
			//=================================================================
			float rNear = rainLayer( uv, t, 14.0f, 1.9f, 52.0f, 0.25f, 0.76f, 23.0f, 9.0f );
			float3 rainNearCol = lerp( float3( 0.88f, 0.95f, 1.00f ), float3( 1.00f, 0.86f, 0.68f ), saturate( crimsonLight * 1.40f ) );
			acc = blendOver( acc, float4( rainNearCol, saturate( rNear * ( 0.44f + 0.30f * crimsonLight ) * faceGuard * masterEnv ) ) );

			float edgeOnly = smoothstep( 0.46f, 0.86f, rad );
			float drops = lensDrops( uv, t, edgeOnly ) * masterEnv;
			float3 dropCol = lerp( float3( 0.80f, 0.90f, 1.00f ), float3( 1.00f, 0.78f, 0.56f ), saturate( crimsonLight * 0.80f ) );
			acc = blendOver( acc, float4( dropCol, saturate( drops * 0.36f ) ) );

			float grain = ( hash21( uv * float2( 960.0f, 540.0f ) + floor( t * 48.0f ) * 17.3f ) - 0.5f ) * 0.018f;
			acc.rgb = saturate( acc.rgb + grain * masterEnv );

			float texAnchor = tex2Dlod0( MapTexture, float2( 0.005f, 0.005f ) ).a * 0.0001f;
			float finalA = saturate( acc.a + texAnchor );
			if ( finalA <= 0.001f )
			{
				return float4( 0.0f, 0.0f, 0.0f, 0.0f );
			}
			return float4( saturate( acc.rgb ), finalA ) * Color;
		#endif
		}
	]]
}

BlendState BlendState
{
	BlendEnable = yes
	SourceBlend = "SRC_ALPHA"
	DestBlend = "INV_SRC_ALPHA"
}

Effect Up      { VertexShader = "VertexShader"  PixelShader = "PixelShader"  BlendState = "BlendState" }
Effect Down    { VertexShader = "VertexShader"  PixelShader = "PixelShader"  BlendState = "BlendState" }
Effect Disable { VertexShader = "VertexShader"  PixelShader = "PixelShader"  BlendState = "BlendState" }
Effect Over    { VertexShader = "VertexShader"  PixelShader = "PixelShader"  BlendState = "BlendState" }
