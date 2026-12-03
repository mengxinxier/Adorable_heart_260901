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
	float4 vUVData   : TEXCOORD0;
	float4 vAnimData : TEXCOORD1;
};

VertexShader =
{
	MainCode VertexShader
	[[
		static const float NO_OF_FRAMES = 2.0f;
		static const float ART_ASPECT = 1.777778f;

		VS_OUTPUT main( const VS_INPUT v )
		{
			VS_OUTPUT Out;
			float2 localUV = float2( v.vTexCoord.x * NO_OF_FRAMES, v.vTexCoord.y );
			float t = saturate( ( Offset.x + AnimationTime / NO_OF_FRAMES ) * ( NO_OF_FRAMES / ( NO_OF_FRAMES - 1.0f ) ) );
			float2 ex = mul( WorldViewProjectionMatrix, float4( 1.0f, 0.0f, 0.0f, 0.0f ) ).xy;
			float2 ey = mul( WorldViewProjectionMatrix, float4( 0.0f, 1.0f, 0.0f, 0.0f ) ).xy;
			float sx = length( ex );
			float sy = length( ey );
			float scrAspect = clamp( ( sx > 0.00001f ) ? ( sy / sx ) : ART_ASPECT, 1.15f, 3.00f );
			float4 refPos = mul( WorldViewProjectionMatrix, float4( v.vPosition.xyz, 1.0f ) );
			Out.vPosition = float4( ( localUV.x * 2.0f - 1.0f ) * refPos.w, ( 1.0f - localUV.y * 2.0f ) * refPos.w, refPos.z, refPos.w );

			float2 artUV = localUV;
			if ( scrAspect < ART_ASPECT )
			{
				float scaleX = scrAspect / ART_ASPECT;
				artUV.x = ( localUV.x - 0.75f ) * scaleX + 0.75f;
			}
			else
			{
				float scaleY = max( 0.86f, ART_ASPECT / scrAspect );
				artUV.y = ( localUV.y - 0.5f ) * scaleY + 0.5f;
			}

			Out.vUVData   = float4( localUV.x, localUV.y, artUV.x, artUV.y );
			Out.vAnimData = float4( t, 0.0f, 0.0f, 0.0f );
			return Out;
		}
	]]
}

