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
			if ( t >= 0.96f )
			{
				return float4( 0.0f, 0.0f, 0.0f, 0.0f );
			}

			float2 uv = v.vAnimData.xy;
			float frameOff = v.vAnimData.w;

			float2 c = uv - float2( 0.50f, 0.50f );
			float radial = length( float2( c.x * 1.38f, c.y ) );
			float edgeSoft = smoothstep( 0.00f, 0.022f, uv.x ) * smoothstep( 0.00f, 0.022f, 1.0f - uv.x )
			               * smoothstep( 0.00f, 0.022f, uv.y ) * smoothstep( 0.00f, 0.022f, 1.0f - uv.y );

			//????????????????????
			float2 uvC1 = uv * float2( 1.45f, 1.15f ) + float2( Time * 0.024f, -Time * 0.010f );
			float2 uvC2 = uv * float2( 2.75f, 2.05f ) + float2( -Time * 0.016f, Time * 0.014f ) + float2( 0.37f, 0.51f );
			float2 uvR1 = uv * float2( 2.20f, 1.65f ) + float2( -Time * 0.22f, -Time * 0.82f );
			float2 uvR2 = uv * float2( 3.40f, 2.50f ) + float2( -Time * 0.32f, -Time * 1.18f ) + float2( 0.29f, 0.43f );
			float2 uvS1 = uv * float2( 1.55f, 1.25f ) + float2( -Time * 0.28f, Time * 0.16f );
			float2 uvS2 = uv * float2( 2.50f, 1.95f ) + float2( -Time * 0.38f, Time * 0.22f ) + float2( 0.41f, 0.63f );

			float2 sC1 = float2( frameOff + ( 0.004f + 0.492f * frac( uvC1.x ) ), 0.004f + 0.992f * frac( uvC1.y ) );
			float2 sC2 = float2( frameOff + ( 0.004f + 0.492f * frac( uvC2.x ) ), 0.004f + 0.992f * frac( uvC2.y ) );
			float2 sR1 = float2( frameOff + ( 0.004f + 0.492f * frac( uvR1.x ) ), 0.004f + 0.992f * frac( uvR1.y ) );
			float2 sR2 = float2( frameOff + ( 0.004f + 0.492f * frac( uvR2.x ) ), 0.004f + 0.992f * frac( uvR2.y ) );
			float2 sS1 = float2( frameOff + ( 0.004f + 0.492f * frac( uvS1.x ) ), 0.004f + 0.992f * frac( uvS1.y ) );
			float2 sS2 = float2( frameOff + ( 0.004f + 0.492f * frac( uvS2.x ) ), 0.004f + 0.992f * frac( uvS2.y ) );

			float cloud = 0.64f * tex2D( MapTexture, sC1 ).r + 0.36f * tex2D( MapTexture, sC2 ).r;
			float cloudContrast = smoothstep( 0.20f, 0.86f, cloud );
			float rainRaw = 0.62f * tex2D( MapTexture, sR1 ).g + 0.38f * tex2D( MapTexture, sR2 ).g;
			float rainStreak = smoothstep( 0.38f, 0.88f, rainRaw );
			float spk1 = smoothstep( 0.62f, 0.94f, tex2D( MapTexture, sS1 ).b );
			float spk2 = smoothstep( 0.68f, 0.96f, tex2D( MapTexture, sS2 ).b );

			//???????????????????????
			float darkIn = smoothstep( 0.00f, 0.055f, t );
			float darkTailOut = 1.0f - smoothstep( 0.82f, 0.95f, t );
			float breachProg = smoothstep( 0.515f, 0.595f, t ) * 0.26f + smoothstep( 0.608f, 0.805f, t ) * 1.24f;
			float breachDist = length( float2( ( uv.x - 0.50f ) * 1.32f, uv.y - 0.56f ) )
			                 - ( cloud - 0.50f ) * 0.34f - ( rainRaw - 0.50f ) * 0.07f;
			float darkRemain = smoothstep( breachProg - 0.22f, breachProg + 0.22f, breachDist );
			float calmVeil = lerp( 0.54f, 0.92f, smoothstep( 0.14f, 1.02f, radial ) ) * ( 0.82f + 0.26f * cloud );
			float nightAlpha = saturate( calmVeil * darkRemain * darkIn * darkTailOut );

			//????????????(t=0.135)
			float thunderPulse = smoothstep( 0.115f, 0.132f, t ) * exp( -max( 0.0f, t - 0.132f ) * 26.0f );
			float rTh = length( float2( ( uv.x - 0.24f ) * 1.35f, ( uv.y - 0.18f ) * 1.25f ) );
			float distantThunder = exp( -( rTh * rTh ) / 0.22f ) * cloudContrast * thunderPulse * 0.30f;

			//??????????????????(2.25s/2.80s/3.35s)
			float slOut = 1.0f - smoothstep( 0.58f, 0.84f, t );
			float sl1On = smoothstep( 0.275f, 0.312f, t ) * slOut;
			float sl2On = smoothstep( 0.345f, 0.382f, t ) * slOut;
			float sl3On = smoothstep( 0.415f, 0.452f, t ) * slOut;
			float vBeam = smoothstep( 0.00f, 0.38f, uv.y ) * ( 1.0f - smoothstep( 0.94f, 1.04f, uv.y ) );

			float2 p1 = uv - float2( 0.82f, 1.06f );
			float2 p2 = uv - float2( 0.18f, 1.06f );
			float2 p3 = uv - float2( 0.60f, 1.07f );

			float a1 = atan2( p1.x * 1.65f, -p1.y ) - ( -0.46f - sin( max( 0.0f, t - 0.275f ) * 1.9f ) * 0.16f );
			float a2 = atan2( p2.x * 1.65f, -p2.y ) - (  0.42f + sin( max( 0.0f, t - 0.345f ) * 1.7f ) * 0.15f );
			float a3 = atan2( p3.x * 1.65f, -p3.y ) - ( -0.14f + sin( max( 0.0f, t - 0.415f ) * 1.5f ) * 0.12f );

			float w1 = lerp( 0.0018f, 0.0105f, 1.0f - uv.y );
			float w2 = lerp( 0.0015f, 0.0092f, 1.0f - uv.y );
			float b1 = exp( -( a1 * a1 ) / w1 ) * vBeam * sl1On;
			float b2 = exp( -( a2 * a2 ) / w1 ) * vBeam * sl2On * 0.90f;
			float b3 = exp( -( a3 * a3 ) / w2 ) * vBeam * sl3On * 0.78f;
			float searchlights = min( 1.15f, b1 + b2 + b3 ) * ( 0.58f + 0.56f * rainStreak );

			//????????????(4.25s/4.95s/5.95s)?????????
			float f1 = smoothstep( 0.515f, 0.531f, t ) * exp( -max( 0.0f, t - 0.531f ) * 11.5f );
			float f2 = smoothstep( 0.602f, 0.619f, t ) * exp( -max( 0.0f, t - 0.619f ) * 9.5f );
			float f3 = smoothstep( 0.728f, 0.744f, t ) * exp( -max( 0.0f, t - 0.744f ) * 11.0f );

			float r1 = length( float2( ( uv.x - 0.24f ) * 1.25f, ( uv.y - 1.00f ) * 1.15f ) );
			float r2 = length( float2( ( uv.x - 0.66f ) * 1.20f, ( uv.y - 0.96f ) * 1.15f ) );
			float r3 = length( float2( ( uv.x - 0.36f ) * 1.28f, ( uv.y - 1.02f ) * 1.20f ) );

			float gunCore = exp( -( r1 * r1 ) / 0.048f ) * f1 * 0.72f
			              + exp( -( r2 * r2 ) / 0.060f ) * f2 * 0.92f
			              + exp( -( r3 * r3 ) / 0.045f ) * f3 * 0.62f;
			float gunClouds = exp( -( r1 * r1 ) / 0.54f ) * ( 0.32f + 0.98f * cloudContrast ) * f1 * 0.85f
			                + exp( -( r2 * r2 ) / 0.68f ) * ( 0.36f + 1.05f * cloudContrast ) * f2 * 1.05f
			                + exp( -( r3 * r3 ) / 0.48f ) * ( 0.32f + 0.92f * cloudContrast ) * f3 * 0.68f;

			//??????????
			float breachRimEnv = smoothstep( 0.525f, 0.620f, t ) * ( 1.0f - smoothstep( 0.740f, 0.875f, t ) );
			float breachRim = exp( -pow( ( breachDist - breachProg ) / 0.14f, 2.0f ) )
			                * ( 0.42f + 0.88f * cloudContrast ) * breachRimEnv * 0.78f;

			//??????????????
			float tr1Env = smoothstep( 0.545f, 0.562f, t ) * ( 1.0f - smoothstep( 0.625f, 0.655f, t ) );
			float tr2Env = smoothstep( 0.640f, 0.658f, t ) * ( 1.0f - smoothstep( 0.720f, 0.755f, t ) );
			float tr1Head = saturate( ( t - 0.545f ) / 0.105f );
			float tr2Head = saturate( ( t - 0.640f ) / 0.110f );
			float tr1Y = lerp( 0.92f, 0.54f, uv.x );
			float tr2Y = lerp( 0.60f, 0.96f, uv.x );
			float tr1Seg = smoothstep( tr1Head - 0.36f, tr1Head, uv.x ) * ( 1.0f - smoothstep( tr1Head, tr1Head + 0.03f, uv.x ) );
			float tr2Seg = smoothstep( 1.0f - tr2Head - 0.03f, 1.0f - tr2Head, uv.x ) * ( 1.0f - smoothstep( 1.0f - tr2Head, 1.0f - tr2Head + 0.38f, uv.x ) );
			float tracerLines = exp( -pow( ( uv.y - tr1Y ) / 0.0028f, 2.0f ) ) * tr1Seg * tr1Env * 0.85f
			                  + exp( -pow( ( uv.y - tr2Y ) / 0.0026f, 2.0f ) ) * tr2Seg * tr2Env * 0.78f;

			//????????????
			float rainSheen = rainStreak * ( 0.08f * nightAlpha + 0.30f * searchlights + 0.34f * ( gunClouds + breachRim ) );
			float spkEnv = smoothstep( 0.535f, 0.625f, t ) * ( 1.0f - smoothstep( 0.770f, 0.935f, t ) );
			float embers = ( spk1 * 0.92f + spk2 * 0.58f ) * spkEnv * smoothstep( 0.22f, 0.88f, uv.y );

			//?????????????
			float3 colStormNight = float3( 0.014f, 0.022f, 0.036f );
			float3 colThunder    = float3( 0.560f, 0.640f, 0.760f );
			float3 colArcLight   = float3( 0.840f, 0.915f, 0.985f );
			float3 colFireCloud  = float3( 0.820f, 0.275f, 0.075f );
			float3 colMuzzleHot  = float3( 0.980f, 0.805f, 0.520f );
			float3 colTracer     = float3( 0.985f, 0.860f, 0.620f );
			float3 colEmber      = float3( 0.940f, 0.460f, 0.145f );

			float3 lightCol = colThunder * distantThunder * 1.35f
			                + colArcLight * ( searchlights * 1.18f + rainSheen * 0.78f )
			                + colFireCloud * ( gunClouds * 1.02f + breachRim * 0.92f )
			                + colMuzzleHot * gunCore * 1.12f
			                + colTracer * tracerLines * 1.25f
			                + colEmber * embers * 1.18f;

			float rawLightA = distantThunder * 0.50f + searchlights * 0.62f + rainSheen * 0.36f
			                + gunClouds * 0.50f + breachRim * 0.42f + gunCore * 0.56f
			                + tracerLines * 0.64f + embers * 0.58f;
			float lightAlpha = saturate( min( 0.84f, rawLightA ) );
			float maxA = max( nightAlpha, lightAlpha );
			float totalAlpha = saturate( maxA ) * edgeSoft;

			//????????????????????????
			float3 baseNight = colStormNight * saturate( nightAlpha / max( maxA, 0.001f ) );
			float3 finalCol = saturate( baseNight + lightCol * ( 0.85f / max( maxA, 0.35f ) ) * maxA );
			float masterOut = 1.0f - smoothstep( 0.86f, 0.96f, t );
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
