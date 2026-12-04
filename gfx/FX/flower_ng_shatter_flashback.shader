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
	float4 vTime1    : TEXCOORD1;
	float4 vTime2    : TEXCOORD2;
	float4 vEyeTilt  : TEXCOORD3;
	float4 vFocus    : TEXCOORD4;
};

VertexShader =
{
	MainCode VertexShader
	[[
		static const float NO_OF_FRAMES = 2.0f;
		static const float ART_ASPECT = 1.777778f;

		float quinticEase( float x )
		{
			float u = saturate( x );
			return u * u * u * ( u * ( u * 6.0f - 15.0f ) + 10.0f );
		}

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

			//5B锚点仿射坐标
			const float2 palmScr  = float2( 0.8450f, 0.8920f );
			const float2 eyeLScr  = float2( 0.5735f, 0.4785f );
			const float2 eyeRScr  = float2( 0.7060f, 0.4535f );
			const float2 faceScr  = float2( 0.6420f, 0.5020f );
			const float2 globeScr = float2( 0.3078f, 0.7102f );

			float2 dp  = float2( ( artUV.x - palmScr.x ) * 1.7778f, artUV.y - palmScr.y );
			float2 deL = float2( ( artUV.x - eyeLScr.x ) * 1.7778f, artUV.y - eyeLScr.y );
			float2 deR = float2( ( artUV.x - eyeRScr.x ) * 1.7778f, artUV.y - eyeRScr.y );
			float2 teL = float2( deL.x * 0.9949f - deL.y * 0.1011f, deL.x * 0.1011f + deL.y * 0.9949f );
			float2 teR = float2( deR.x * 0.9949f - deR.y * 0.1011f, deR.x * 0.1011f + deR.y * 0.9949f );

			float2 df  = ( artUV - faceScr ) / float2( 0.28f, 0.42f );
			float2 dg  = ( artUV - globeScr ) / float2( 0.24f, 0.34f );

			//1.65s高雅丝绒暗房凝视与温柔双心揭幕
			float sec = t * 2.15f;
			float holdVeil = 1.0f - smoothstep( 0.44f, 0.62f, sec );
			float eyeWinGate = smoothstep( 0.08f, 0.24f, sec ) * ( 1.0f - smoothstep( 0.68f, 1.10f, sec ) );
			float qFace = quinticEase( ( sec - 0.46f ) / 0.84f );
			float qOuter = quinticEase( ( sec - 0.82f ) / 0.76f );

			float dt = max( 0.0f, sec - 0.30f );
			float rippleEnv = exp( -4.2f * dt ) * smoothstep( 0.28f, 0.34f, sec ) * ( 1.0f - smoothstep( 0.95f, 1.32f, sec ) );
			float rippleRad = 0.02f + dt * 1.35f;
			float tailZero = 1.0f - smoothstep( 0.72f, 0.78f, t );

			Out.vUVData  = float4( localUV.x, localUV.y, dp.x, dp.y );
			Out.vTime1   = float4( t, holdVeil, eyeWinGate, qFace );
			Out.vTime2   = float4( qOuter, rippleEnv, rippleRad, tailZero );
			Out.vEyeTilt = float4( teL.x, teL.y, teR.x, teR.y );
			Out.vFocus   = float4( df.x, df.y, dg.x, dg.y );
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
			float t = v.vTime1.x;
			if ( t >= 0.79f )
			{
				return float4( 0.0f, 0.0f, 0.0f, 0.0f );
			}

			float2 screenUV  = v.vUVData.xy;
			float2 dp        = v.vUVData.zw;
			float holdVeil   = v.vTime1.y;
			float eyeWinGate = v.vTime1.z;
			float qFace      = v.vTime1.w;

			float qOuter     = v.vTime2.x;
			float rippleEnv  = v.vTime2.y;
			float rippleRad  = v.vTime2.z;
			float tailZero   = v.vTime2.w;

			float2 sampleUV = float2( clamp( screenUV.x, 0.002f, 0.998f ) * 0.5f, clamp( screenUV.y, 0.002f, 0.998f ) );
			float4 drv = tex2D( MapTexture, sampleUV );
			float cloud = ( drv.r * 0.58f + drv.g * 0.42f ) - 0.5f;
			float silkWisp = smoothstep( 0.34f, 0.88f, drv.g * 0.62f + drv.r * 0.38f );

			//暗殿杏仁紫眸呼吸窗口
			float2 teL = v.vEyeTilt.xy;
			float2 teR = v.vEyeTilt.zw;
			float2 winTaper = max( 0.36f, 1.0f - 0.54f * saturate( abs( float2( teL.x, teR.x ) ) / 0.048f ) );
			float2 mE = float2(
				length( float2( teL.x / 0.046f, teL.y / ( 0.022f * winTaper.x ) ) ),
				length( float2( teR.x / 0.046f, teR.y / ( 0.022f * winTaper.y ) ) )
			);
			float2 eyeWinV = 1.0f - smoothstep( 0.42f, 1.00f, mE );
			float eyeWin = saturate( max( eyeWinV.x, eyeWinV.y ) ) * eyeWinGate;

			//丝绒由双眸与水晶球柔和散开并流向伸手区
			float orgFace  = max( 0.0f, length( v.vFocus.xy ) + cloud * 0.24f );
			float orgGlobe = max( 0.0f, length( v.vFocus.zw ) + cloud * 0.24f );
			float spreadF  = 0.24f + qFace * 1.45f;
			float spreadG  = 0.20f + qFace * 1.25f;
			float clearF   = exp( -orgFace * orgFace / ( spreadF * spreadF ) ) * saturate( qFace * 1.65f ) * 0.96f;
			float clearG   = exp( -orgGlobe * orgGlobe / ( spreadG * spreadG ) ) * saturate( qFace * 1.45f ) * 0.92f;
			float veilOpen = ( 1.0f - clearF ) * ( 1.0f - clearG ) * ( 1.0f - qOuter );
			float veilAlpha = saturate( lerp( veilOpen, 1.0f, holdVeil ) * ( 1.0f - eyeWin * 0.985f ) );

			//0.30s水晶初响清冷月晕涟漪
			float rad = length( dp );
			float ring = exp( -pow( ( rad - rippleRad ) * 16.0f, 2.0f ) ) * rippleEnv;
			float core = exp( -rad * 18.0f ) * rippleEnv * 0.72f;
			float lightA = saturate( ring * 0.58f + core * 0.72f );

			float3 velvet = lerp( float3( 0.010f, 0.007f, 0.018f ), float3( 0.028f, 0.018f, 0.048f ), drv.g )
			              + float3( 0.055f, 0.036f, 0.098f ) * silkWisp * ( 0.35f + 0.65f * veilAlpha );
			float3 rimHalo = float3( 0.62f, 0.56f, 0.92f ) * exp( -pow( orgFace - ( 0.18f + qFace * 0.78f ), 2.0f ) * 5.0f ) * qFace * ( 1.0f - qOuter ) * 0.28f;
			float3 lightCol = lerp( float3( 0.68f, 0.78f, 0.98f ), float3( 0.95f, 0.97f, 1.00f ), saturate( core * 1.15f + ring * 0.65f ) );

			float totalA = max( veilAlpha, lightA );
			float3 col = lerp( saturate( velvet + rimHalo ), lightCol, saturate( lightA / ( totalA + 0.0001f ) ) );
			return float4( saturate( col ), saturate( totalA ) * tailZero ) * Color;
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
