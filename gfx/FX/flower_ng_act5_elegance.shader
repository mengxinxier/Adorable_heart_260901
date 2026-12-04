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
};

VertexShader =
{
	MainCode VertexShader
	[[
		static const float ART_ASPECT = 1.777778f;

		VS_OUTPUT main( const VS_INPUT v )
		{
			VS_OUTPUT Out;
			float2 localUV = v.vTexCoord;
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

			Out.vUVData = float4( localUV.x, localUV.y, artUV.x, artUV.y );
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
			float2 artUV = clamp( v.vUVData.zw, 0.001f, 0.999f );

			float3 col = tex2D( MapTexture, artUV ).rgb;

			//面部保护与水晶球呼吸
			float dFace = length( ( artUV - float2( 0.6420f, 0.5020f ) ) / float2( 0.22f, 0.40f ) );
			float faceSafe = smoothstep( 0.78f, 1.16f, dFace );

			float dGlobe = length( ( artUV - float2( 0.3078f, 0.7102f ) ) / float2( 0.112f, 0.196f ) );
			float globeMask = 1.0f - smoothstep( 0.52f, 1.02f, dGlobe );
			float amberBreath = 0.5f + 0.5f * sin( Time * 0.82f );
			col += float3( 0.036f, 0.024f, 0.009f ) * globeMask * amberBreath;

			//拱廊月光流光
			float phaseA = artUV.y * 1.9f + artUV.x * 2.7f + Time * 0.24f;
			float phaseB = artUV.y * 2.4f - artUV.x * 1.8f - Time * 0.19f;
			float archSheen = smoothstep( 0.38f, 0.94f, ( 0.5f + 0.5f * sin( phaseA ) ) * ( 0.5f + 0.5f * cos( phaseB ) ) ) * faceSafe;
			col += float3( 0.020f, 0.017f, 0.028f ) * archSheen;

			//底部纯黑按钮底栏与冷银底界线
			const float BOT_BAR = 0.905f;
			float outBot = smoothstep( BOT_BAR - 0.0010f, BOT_BAR + 0.0010f, artUV.y );
			float innerRim = ( 1.0f - smoothstep( 0.0f, 0.0080f, max( 0.0f, BOT_BAR - artUV.y ) ) ) * ( 1.0f - outBot );
			col *= 1.0f - 0.25f * innerRim;
			col = lerp( col, float3( 0.010f, 0.011f, 0.016f ), outBot );

			float cineLine = 1.0f - smoothstep( 0.0008f, 0.0024f, abs( artUV.y - BOT_BAR ) );
			col = lerp( col, float3( 0.86f, 0.89f, 0.96f ), cineLine * 0.86f );

			return float4( saturate( col ), 1.0f ) * Color;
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
