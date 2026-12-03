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
};

VertexShader =
{
	MainCode VertexShader
	[[
		static const float NO_OF_FRAMES = 2.0f;

		VS_OUTPUT main( const VS_INPUT v )
		{
			VS_OUTPUT Out;
			float t = saturate( ( Offset.x + AnimationTime / NO_OF_FRAMES ) * ( NO_OF_FRAMES / ( NO_OF_FRAMES - 1.0f ) ) );
			Out.vPosition = mul( WorldViewProjectionMatrix, float4( v.vPosition.xyz, 1.0f ) );
			Out.vTexCoord = v.vTexCoord + Offset;
			Out.vAnimData = float4( v.vTexCoord.x * NO_OF_FRAMES, v.vTexCoord.y, t, Offset.x );
			return Out;
		}
	]]
}

PixelShader =
{
	MainCode PixelShader
	[[
		float4 main( VS_OUTPUT v ) : PDX_COLOR
		{
			float t = v.vAnimData.z;
			if ( t >= 0.94f )
			{
				return float4( 0.0f, 0.0f, 0.0f, 0.0f );
			}

			float2 uv = v.vAnimData.xy;
			float frameOff = v.vAnimData.w;

			float2 c = uv - float2( 0.50f, 0.50f );
			float radial = length( float2( c.x * 1.45f, c.y ) );

			// Soft screen border taper so high-res / ultrawide screens never show quad edges
			float edgeSoft = smoothstep( 0.00f, 0.024f, uv.x ) * smoothstep( 0.00f, 0.024f, 1.0f - uv.x )
			               * smoothstep( 0.00f, 0.024f, uv.y ) * smoothstep( 0.00f, 0.024f, 1.0f - uv.y );

			// Seamless multi-layer storm cloud, rain-mist beam grain, and wind-blown artillery embers
			float2 uvCloud1 = uv * float2( 1.55f, 1.25f ) + float2( Time * 0.030f, -Time * 0.012f );
			float2 uvCloud2 = uv * float2( 2.85f, 2.15f ) + float2( -Time * 0.018f, Time * 0.015f ) + float2( 0.37f, 0.51f );
			float2 uvMist   = uv * float2( 1.95f, 1.15f ) + float2( Time * 0.024f, Time * 0.065f ) + float2( 0.17f, 0.29f );
			float2 uvSpk1   = uv * float2( 1.40f, 1.15f ) + float2( -Time * 0.22f, Time * 0.14f );
			float2 uvSpk2   = uv * float2( 2.35f, 1.85f ) + float2( -Time * 0.31f, Time * 0.20f ) + float2( 0.43f, 0.61f );

			float2 sC1 = float2( frameOff + ( 0.004f + 0.492f * frac( uvCloud1.x ) ), 0.004f + 0.992f * frac( uvCloud1.y ) );
			float2 sC2 = float2( frameOff + ( 0.004f + 0.492f * frac( uvCloud2.x ) ), 0.004f + 0.992f * frac( uvCloud2.y ) );
			float2 sMs = float2( frameOff + ( 0.004f + 0.492f * frac( uvMist.x ) ),   0.004f + 0.992f * frac( uvMist.y ) );
			float2 sS1 = float2( frameOff + ( 0.004f + 0.492f * frac( uvSpk1.x ) ),   0.004f + 0.992f * frac( uvSpk1.y ) );
			float2 sS2 = float2( frameOff + ( 0.004f + 0.492f * frac( uvSpk2.x ) ),   0.004f + 0.992f * frac( uvSpk2.y ) );

			float cloud = 0.62f * tex2D( MapTexture, sC1 ).r + 0.38f * tex2D( MapTexture, sC2 ).r;
			float cloudContrast = smoothstep( 0.22f, 0.84f, cloud );
			float rainMist = tex2D( MapTexture, sMs ).g;
			float spk1 = smoothstep( 0.56f, 0.92f, tex2D( MapTexture, sS1 ).b );
			float spk2 = smoothstep( 0.62f, 0.95f, tex2D( MapTexture, sS2 ).b );

			// 1. Stormy night sea-assault vignette (darkens perimeter subtly without hiding map center)
			float vigEnv = smoothstep( 0.00f, 0.07f, t ) * ( 1.0f - smoothstep( 0.72f, 0.93f, t ) );
			float stormVignette = smoothstep( 0.44f, 1.12f, radial ) * vigEnv * ( 0.44f + 0.20f * cloud );

			// 2. Four realistic anti-air / coastal carbon-arc searchlight cones piercing the rain
			float slIn = smoothstep( 0.02f, 0.14f, t );
			float slOut = 1.0f - smoothstep( 0.68f, 0.92f, t );
			float slEnv = slIn * slOut;
			float vBeam = smoothstep( 0.00f, 0.42f, uv.y ) * smoothstep( 1.03f, 0.94f, uv.y );

			float2 p1 = uv - float2( 0.12f, 1.05f );
			float2 p2 = uv - float2( 0.34f, 1.06f );
			float2 p3 = uv - float2( 0.68f, 1.06f );
			float2 p4 = uv - float2( 0.88f, 1.05f );

			float a1 = atan2( p1.x * 1.65f, -p1.y ) - ( 0.48f + sin( t * 3.2f - 0.6f ) * 0.22f );
			float a2 = atan2( p2.x * 1.65f, -p2.y ) - ( 0.12f - sin( t * 2.5f + 0.4f ) * 0.24f );
			float a3 = atan2( p3.x * 1.65f, -p3.y ) - ( -0.16f + sin( t * 2.8f - 0.2f ) * 0.22f );
			float a4 = atan2( p4.x * 1.65f, -p4.y ) - ( -0.50f - sin( t * 3.4f + 0.5f ) * 0.20f );

			// Beam naturally widens with altitude (distance from searchlight projector)
			float w1 = lerp( 0.0018f, 0.0095f, 1.0f - uv.y );
			float w2 = lerp( 0.0015f, 0.0080f, 1.0f - uv.y );
			float b1 = exp( -( a1 * a1 ) / w1 ) * vBeam;
			float b2 = exp( -( a2 * a2 ) / w2 ) * vBeam * 0.84f;
			float b3 = exp( -( a3 * a3 ) / w2 ) * vBeam * 0.86f;
			float b4 = exp( -( a4 * a4 ) / w1 ) * vBeam * 0.94f;
			float searchlights = ( b1 + b2 + b3 + b4 ) * ( 0.65f + 0.52f * rainMist ) * slEnv;

			// 3. Three realistic offshore battleship broadside muzzle flashes illuminating storm clouds
			// Timed precisely to wav audio: Salvo 1 @ 1.30s (t=0.26), Salvo 2 @ 2.45s (t=0.49), Salvo 3 @ 3.90s (t=0.78)
			float f1 = smoothstep( 0.235f, 0.258f, t ) * exp( -max( 0.0f, t - 0.258f ) * 11.5f );
			float f2 = smoothstep( 0.465f, 0.488f, t ) * exp( -max( 0.0f, t - 0.488f ) * 10.5f );
			float f3 = smoothstep( 0.755f, 0.778f, t ) * exp( -max( 0.0f, t - 0.778f ) * 11.0f );

			float2 d1 = float2( ( uv.x - 0.22f ) * 1.25f, ( uv.y - 0.98f ) * 1.15f );
			float2 d2 = float2( ( uv.x - 0.78f ) * 1.25f, ( uv.y - 0.96f ) * 1.15f );
			float2 d3 = float2( ( uv.x - 0.38f ) * 1.30f, ( uv.y - 1.02f ) * 1.20f );

			float r1 = length( d1 );
			float r2 = length( d2 );
			float r3 = length( d3 );

			// Hot low-horizon muzzle core + ragged orange reflection across overhead storm clouds
			float core1 = exp( -( r1 * r1 ) / 0.055f ) * f1;
			float cloudLit1 = exp( -( r1 * r1 ) / 0.58f ) * ( 0.35f + 0.95f * cloudContrast ) * f1;

			float core2 = exp( -( r2 * r2 ) / 0.050f ) * f2;
			float cloudLit2 = exp( -( r2 * r2 ) / 0.52f ) * ( 0.35f + 0.95f * cloudContrast ) * f2 * 0.86f;

			float core3 = exp( -( r3 * r3 ) / 0.045f ) * f3 * 0.72f;
			float cloudLit3 = exp( -( r3 * r3 ) / 0.44f ) * ( 0.35f + 0.95f * cloudContrast ) * f3 * 0.65f;

			float gunCore = core1 + core2 + core3;
			float gunClouds = cloudLit1 + cloudLit2 + cloudLit3;

			// 4. Sparse wind-swept glowing gunfire embers near lower screen after first broadside
			float spkEnv = smoothstep( 0.24f, 0.32f, t ) * ( 1.0f - smoothstep( 0.70f, 0.92f, t ) );
			float lowerMask = smoothstep( 0.18f, 0.85f, uv.y );
			float embers = ( spk1 * 0.95f + spk2 * 0.65f ) * spkEnv * lowerMask;

			// Authentic WWII night-assault color grading (zero neon / zero fantasy)
			float3 colStormNight = float3( 0.025f, 0.042f, 0.072f );
			float3 colArcLight   = float3( 0.840f, 0.915f, 0.980f );
			float3 colFireCloud  = float3( 0.960f, 0.420f, 0.115f );
			float3 colMuzzleHot  = float3( 1.000f, 0.845f, 0.540f );
			float3 colEmber      = float3( 1.000f, 0.540f, 0.180f );

			float3 lightCol = colArcLight * searchlights * 0.92f
			                + colFireCloud * gunClouds * 1.15f
			                + colMuzzleHot * gunCore * 1.35f
			                + colEmber * embers * 1.25f;

			float rawLightA = searchlights * 0.38f + gunClouds * 0.54f + gunCore * 0.68f + embers * 0.66f;
			float lightAlpha = saturate( min( 0.78f, rawLightA ) );
			float maxA = max( stormVignette, lightAlpha );
			float totalAlpha = saturate( maxA ) * edgeSoft;

			float3 finalCol = lerp( colStormNight, saturate( lightCol ), saturate( lightAlpha / max( maxA, 0.001f ) ) );

			float masterOut = 1.0f - smoothstep( 0.84f, 0.94f, t );
			float outAlpha = saturate( totalAlpha * masterOut );
			if ( outAlpha <= 0.001f )
			{
				return float4( 0.0f, 0.0f, 0.0f, 0.0f );
			}

			return float4( saturate( finalCol ), outAlpha ) * Color;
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