PixelShader =
{
	MainCode PixelShader
	[[
		float quinticEase( float x )
		{
			float u = saturate( x );
			return u * u * u * ( u * ( u * 6.0f - 15.0f ) + 10.0f );
		}

		float4 main( VS_OUTPUT v ) : PDX_COLOR
		{
			float t = v.vAnimData.x;
			if ( t >= 0.95f )
			{
				return float4( 0.0f, 0.0f, 0.0f, 0.0f );
			}
			float2 screenUV = v.vUVData.xy;
			float2 artUV    = v.vUVData.zw;

			float4 drv = tex2D( MapTexture, float2( clamp( screenUV.x, 0.002f, 0.998f ) * 0.5f, clamp( screenUV.y, 0.002f, 0.998f ) ) );
			float2 centered = ( screenUV - 0.5f ) * 2.0f;
			float radial = saturate( length( float2( centered.x * 0.88f, centered.y * 0.94f ) ) * 0.74f );
			float cloud = ( drv.r * 0.60f + drv.g * 0.40f ) - 0.5f;
			float silkWisp = smoothstep( 0.34f, 0.88f, drv.g * 0.62f + drv.r * 0.38f );

			float dGlobe = length( ( artUV - float2( 0.309f, 0.710f ) ) / float2( 0.24f, 0.34f ) );
			float dFace  = length( ( artUV - float2( 0.652f, 0.485f ) ) / float2( 0.28f, 0.42f ) );
			float orgGlobe = max( 0.0f, dGlobe + cloud * 0.26f );
			float orgFace  = max( 0.0f, dFace  + cloud * 0.26f );

			float holdBlackout = 1.0f - smoothstep( 0.124f, 0.148f, t );
			float quietCore = ( 1.0f - smoothstep( 0.015f, 0.124f, t ) ) * exp( -radial * radial * 4.2f );

			float qGlobe = quinticEase( ( t - 0.124f ) / ( 0.397f - 0.124f ) );
			float qFace  = quinticEase( ( t - 0.171f ) / ( 0.485f - 0.171f ) );
			float qOuter = quinticEase( ( t - 0.485f ) / ( 0.947f - 0.485f ) );

			float spreadG = 0.22f + qGlobe * 1.15f;
			float clearGlobe = exp( -orgGlobe * orgGlobe / ( spreadG * spreadG ) ) * saturate( qGlobe * 2.15f ) * 0.94f;

			float eyeGlimmer = quinticEase( ( t - 0.165f ) / ( 0.310f - 0.165f ) ) * exp( -orgFace * orgFace * 1.85f ) * 0.38f;
			float spreadF = 0.26f + qFace * 1.18f;
			float clearFace = max( eyeGlimmer, exp( -orgFace * orgFace / ( spreadF * spreadF ) ) * saturate( qFace * 1.35f ) * 0.94f );

			float dualClear = 1.0f - ( 1.0f - clearGlobe ) * ( 1.0f - clearFace );
			float focusVeil = 1.0f - dualClear;

			float archDist = saturate( min( orgGlobe, orgFace ) * 0.42f + radial * 0.58f + cloud * 0.14f );
			float inkWave = smoothstep( qOuter * 1.28f - 0.34f, qOuter * 1.28f + 0.22f, archDist );
			float outerFade = focusVeil * inkWave * ( 1.0f - qOuter );
			float tailZero = 1.0f - smoothstep( 0.915f, 0.950f, t );

			float veilAlpha = saturate( lerp( outerFade, 1.0f, holdBlackout ) * tailZero );

			float3 deepObsidian = lerp( float3( 0.014f, 0.009f, 0.025f ), float3( 0.036f, 0.022f, 0.062f ), drv.g );
			float3 inkVelvet = deepObsidian + float3( 0.065f, 0.038f, 0.115f ) * silkWisp * ( 0.35f + 0.65f * veilAlpha );
			inkVelvet += float3( 0.075f, 0.052f, 0.135f ) * quietCore * ( 0.65f + 0.35f * drv.r );

			float globeHaloEnv = smoothstep( 0.128f, 0.225f, t ) * ( 1.0f - smoothstep( 0.360f, 0.620f, t ) );
			float globeRim = exp( -pow( orgGlobe - ( 0.18f + qGlobe * 0.68f ), 2.0f ) * 5.2f ) * globeHaloEnv * ( 0.68f + 0.32f * drv.r );

			float faceHaloEnv = smoothstep( 0.172f, 0.285f, t ) * ( 1.0f - smoothstep( 0.450f, 0.760f, t ) );
			float faceRim = exp( -pow( orgFace - ( 0.16f + qFace * 0.72f ), 2.0f ) * 4.6f ) * faceHaloEnv * ( 0.68f + 0.32f * drv.g );

			float3 warmMoonGold = float3( 0.84f, 0.66f, 0.36f ) * globeRim * 0.34f;
			float3 silverViolet = float3( 0.56f, 0.46f, 0.84f ) * faceRim * 0.32f;
			float3 col = saturate( inkVelvet + warmMoonGold + silverViolet );

			return float4( col, veilAlpha ) * Color;
		}
	]]
}

RasterizerState RasterizerStateNoCulling
{
	FillMode = "FILL_SOLID"
	CullMode = "CULL_NONE"
	FrontCCW = no
}

BlendState BlendState
{
	BlendEnable = yes
	SourceBlend = "SRC_ALPHA"
	DestBlend = "INV_SRC_ALPHA"
}

Effect Up      { VertexShader = "VertexShader"  PixelShader = "PixelShader"  BlendState = "BlendState"  RasterizerState = "RasterizerStateNoCulling" }
Effect Down    { VertexShader = "VertexShader"  PixelShader = "PixelShader"  BlendState = "BlendState"  RasterizerState = "RasterizerStateNoCulling" }
Effect Disable { VertexShader = "VertexShader"  PixelShader = "PixelShader"  BlendState = "BlendState"  RasterizerState = "RasterizerStateNoCulling" }
Effect Over    { VertexShader = "VertexShader"  PixelShader = "PixelShader"  BlendState = "BlendState"  RasterizerState = "RasterizerStateNoCulling" }
