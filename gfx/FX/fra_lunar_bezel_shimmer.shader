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
			float4 c = tex2D( MapTexture, v.vTexCoord );
			float2 centered = v.vTexCoord - float2( 0.5f, 0.5f );
			float r = length( centered );
			float2 dir = centered / max( r, 0.001f );

			// Smooth rotating liquid silver-gold sheen gliding gently around the astrolabe bezel
			float2 lightA = float2( cos( Time * 0.95f ), sin( Time * 0.95f ) );
			float2 lightB = float2( cos( -Time * 0.62f + 2.1f ), sin( -Time * 0.62f + 2.1f ) );
			float sweepA = pow( saturate( dot( dir, lightA ) ), 3.2f );
			float sweepB = pow( saturate( dot( dir, lightB ) ), 4.0f );
			float breath = 0.84f + 0.12f * sin( Time * 1.15f );

			// Tone unlit rim softly to 0.78 so the gliding silver-gold reflections are unmistakably visible
			c.rgb *= ( 0.78f + 0.28f * sweepA + 0.18f * sweepB ) * breath;
			c.rgb += float3( 0.28f, 0.26f, 0.18f ) * sweepA * c.a;
			c.rgb += float3( 0.14f, 0.24f, 0.34f ) * sweepB * c.a;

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
