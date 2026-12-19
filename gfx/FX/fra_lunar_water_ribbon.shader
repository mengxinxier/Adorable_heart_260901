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
};

VertexShader =
{
	MainCode VertexShader
	[[
		VS_OUTPUT main( const VS_INPUT v )
		{
			VS_OUTPUT Out = (VS_OUTPUT)0;
			Out.vPosition = mul( WorldViewProjectionMatrix, float4( v.vPosition.xyz, 1.0f ) );
			Out.vTexCoord = v.vTexCoord + Offset;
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
			float2 uv = v.vTexCoord;
			// Gentle flowing water-silk undulation along the 5-node moonlight ribbon
			float endPin = sin( saturate( uv.x ) * 3.1415926f );
			float dy = sin( uv.x * 12.56637f - Time * 2.15f ) * 0.105f * endPin;
			float2 sampleUV = float2( uv.x, saturate( uv.y + dy ) );
			float4 c = tex2D( MapTexture, sampleUV );

			// Dual traveling luminous moonlight currents sweeping gently left-to-right
			float p1 = fmod( Time * 0.28f, 1.0f );
			float p2 = fmod( Time * 0.28f + 0.50f, 1.0f );
			float d1 = min( abs( uv.x - p1 ), 1.0f - abs( uv.x - p1 ) ) / 0.11f;
			float d2 = min( abs( uv.x - p2 ), 1.0f - abs( uv.x - p2 ) ) / 0.13f;
			float current = saturate( exp( -( d1 * d1 ) ) + 0.75f * exp( -( d2 * d2 ) ) );
			float ripple = 0.5f + 0.5f * sin( uv.x * 20.0f - Time * 2.80f );

			// Base ribbon shaded cool lunar indigo-silver so bright aqua-pearl currents clearly glide through
			float3 baseCol = c.rgb * float3( 0.54f, 0.68f, 0.90f ) * ( 0.88f + 0.12f * ripple );
			float3 glowCol = lerp( float3( 0.68f, 0.92f, 1.00f ), float3( 1.00f, 0.97f, 0.88f ), current );
			c.rgb = lerp( baseCol, glowCol * 1.08f, current * 0.88f );
			c.rgb += float3( 0.20f, 0.34f, 0.48f ) * current * endPin * c.a;
			c.a = saturate( c.a * ( 0.78f + 0.22f * current ) );

			c *= Color;
			return c;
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
